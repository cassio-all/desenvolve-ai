-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6131802adc
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6957', 'Ana Reembolso', 'pendente', 89.57, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2175', 'Bruno Reembolso', 'cancelado', 291.75, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1925', 'Carla Reembolso', 'pendente', 379.25, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5839', 'Diego Reembolso', 'cancelado', 378.39, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5881', 'Elena Reembolso', 'pendente', 58.81, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9981', 'Fábio Reembolso', 'pendente', 79.81, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9762', 'Gisele Reembolso', 'concluido', 267.62, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7927', 'Hugo Reembolso', 'cancelado', 59.27, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-6131802adc');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5740', 'Ana Despesa', 'ativo', 67.4, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3815', 'Bruno Despesa', 'cancelado', 348.15, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3629', 'Carla Despesa', 'pendente', 466.29, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9193', 'Diego Despesa', 'pendente', 361.93, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9750', 'Elena Despesa', 'concluido', 97.5, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2576', 'Fábio Despesa', 'ativo', 165.76, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2629', 'Gisele Despesa', 'pendente', 186.29, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-6131802adc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2260', 'Hugo Despesa', 'ativo', 42.6, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-6131802adc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1409', 'Ana Colaborador', 'pendente', 314.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6131802adc', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6952', 'Bruno Colaborador', 'ativo', 49.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6131802adc', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9608', 'Carla Colaborador', 'ativo', 66.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6131802adc', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2373', 'Diego Colaborador', 'pendente', 303.73, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6131802adc', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1699', 'Elena Colaborador', 'cancelado', 66.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6131802adc', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7771', 'Fábio Colaborador', 'cancelado', 297.71, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6131802adc', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3929', 'Gisele Colaborador', 'pendente', 249.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6131802adc', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6428', 'Hugo Colaborador', 'ativo', 24.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6131802adc', 'hugo.colaborador8@exemplo.local', 'admin');
