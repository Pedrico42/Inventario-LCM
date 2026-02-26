-- =============================================
-- INVENTÁRIO TI LCM — Script de criação das tabelas
-- Execute este SQL no Supabase > SQL Editor
-- =============================================

-- Tabela de Computadores
CREATE TABLE IF NOT EXISTS computers (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::text,
  host_name TEXT NOT NULL,
  asset_tag TEXT,
  "user" TEXT,
  model TEXT,
  status TEXT DEFAULT 'Ativo',
  department TEXT,
  location TEXT,
  purchase_date TEXT,
  warranty_expiry TEXT,
  cpu TEXT,
  ram TEXT,
  storage TEXT,
  gpu TEXT,
  os TEXT,
  maintenance_history JSONB DEFAULT '[]',
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabela de Impressoras
CREATE TABLE IF NOT EXISTS printers (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::text,
  model TEXT NOT NULL,
  host_name TEXT,
  serial_number TEXT,
  ip_address TEXT,
  mac_address TEXT,
  department TEXT,
  location TEXT,
  status TEXT DEFAULT 'Ativo',
  purchase_date TEXT,
  warranty_expiry TEXT,
  maintenance_history JSONB DEFAULT '[]',
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabela de Licenças
CREATE TABLE IF NOT EXISTS licenses (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::text,
  software_name TEXT NOT NULL,
  publisher TEXT,
  product_key TEXT,
  license_type TEXT DEFAULT 'Assinatura',
  seats INTEGER DEFAULT 1,
  linked_computer TEXT,
  department TEXT,
  activation_date TEXT,
  expiry_date TEXT,
  cost NUMERIC,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabela de Contratos
CREATE TABLE IF NOT EXISTS contracts (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::text,
  vendor_name TEXT NOT NULL,
  contact_name TEXT,
  contact_email TEXT,
  description TEXT,
  type TEXT DEFAULT 'Fornecedor',
  start_date TEXT,
  end_date TEXT,
  value NUMERIC DEFAULT 0,
  status TEXT DEFAULT 'Vigente',
  file_name TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Tabela de Servidores
CREATE TABLE IF NOT EXISTS servers (
  id TEXT PRIMARY KEY DEFAULT gen_random_uuid()::text,
  host_name TEXT NOT NULL,
  ip_address TEXT,
  os TEXT,
  cpu INTEGER DEFAULT 1,
  ram INTEGER DEFAULT 1,
  storage_units JSONB DEFAULT '[]',
  environment TEXT DEFAULT 'Desenvolvimento',
  status TEXT DEFAULT 'Ativo',
  location TEXT,
  purchase_date TEXT,
  warranty_expiry TEXT,
  maintenance_history JSONB DEFAULT '[]',
  observations TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Desabilitar RLS (Row Level Security) para acesso público sem autenticação
ALTER TABLE computers DISABLE ROW LEVEL SECURITY;
ALTER TABLE printers DISABLE ROW LEVEL SECURITY;
ALTER TABLE licenses DISABLE ROW LEVEL SECURITY;
ALTER TABLE contracts DISABLE ROW LEVEL SECURITY;
ALTER TABLE servers DISABLE ROW LEVEL SECURITY;

-- Dar permissão de leitura e escrita para usuários anônimos
GRANT ALL ON computers TO anon;
GRANT ALL ON printers TO anon;
GRANT ALL ON licenses TO anon;
GRANT ALL ON contracts TO anon;
GRANT ALL ON servers TO anon;
