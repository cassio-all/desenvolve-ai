-- schema gerado/ampliado para comportar seed da fábrica
-- origem: synthetic
CREATE TABLE IF NOT EXISTS solicitante (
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

CREATE TABLE IF NOT EXISTS ticket (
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

CREATE TABLE IF NOT EXISTS comentario (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS sla (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);
