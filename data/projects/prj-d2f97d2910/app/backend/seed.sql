-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d2f97d2910
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8566', 'Ana Reembolso', 'concluido', 455.66, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9349', 'Bruno Reembolso', 'pendente', 213.49, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2359', 'Carla Reembolso', 'cancelado', 143.59, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7421', 'Diego Reembolso', 'pendente', 324.21, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7361', 'Elena Reembolso', 'pendente', 23.61, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1512', 'Fábio Reembolso', 'ativo', 405.12, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8087', 'Gisele Reembolso', 'cancelado', 160.87, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1006', 'Hugo Reembolso', 'concluido', 180.06, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-d2f97d2910');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4423', 'Ana Despesa', 'cancelado', 194.23, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7633', 'Bruno Despesa', 'pendente', 296.33, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2879', 'Carla Despesa', 'cancelado', 408.79, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5667', 'Diego Despesa', 'cancelado', 466.67, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3673', 'Elena Despesa', 'pendente', 116.73, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5817', 'Fábio Despesa', 'pendente', 58.17, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5924', 'Gisele Despesa', 'ativo', 399.24, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-d2f97d2910');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1166', 'Hugo Despesa', 'concluido', 501.66, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-d2f97d2910');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2656', 'Ana Colaborador', 'ativo', 186.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4530', 'Bruno Colaborador', 'concluido', 185.3, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4843', 'Carla Colaborador', 'cancelado', 408.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9722', 'Diego Colaborador', 'concluido', 27.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2253', 'Elena Colaborador', 'pendente', 172.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2470', 'Fábio Colaborador', 'concluido', 44.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9139', 'Gisele Colaborador', 'cancelado', 401.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6407', 'Hugo Colaborador', 'cancelado', 294.07, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d2f97d2910', 'hugo.colaborador8@exemplo.local', 'usuario');
