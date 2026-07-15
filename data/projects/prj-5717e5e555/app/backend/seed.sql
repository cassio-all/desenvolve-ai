-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5717e5e555
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9714', 'Ana Reembolso', 'concluido', 467.14, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7223', 'Bruno Reembolso', 'cancelado', 402.23, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7970', 'Carla Reembolso', 'concluido', 469.7, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6431', 'Diego Reembolso', 'cancelado', 44.31, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8718', 'Elena Reembolso', 'concluido', 487.18, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9378', 'Fábio Reembolso', 'concluido', 243.78, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7888', 'Gisele Reembolso', 'ativo', 418.88, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9520', 'Hugo Reembolso', 'ativo', 215.2, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-5717e5e555');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1851', 'Ana Despesa', 'cancelado', 268.51, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3341', 'Bruno Despesa', 'pendente', 293.41, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9380', 'Carla Despesa', 'ativo', 273.8, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2919', 'Diego Despesa', 'cancelado', 429.19, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3980', 'Elena Despesa', 'ativo', 309.8, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8134', 'Fábio Despesa', 'concluido', 111.34, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5052', 'Gisele Despesa', 'ativo', 470.52, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-5717e5e555');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7481', 'Hugo Despesa', 'pendente', 344.81, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-5717e5e555');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1135', 'Ana Colaborador', 'cancelado', 371.35, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5717e5e555', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7105', 'Bruno Colaborador', 'pendente', 211.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5717e5e555', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4551', 'Carla Colaborador', 'cancelado', 95.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5717e5e555', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2093', 'Diego Colaborador', 'pendente', 280.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5717e5e555', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4493', 'Elena Colaborador', 'pendente', 94.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5717e5e555', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6330', 'Fábio Colaborador', 'concluido', 153.3, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5717e5e555', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7489', 'Gisele Colaborador', 'pendente', 344.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5717e5e555', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6152', 'Hugo Colaborador', 'ativo', 201.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5717e5e555', 'hugo.colaborador8@exemplo.local', 'admin');
