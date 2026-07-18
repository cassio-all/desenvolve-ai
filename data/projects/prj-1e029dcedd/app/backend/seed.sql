-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1e029dcedd
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1582', 'Ana Reembolso', 'concluido', 475.82, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6691', 'Bruno Reembolso', 'cancelado', 126.91, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1730', 'Carla Reembolso', 'concluido', 217.3, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9200', 'Diego Reembolso', 'ativo', 172.0, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5394', 'Elena Reembolso', 'concluido', 173.94, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5278', 'Fábio Reembolso', 'concluido', 252.78, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6418', 'Gisele Reembolso', 'concluido', 374.18, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4208', 'Hugo Reembolso', 'ativo', 442.08, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1e029dcedd');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6169', 'Ana Despesa', 'pendente', 381.69, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3726', 'Bruno Despesa', 'concluido', 257.26, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3176', 'Carla Despesa', 'ativo', 141.76, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1764', 'Diego Despesa', 'ativo', 127.64, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2904', 'Elena Despesa', 'ativo', 369.04, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9937', 'Fábio Despesa', 'pendente', 449.37, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4871', 'Gisele Despesa', 'cancelado', 368.71, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1e029dcedd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5119', 'Hugo Despesa', 'cancelado', 461.19, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1e029dcedd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4751', 'Ana Colaborador', 'cancelado', 407.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3367', 'Bruno Colaborador', 'cancelado', 473.67, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9551', 'Carla Colaborador', 'cancelado', 345.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9863', 'Diego Colaborador', 'cancelado', 198.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7371', 'Elena Colaborador', 'cancelado', 383.71, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7479', 'Fábio Colaborador', 'cancelado', 194.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2712', 'Gisele Colaborador', 'ativo', 317.12, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8390', 'Hugo Colaborador', 'concluido', 163.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1e029dcedd', 'hugo.colaborador8@exemplo.local', 'gestor');
