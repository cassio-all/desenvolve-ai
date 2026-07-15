-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b2309d4394
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3883', 'Ana Reembolso', 'cancelado', 78.83, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6070', 'Bruno Reembolso', 'concluido', 360.7, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8767', 'Carla Reembolso', 'cancelado', 87.67, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1719', 'Diego Reembolso', 'cancelado', 487.19, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8700', 'Elena Reembolso', 'ativo', 147.0, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2779', 'Fábio Reembolso', 'cancelado', 297.79, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7206', 'Gisele Reembolso', 'concluido', 102.06, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8381', 'Hugo Reembolso', 'pendente', 13.81, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-b2309d4394');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5799', 'Ana Despesa', 'cancelado', 307.99, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3952', 'Bruno Despesa', 'ativo', 49.52, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1031', 'Carla Despesa', 'cancelado', 30.31, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9239', 'Diego Despesa', 'cancelado', 112.39, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7044', 'Elena Despesa', 'ativo', 170.44, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5637', 'Fábio Despesa', 'pendente', 306.37, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2237', 'Gisele Despesa', 'pendente', 302.37, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-b2309d4394');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5722', 'Hugo Despesa', 'concluido', 17.22, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-b2309d4394');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1264', 'Ana Colaborador', 'ativo', 422.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b2309d4394', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8894', 'Bruno Colaborador', 'concluido', 228.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b2309d4394', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5256', 'Carla Colaborador', 'ativo', 352.56, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b2309d4394', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8923', 'Diego Colaborador', 'cancelado', 129.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b2309d4394', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3599', 'Elena Colaborador', 'cancelado', 225.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b2309d4394', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6664', 'Fábio Colaborador', 'ativo', 126.64, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b2309d4394', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9818', 'Gisele Colaborador', 'concluido', 68.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b2309d4394', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3904', 'Hugo Colaborador', 'ativo', 449.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b2309d4394', 'hugo.colaborador8@exemplo.local', 'admin');
