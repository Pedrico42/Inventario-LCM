-- =============================================
-- Execute no Supabase > SQL Editor
-- Cria uma função segura para admins criarem usuários
-- =============================================

CREATE OR REPLACE FUNCTION create_user_by_admin(
  user_email TEXT,
  user_password TEXT,
  user_name TEXT,
  user_role TEXT DEFAULT 'viewer'
)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  calling_role TEXT;
  new_user_id UUID;
  result JSON;
BEGIN
  -- Verifica se quem está chamando é admin
  SELECT role INTO calling_role FROM profiles WHERE id = auth.uid();
  IF calling_role != 'admin' THEN
    RAISE EXCEPTION 'Acesso negado: apenas administradores podem criar usuários';
  END IF;

  -- Cria o usuário via auth
  SELECT id INTO new_user_id FROM auth.users WHERE email = user_email;
  IF new_user_id IS NOT NULL THEN
    RAISE EXCEPTION 'Este e-mail já está cadastrado';
  END IF;

  -- Insere diretamente no auth.users (forma segura via SECURITY DEFINER)
  INSERT INTO auth.users (
    email,
    encrypted_password,
    email_confirmed_at,
    raw_user_meta_data,
    created_at,
    updated_at,
    role,
    aud
  ) VALUES (
    user_email,
    crypt(user_password, gen_salt('bf')),
    NOW(),
    jsonb_build_object('name', user_name, 'role', user_role),
    NOW(),
    NOW(),
    'authenticated',
    'authenticated'
  ) RETURNING id INTO new_user_id;

  -- Cria o perfil manualmente (caso o trigger falhe)
  INSERT INTO public.profiles (id, name, email, role)
  VALUES (new_user_id, user_name, user_email, user_role)
  ON CONFLICT (id) DO UPDATE SET name = user_name, role = user_role;

  result := json_build_object('id', new_user_id, 'email', user_email, 'name', user_name, 'role', user_role);
  RETURN result;
END;
$$;

-- Permissão para usuários autenticados chamarem a função
GRANT EXECUTE ON FUNCTION create_user_by_admin TO authenticated;
