-- =====================================================================
-- FLASHVN v3.6.0 — SUPABASE SCHEMA & ATOMIC ACTIVATION KEY RPC
-- Chạy một lần duy nhất trong Supabase Dashboard -> SQL Editor.
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 1. Bảng mã kích hoạt (chỉ lưu SHA-256 hash của mã, KHÔNG lưu plaintext)
CREATE TABLE IF NOT EXISTS public.activation_keys (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  code_hash text NOT NULL UNIQUE,
  code_hint text NOT NULL,
  status text NOT NULL DEFAULT 'unused' CHECK (status IN ('unused', 'redeemed', 'revoked', 'expired')),
  expires_at timestamptz NULL,
  note text NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  activated_at timestamptz NULL,
  activated_by uuid NULL REFERENCES auth.users(id)
);

-- 2. Bảng quyền Premium Lifetime gắn với tài khoản
CREATE TABLE IF NOT EXISTS public.premium_entitlements (
  user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  plan text NOT NULL DEFAULT 'lifetime' CHECK (plan IN ('lifetime')),
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'revoked')),
  granted_at timestamptz NOT NULL DEFAULT now(),
  key_id uuid NULL REFERENCES public.activation_keys(id),
  note text NULL
);

-- 3. Bảng nhật ký cấp / thu hồi quyền (Audit log)
CREATE TABLE IF NOT EXISTS public.entitlement_audit_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  actor_id uuid NULL REFERENCES auth.users(id),
  target_user_id uuid NULL REFERENCES auth.users(id),
  key_id uuid NULL REFERENCES public.activation_keys(id),
  action text NOT NULL,
  detail text NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

-- Bật Row Level Security (RLS)
ALTER TABLE public.activation_keys ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.premium_entitlements ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.entitlement_audit_logs ENABLE ROW LEVEL SECURITY;

-- Danh sách Admin (chỉ UUID chủ ứng dụng thêm vào app_metadata.role = 'admin')
CREATE OR REPLACE FUNCTION public.fv_is_admin()
RETURNS boolean
LANGUAGE sql
STABLE
AS $$
  SELECT COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin', false);
$$;

-- Policy: người dùng thường CHỈ được đọc quyền của CHÍNH MÌNH
DROP POLICY IF EXISTS "users_read_own_entitlement" ON public.premium_entitlements;
CREATE POLICY "users_read_own_entitlement"
  ON public.premium_entitlements FOR SELECT
  USING (auth.uid() = user_id OR public.fv_is_admin());

-- Policy: chỉ Admin quản lý bảng mã kích hoạt
DROP POLICY IF EXISTS "admin_manage_keys" ON public.activation_keys;
CREATE POLICY "admin_manage_keys"
  ON public.activation_keys FOR ALL
  USING (public.fv_is_admin())
  WITH CHECK (public.fv_is_admin());

-- Policy: chỉ Admin quản lý audit logs
DROP POLICY IF EXISTS "admin_read_audit" ON public.entitlement_audit_logs;
CREATE POLICY "admin_read_audit"
  ON public.entitlement_audit_logs FOR SELECT
  USING (public.fv_is_admin());

