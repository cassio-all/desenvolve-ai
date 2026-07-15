-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fc44a4957a
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2263', 'Ana Reembolso', 'cancelado', 422.63, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5027', 'Bruno Reembolso', 'cancelado', 400.27, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2356', 'Carla Reembolso', 'ativo', 363.56, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9491', 'Diego Reembolso', 'cancelado', 134.91, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5166', 'Elena Reembolso', 'concluido', 491.66, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5581', 'Fábio Reembolso', 'pendente', 495.81, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8880', 'Gisele Reembolso', 'ativo', 228.8, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6127', 'Hugo Reembolso', 'cancelado', 261.27, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-fc44a4957a');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5102', 'Ana Despesa', 'concluido', 481.02, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5710', 'Bruno Despesa', 'concluido', 57.1, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1451', 'Carla Despesa', 'cancelado', 54.51, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8043', 'Diego Despesa', 'cancelado', 130.43, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6244', 'Elena Despesa', 'ativo', 192.44, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3420', 'Fábio Despesa', 'ativo', 204.2, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8271', 'Gisele Despesa', 'cancelado', 332.71, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-fc44a4957a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9458', 'Hugo Despesa', 'concluido', 134.58, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-fc44a4957a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3502', 'Ana Colaborador', 'concluido', 65.02, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9923', 'Bruno Colaborador', 'cancelado', 479.23, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7006', 'Carla Colaborador', 'concluido', 30.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4749', 'Diego Colaborador', 'pendente', 117.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3515', 'Elena Colaborador', 'cancelado', 435.15, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6152', 'Fábio Colaborador', 'ativo', 91.52, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8292', 'Gisele Colaborador', 'ativo', 122.92, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6333', 'Hugo Colaborador', 'pendente', 83.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fc44a4957a', 'hugo.colaborador8@exemplo.local', 'operador');
