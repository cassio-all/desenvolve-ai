-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-240c44b18f
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6575', 'Ana Reembolso', 'cancelado', 85.75, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4022', 'Bruno Reembolso', 'concluido', 300.22, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6376', 'Carla Reembolso', 'ativo', 453.76, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4502', 'Diego Reembolso', 'concluido', 495.02, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3187', 'Elena Reembolso', 'cancelado', 491.87, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1294', 'Fábio Reembolso', 'concluido', 262.94, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3927', 'Gisele Reembolso', 'cancelado', 39.27, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3924', 'Hugo Reembolso', 'ativo', 399.24, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-240c44b18f');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5593', 'Ana Despesa', 'pendente', 55.93, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9183', 'Bruno Despesa', 'cancelado', 11.83, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8881', 'Carla Despesa', 'pendente', 18.81, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3533', 'Diego Despesa', 'pendente', 25.33, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3904', 'Elena Despesa', 'ativo', 49.04, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5298', 'Fábio Despesa', 'concluido', 102.98, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8260', 'Gisele Despesa', 'ativo', 302.6, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-240c44b18f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1914', 'Hugo Despesa', 'concluido', 139.14, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-240c44b18f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9846', 'Ana Colaborador', 'concluido', 478.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-240c44b18f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1453', 'Bruno Colaborador', 'pendente', 334.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-240c44b18f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8259', 'Carla Colaborador', 'cancelado', 52.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-240c44b18f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8967', 'Diego Colaborador', 'cancelado', 169.67, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-240c44b18f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3361', 'Elena Colaborador', 'pendente', 23.61, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-240c44b18f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1018', 'Fábio Colaborador', 'concluido', 10.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-240c44b18f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8676', 'Gisele Colaborador', 'ativo', 416.76, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-240c44b18f', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6880', 'Hugo Colaborador', 'ativo', 178.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-240c44b18f', 'hugo.colaborador8@exemplo.local', 'admin');
