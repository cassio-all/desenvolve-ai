-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7631c6906c
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2715', 'Ana Reembolso', 'cancelado', 297.15, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2440', 'Bruno Reembolso', 'ativo', 164.4, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3924', 'Carla Reembolso', 'ativo', 369.24, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3957', 'Diego Reembolso', 'pendente', 289.57, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1426', 'Elena Reembolso', 'concluido', 444.26, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4314', 'Fábio Reembolso', 'concluido', 303.14, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1402', 'Gisele Reembolso', 'concluido', 124.02, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8804', 'Hugo Reembolso', 'ativo', 398.04, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7631c6906c');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7671', 'Ana Despesa', 'cancelado', 366.71, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1610', 'Bruno Despesa', 'concluido', 116.1, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1842', 'Carla Despesa', 'concluido', 358.42, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8654', 'Diego Despesa', 'concluido', 26.54, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1060', 'Elena Despesa', 'ativo', 230.6, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5434', 'Fábio Despesa', 'concluido', 114.34, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4259', 'Gisele Despesa', 'cancelado', 212.59, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7631c6906c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1021', 'Hugo Despesa', 'pendente', 180.21, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7631c6906c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1508', 'Ana Colaborador', 'ativo', 105.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7631c6906c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2753', 'Bruno Colaborador', 'pendente', 37.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7631c6906c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1334', 'Carla Colaborador', 'concluido', 473.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7631c6906c', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6982', 'Diego Colaborador', 'concluido', 219.82, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7631c6906c', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5520', 'Elena Colaborador', 'ativo', 375.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7631c6906c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6298', 'Fábio Colaborador', 'concluido', 22.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7631c6906c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2853', 'Gisele Colaborador', 'pendente', 308.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7631c6906c', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2168', 'Hugo Colaborador', 'ativo', 391.68, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7631c6906c', 'hugo.colaborador8@exemplo.local', 'admin');
