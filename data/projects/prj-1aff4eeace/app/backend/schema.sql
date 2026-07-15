-- schema gerado/ampliado para comportar seed da fábrica
-- origem: synthetic
CREATE TABLE IF NOT EXISTS aluno (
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

CREATE TABLE IF NOT EXISTS curso (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS matricula (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS avaliacao (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);
