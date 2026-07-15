-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bd0209f199
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2402', 'Ana Reembolso', 'concluido', 344.02, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7460', 'Bruno Reembolso', 'ativo', 384.6, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5766', 'Carla Reembolso', 'concluido', 87.66, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4691', 'Diego Reembolso', 'cancelado', 496.91, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6289', 'Elena Reembolso', 'pendente', 212.89, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2976', 'Fábio Reembolso', 'ativo', 469.76, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9650', 'Gisele Reembolso', 'concluido', 486.5, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8796', 'Hugo Reembolso', 'ativo', 447.96, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-bd0209f199');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2508', 'Ana Despesa', 'ativo', 315.08, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1253', 'Bruno Despesa', 'pendente', 262.53, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4852', 'Carla Despesa', 'ativo', 308.52, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6561', 'Diego Despesa', 'pendente', 205.61, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1679', 'Elena Despesa', 'cancelado', 136.79, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3581', 'Fábio Despesa', 'pendente', 265.81, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4598', 'Gisele Despesa', 'concluido', 225.98, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-bd0209f199');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3265', 'Hugo Despesa', 'pendente', 22.65, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-bd0209f199');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3124', 'Ana Colaborador', 'ativo', 311.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bd0209f199', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7843', 'Bruno Colaborador', 'cancelado', 288.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bd0209f199', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6112', 'Carla Colaborador', 'ativo', 451.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bd0209f199', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4860', 'Diego Colaborador', 'ativo', 128.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bd0209f199', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4382', 'Elena Colaborador', 'concluido', 483.82, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bd0209f199', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2767', 'Fábio Colaborador', 'cancelado', 397.67, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bd0209f199', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7034', 'Gisele Colaborador', 'concluido', 300.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bd0209f199', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8958', 'Hugo Colaborador', 'concluido', 489.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bd0209f199', 'hugo.colaborador8@exemplo.local', 'gestor');
