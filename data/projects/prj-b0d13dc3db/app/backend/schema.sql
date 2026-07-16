-- schema gerado/ampliado para comportar seed da fábrica
-- origem: synthetic
CREATE TABLE IF NOT EXISTS nome (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);

CREATE TABLE IF NOT EXISTS statu (
  id BIGSERIAL PRIMARY KEY,
  codigo TEXT,
  nome TEXT,
  status TEXT,
  valor NUMERIC(12,2),
  descricao TEXT,
  origem TEXT,
  projeto_id TEXT
);