-- RPC an toàn, chống double-submit (FOR UPDATE row lock)
CREATE OR REPLACE FUNCTION public.redeem_activation_key(p_code text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_clean text := upper(trim(coalesce(p_code, '')));
  v_hash text;
  v_key record;
BEGIN
  IF v_uid IS NULL THEN
    RETURN jsonb_build_object('ok', false, 'error', 'not_authenticated', 'message', 'Vui lòng đăng nhập tài khoản trước khi nhập mã kích hoạt.');
  END IF;
  IF v_clean = '' THEN
    RETURN jsonb_build_object('ok', false, 'error', 'empty_code', 'message', 'Vui lòng nhập mã kích hoạt.');
  END IF;

  -- Nếu tài khoản đã có Premium Lifetime đang hoạt động
  IF EXISTS (SELECT 1 FROM public.premium_entitlements WHERE user_id = v_uid AND status = 'active') THEN
    RETURN jsonb_build_object('ok', true, 'already_active', true, 'plan', 'lifetime', 'message', 'Tài khoản này đã sở hữu Premium Lifetime.');
  END IF;

  v_hash := encode(digest(v_clean, 'sha256'), 'hex');

  SELECT * INTO v_key
  FROM public.activation_keys
  WHERE code_hash = v_hash
  FOR UPDATE;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('ok', false, 'error', 'invalid_code', 'message', 'Mã kích hoạt không hợp lệ.');
  END IF;
  IF v_key.status = 'revoked' THEN
    RETURN jsonb_build_object('ok', false, 'error', 'revoked_code', 'message', 'Mã này đã bị thu hồi. Vui lòng liên hệ chủ ứng dụng.');
  END IF;
  IF v_key.status = 'redeemed' THEN
    RETURN jsonb_build_object('ok', false, 'error', 'already_used', 'message', 'Mã này đã được sử dụng cho một tài khoản khác.');
  END IF;
  IF v_key.status = 'expired' OR (v_key.expires_at IS NOT NULL AND v_key.expires_at < now()) THEN
    UPDATE public.activation_keys SET status = 'expired' WHERE id = v_key.id AND status = 'unused';
    RETURN jsonb_build_object('ok', false, 'error', 'expired_code', 'message', 'Mã đã hết hạn nhập. Vui lòng liên hệ chủ ứng dụng để được hỗ trợ.');
  END IF;

  -- Cập nhật atomic
  UPDATE public.activation_keys
    SET status = 'redeemed', activated_at = now(), activated_by = v_uid
    WHERE id = v_key.id;

  INSERT INTO public.premium_entitlements (user_id, plan, status, granted_at, key_id)
    VALUES (v_uid, 'lifetime', 'active', now(), v_key.id)
    ON CONFLICT (user_id) DO UPDATE
      SET plan = 'lifetime', status = 'active', granted_at = now(), key_id = v_key.id;

  INSERT INTO public.entitlement_audit_logs (actor_id, target_user_id, key_id, action, detail)
    VALUES (v_uid, v_uid, v_key.id, 'redeem_success', 'Kích hoạt thành công ' || v_key.code_hint);

  RETURN jsonb_build_object(
    'ok', true,
    'plan', 'lifetime',
    'granted_at', now(),
    'message', 'Kích hoạt FlashVN Premium Lifetime thành công!'
  );
END;
$$;

REVOKE ALL ON FUNCTION public.redeem_activation_key(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.redeem_activation_key(text) TO authenticated;

-- 4. RPC tra cứu tài khoản dành RIÊNG cho Admin (hỗ trợ khôi phục thủ công)
--    KHÔNG BAO GIỜ trả về mật khẩu hoặc hash mật khẩu!
CREATE OR REPLACE FUNCTION public.fv_admin_lookup_user(p_email text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth
AS $$
DECLARE
  v_clean text := lower(trim(coalesce(p_email, '')));
  v_u record;
  v_ent record;
  v_key record;
BEGIN
  IF NOT public.fv_is_admin() THEN
    RETURN jsonb_build_object('ok', false, 'error', 'forbidden', 'message', 'Chỉ tài khoản Admin mới có quyền tra cứu.');
  END IF;
  IF v_clean = '' THEN
    RETURN jsonb_build_object('ok', false, 'error', 'empty_email', 'message', 'Vui lòng nhập email cần tra cứu.');
  END IF;

  SELECT id, email, created_at, last_sign_in_at
  INTO v_u
  FROM auth.users
  WHERE lower(email) = v_clean
  LIMIT 1;

  IF NOT FOUND THEN
    RETURN jsonb_build_object('ok', false, 'error', 'not_found', 'message', 'Không tìm thấy tài khoản với email này.');
  END IF;

  SELECT plan, status, granted_at, key_id
  INTO v_ent
  FROM public.premium_entitlements
  WHERE user_id = v_u.id;

  IF v_ent.key_id IS NOT NULL THEN
    SELECT code_hint, status, note, activated_at
    INTO v_key
    FROM public.activation_keys
    WHERE id = v_ent.key_id;
  END IF;

  RETURN jsonb_build_object(
    'ok', true,
    'user_id', v_u.id,
    'email', v_u.email,
    'created_at', v_u.created_at,
    'last_sign_in_at', v_u.last_sign_in_at,
    'premium_status', COALESCE(v_ent.status, 'free'),
    'plan', COALESCE(v_ent.plan, 'free'),
    'granted_at', v_ent.granted_at,
    'key_hint', v_key.code_hint,
    'key_note', v_key.note
  );
END;
$$;

REVOKE ALL ON FUNCTION public.fv_admin_lookup_user(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.fv_admin_lookup_user(text) TO authenticated;

-- 5. RPC lấy danh sách toàn bộ tài khoản (CHỈ dành cho Admin, KHÔNG trả mật khẩu)
CREATE OR REPLACE FUNCTION public.fv_admin_list_users()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth
AS $$
BEGIN
  IF NOT public.fv_is_admin() THEN
    RETURN jsonb_build_object('ok', false, 'error', 'forbidden', 'message', 'Chỉ tài khoản Admin mới có quyền.');
  END IF;
  RETURN jsonb_build_object(
    'ok', true,
    'users', COALESCE((
      SELECT jsonb_agg(row_to_json(t))
      FROM (
        SELECT
          u.id AS user_id,
          u.email,
          u.created_at,
          u.last_sign_in_at,
          COALESCE(e.status, 'free') AS premium_status,
          COALESCE(e.plan, 'free') AS plan,
          e.granted_at,
          k.code_hint AS key_hint
        FROM auth.users u
        LEFT JOIN public.premium_entitlements e ON e.user_id = u.id
        LEFT JOIN public.activation_keys k ON k.id = e.key_id
        ORDER BY u.created_at DESC
        LIMIT 300
      ) t
    ), '[]'::jsonb)
  );
END;
$$;
REVOKE ALL ON FUNCTION public.fv_admin_list_users() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.fv_admin_list_users() TO authenticated;

-- 6. RPC Admin cấp / thu hồi quyền Premium thủ công (ghi audit log)
CREATE OR REPLACE FUNCTION public.fv_admin_set_premium(p_user_id uuid, p_status text, p_note text DEFAULT '')
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NOT public.fv_is_admin() THEN
    RETURN jsonb_build_object('ok', false, 'error', 'forbidden', 'message', 'Chỉ tài khoản Admin mới có quyền.');
  END IF;
  IF p_status NOT IN ('active', 'revoked') THEN
    RETURN jsonb_build_object('ok', false, 'error', 'invalid_status', 'message', 'Trạng thái không hợp lệ.');
  END IF;
  INSERT INTO public.premium_entitlements (user_id, plan, status, granted_at, note)
    VALUES (p_user_id, 'lifetime', p_status, now(), p_note)
    ON CONFLICT (user_id) DO UPDATE
      SET status = p_status, note = COALESCE(NULLIF(p_note, ''), premium_entitlements.note);
  INSERT INTO public.entitlement_audit_logs (actor_id, target_user_id, action, detail)
    VALUES (auth.uid(), p_user_id, 'admin_set_' || p_status, p_note);
  RETURN jsonb_build_object('ok', true, 'status', p_status);
END;
$$;
REVOKE ALL ON FUNCTION public.fv_admin_set_premium(uuid, text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.fv_admin_set_premium(uuid, text, text) TO authenticated;


-- ============================================================================
-- FLASHVN v4.1.0 MIGRATION — SAFE, IDEMPOTENT ADMIN AUDIT LOG & KEY GENERATION
-- Không xóa dữ liệu cũ. Chỉ tài khoản app_metadata.role = 'admin' được gọi RPC.
-- Chỉ lưu SHA-256 hash của activation key; KHÔNG lưu plaintext key trong DB.
-- ============================================================================
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS public.fv_admin_audit_logs (
  id bigserial PRIMARY KEY,
  admin_user_id uuid NOT NULL,
  action text NOT NULL,
  target_ref text,
  details jsonb DEFAULT '{}'::jsonb,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.fv_admin_audit_logs ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "fv_admin_audit_read_admin_only" ON public.fv_admin_audit_logs;
CREATE POLICY "fv_admin_audit_read_admin_only"
  ON public.fv_admin_audit_logs
  FOR SELECT
  TO authenticated
  USING ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

CREATE OR REPLACE FUNCTION public.fv_require_admin()
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_role text;
  v_uid uuid;
BEGIN
  v_uid := auth.uid();
  v_role := COALESCE(auth.jwt() -> 'app_metadata' ->> 'role', '');
  IF v_uid IS NULL OR v_role <> 'admin' THEN
    RAISE EXCEPTION 'Forbidden: admin role required' USING ERRCODE = '42501';
  END IF;
  RETURN v_uid;
END;
$$;

CREATE OR REPLACE FUNCTION public.fv_admin_create_keys(
  p_count integer DEFAULT 50,
  p_prefix text DEFAULT 'FVN',
  p_note text DEFAULT 'v4.1.0 batch'
)
RETURNS TABLE(plaintext_key text, key_hash text, status text)
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_admin uuid;
  v_i integer;
  v_raw text;
  v_hash text;
BEGIN
  v_admin := public.fv_require_admin();
  IF p_count < 1 OR p_count > 500 THEN
    RAISE EXCEPTION 'p_count must be between 1 and 500';
  END IF;

  FOR v_i IN 1..p_count LOOP
    v_raw := upper(p_prefix || '-' || encode(gen_random_bytes(3), 'hex') || '-' || encode(gen_random_bytes(3), 'hex') || '-' || encode(gen_random_bytes(3), 'hex'));
    v_hash := encode(digest(v_raw, 'sha256'), 'hex');
    -- Insert into existing activation_keys table if schema matches (key_hash, status, note)
    BEGIN
      INSERT INTO public.activation_keys (key_hash, status, note)
      VALUES (v_hash, 'unused', p_note);
    EXCEPTION WHEN undefined_table OR undefined_column THEN
      RAISE EXCEPTION 'activation_keys table requires columns (key_hash, status, note)';
    END;
    plaintext_key := v_raw;
    key_hash := v_hash;
    status := 'unused';
    RETURN NEXT;
  END LOOP;

  INSERT INTO public.fv_admin_audit_logs (admin_user_id, action, target_ref, details)
  VALUES (v_admin, 'create_keys', p_prefix, jsonb_build_object('count', p_count, 'note', p_note));
END;
$$;

CREATE OR REPLACE FUNCTION public.fv_admin_revoke_key(p_key_hash text)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_admin uuid;
  v_rows integer;
BEGIN
  v_admin := public.fv_require_admin();
  UPDATE public.activation_keys
     SET status = 'revoked'
   WHERE key_hash = p_key_hash
     AND status = 'unused';
  GET DIAGNOSTICS v_rows = ROW_COUNT;
  IF v_rows > 0 THEN
    INSERT INTO public.fv_admin_audit_logs (admin_user_id, action, target_ref, details)
    VALUES (v_admin, 'revoke_key', left(p_key_hash, 12), '{}'::jsonb);
    RETURN true;
  END IF;
  RETURN false;
END;
$$;
