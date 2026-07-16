-- schema gerado/ampliado para comportar seed da fábrica
-- origem: synthetic
CREATE TABLE IF NOT EXISTS consulta (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS paciente (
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

CREATE TABLE IF NOT EXISTS medico (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS horario (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS especialidade (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);
