-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5c3a85b3bf
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7105', 'Ana Reembolso', 'pendente', 11.05, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9603', 'Bruno Reembolso', 'cancelado', 266.03, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5111', 'Carla Reembolso', 'cancelado', 291.11, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6819', 'Diego Reembolso', 'cancelado', 368.19, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4519', 'Elena Reembolso', 'cancelado', 275.19, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5257', 'Fábio Reembolso', 'pendente', 232.57, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7055', 'Gisele Reembolso', 'cancelado', 460.55, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1704', 'Hugo Reembolso', 'ativo', 27.04, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2645', 'Ana Despesa', 'pendente', 96.45, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8095', 'Bruno Despesa', 'cancelado', 90.95, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6983', 'Carla Despesa', 'cancelado', 149.83, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3969', 'Diego Despesa', 'pendente', 379.69, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4872', 'Elena Despesa', 'ativo', 288.72, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4588', 'Fábio Despesa', 'ativo', 65.88, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6553', 'Gisele Despesa', 'pendente', 185.53, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8922', 'Hugo Despesa', 'concluido', 19.22, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-5c3a85b3bf');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9642', 'Ana Colaborador', 'concluido', 46.42, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5713', 'Bruno Colaborador', 'pendente', 257.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4939', 'Carla Colaborador', 'cancelado', 269.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3250', 'Diego Colaborador', 'concluido', 472.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8654', 'Elena Colaborador', 'concluido', 146.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9515', 'Fábio Colaborador', 'cancelado', 255.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2788', 'Gisele Colaborador', 'ativo', 477.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8651', 'Hugo Colaborador', 'cancelado', 366.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5c3a85b3bf', 'hugo.colaborador8@exemplo.local', 'usuario');
