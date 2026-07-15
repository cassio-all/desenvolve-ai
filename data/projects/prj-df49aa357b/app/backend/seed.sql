-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-df49aa357b
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2360', 'Ana Reembolso', 'ativo', 473.6, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7151', 'Bruno Reembolso', 'cancelado', 431.51, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1506', 'Carla Reembolso', 'concluido', 355.06, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2851', 'Diego Reembolso', 'cancelado', 428.51, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6032', 'Elena Reembolso', 'ativo', 480.32, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9240', 'Fábio Reembolso', 'ativo', 352.4, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4191', 'Gisele Reembolso', 'cancelado', 441.91, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8312', 'Hugo Reembolso', 'ativo', 433.12, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-df49aa357b');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3069', 'Ana Despesa', 'pendente', 260.69, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5510', 'Bruno Despesa', 'concluido', 135.1, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7756', 'Carla Despesa', 'ativo', 347.56, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1749', 'Diego Despesa', 'pendente', 287.49, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9204', 'Elena Despesa', 'ativo', 12.04, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6014', 'Fábio Despesa', 'concluido', 150.14, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2717', 'Gisele Despesa', 'pendente', 97.17, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-df49aa357b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9156', 'Hugo Despesa', 'ativo', 301.56, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-df49aa357b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5133', 'Ana Colaborador', 'pendente', 71.33, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-df49aa357b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3715', 'Bruno Colaborador', 'cancelado', 87.15, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-df49aa357b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6629', 'Carla Colaborador', 'pendente', 496.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-df49aa357b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7365', 'Diego Colaborador', 'pendente', 193.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-df49aa357b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9446', 'Elena Colaborador', 'concluido', 84.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-df49aa357b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2721', 'Fábio Colaborador', 'pendente', 257.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-df49aa357b', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6899', 'Gisele Colaborador', 'cancelado', 438.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-df49aa357b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4232', 'Hugo Colaborador', 'ativo', 22.32, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-df49aa357b', 'hugo.colaborador8@exemplo.local', 'admin');
