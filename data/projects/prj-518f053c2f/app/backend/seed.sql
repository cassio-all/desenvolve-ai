-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-518f053c2f
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4246', 'Ana Reembolso', 'concluido', 252.46, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1786', 'Bruno Reembolso', 'concluido', 197.86, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4675', 'Carla Reembolso', 'cancelado', 446.75, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9195', 'Diego Reembolso', 'cancelado', 491.95, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7544', 'Elena Reembolso', 'ativo', 425.44, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4446', 'Fábio Reembolso', 'concluido', 244.46, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4337', 'Gisele Reembolso', 'pendente', 283.37, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7659', 'Hugo Reembolso', 'cancelado', 176.59, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-518f053c2f');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5337', 'Ana Despesa', 'pendente', 463.37, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9292', 'Bruno Despesa', 'ativo', 52.92, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7950', 'Carla Despesa', 'concluido', 259.5, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6861', 'Diego Despesa', 'pendente', 488.61, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9080', 'Elena Despesa', 'ativo', 220.8, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7257', 'Fábio Despesa', 'pendente', 242.57, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-9333', 'Gisele Despesa', 'pendente', 173.33, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-518f053c2f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1490', 'Hugo Despesa', 'concluido', 454.9, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-518f053c2f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8012', 'Ana Colaborador', 'ativo', 340.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-518f053c2f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8409', 'Bruno Colaborador', 'pendente', 74.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-518f053c2f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5205', 'Carla Colaborador', 'pendente', 402.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-518f053c2f', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4215', 'Diego Colaborador', 'cancelado', 102.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-518f053c2f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9174', 'Elena Colaborador', 'concluido', 421.74, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-518f053c2f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5414', 'Fábio Colaborador', 'concluido', 274.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-518f053c2f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4775', 'Gisele Colaborador', 'cancelado', 17.75, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-518f053c2f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8417', 'Hugo Colaborador', 'pendente', 424.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-518f053c2f', 'hugo.colaborador8@exemplo.local', 'operador');
