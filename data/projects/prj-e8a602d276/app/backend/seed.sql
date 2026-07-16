-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e8a602d276
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4331', 'Ana Reembolso', 'cancelado', 123.31, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7821', 'Bruno Reembolso', 'pendente', 298.21, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2155', 'Carla Reembolso', 'cancelado', 501.55, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5296', 'Diego Reembolso', 'ativo', 12.96, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3516', 'Elena Reembolso', 'ativo', 285.16, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1844', 'Fábio Reembolso', 'ativo', 218.44, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8686', 'Gisele Reembolso', 'concluido', 26.86, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7530', 'Hugo Reembolso', 'concluido', 205.3, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-e8a602d276');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5862', 'Ana Despesa', 'concluido', 168.62, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2128', 'Bruno Despesa', 'ativo', 231.28, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9363', 'Carla Despesa', 'cancelado', 203.63, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1540', 'Diego Despesa', 'ativo', 355.4, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1111', 'Elena Despesa', 'cancelado', 51.11, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2746', 'Fábio Despesa', 'concluido', 357.46, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5831', 'Gisele Despesa', 'cancelado', 218.31, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-e8a602d276');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3930', 'Hugo Despesa', 'concluido', 349.3, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-e8a602d276');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2621', 'Ana Colaborador', 'pendente', 16.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e8a602d276', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3900', 'Bruno Colaborador', 'ativo', 349.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e8a602d276', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4893', 'Carla Colaborador', 'pendente', 128.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e8a602d276', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4893', 'Diego Colaborador', 'pendente', 58.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e8a602d276', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6237', 'Elena Colaborador', 'pendente', 252.37, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e8a602d276', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6670', 'Fábio Colaborador', 'concluido', 146.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e8a602d276', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6266', 'Gisele Colaborador', 'concluido', 352.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e8a602d276', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8202', 'Hugo Colaborador', 'concluido', 302.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e8a602d276', 'hugo.colaborador8@exemplo.local', 'gestor');
