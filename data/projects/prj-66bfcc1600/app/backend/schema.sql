-- schema gerado/ampliado para comportar seed da fábrica
-- origem: fontes declaradas (+ seed de bootstrap)
CREATE TABLE IF NOT EXISTS colaborador (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT,
  email TEXT,
  papel TEXT
);

CREATE TABLE IF NOT EXISTS solicitacao (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT,
  referencia TEXT,
  prioridade TEXT
);

CREATE TABLE IF NOT EXISTS aprovacao (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS anexo (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);
