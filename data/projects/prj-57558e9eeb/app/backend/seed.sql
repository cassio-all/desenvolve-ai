-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-57558e9eeb
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2591', 'Ana Reembolso', 'cancelado', 145.91, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3332', 'Bruno Reembolso', 'ativo', 453.32, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5827', 'Carla Reembolso', 'cancelado', 158.27, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9313', 'Diego Reembolso', 'pendente', 143.13, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6225', 'Elena Reembolso', 'pendente', 242.25, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3961', 'Fábio Reembolso', 'pendente', 159.61, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3981', 'Gisele Reembolso', 'pendente', 69.81, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7970', 'Hugo Reembolso', 'concluido', 119.7, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-57558e9eeb');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8574', 'Ana Despesa', 'concluido', 285.74, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1079', 'Bruno Despesa', 'cancelado', 210.79, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3586', 'Carla Despesa', 'concluido', 475.86, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8926', 'Diego Despesa', 'concluido', 349.26, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1994', 'Elena Despesa', 'concluido', 499.94, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7153', 'Fábio Despesa', 'pendente', 51.53, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6738', 'Gisele Despesa', 'concluido', 257.38, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-57558e9eeb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9338', 'Hugo Despesa', 'concluido', 33.38, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-57558e9eeb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3563', 'Ana Colaborador', 'cancelado', 395.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5620', 'Bruno Colaborador', 'ativo', 156.2, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9131', 'Carla Colaborador', 'cancelado', 491.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5442', 'Diego Colaborador', 'concluido', 414.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5631', 'Elena Colaborador', 'cancelado', 346.31, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8494', 'Fábio Colaborador', 'concluido', 24.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3184', 'Gisele Colaborador', 'ativo', 211.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6341', 'Hugo Colaborador', 'pendente', 103.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-57558e9eeb', 'hugo.colaborador8@exemplo.local', 'operador');
