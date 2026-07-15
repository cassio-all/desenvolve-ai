-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-aaacfad548
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2010', 'Ana Reembolso', 'concluido', 200.1, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5048', 'Bruno Reembolso', 'ativo', 350.48, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3447', 'Carla Reembolso', 'cancelado', 424.47, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3379', 'Diego Reembolso', 'cancelado', 93.79, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1045', 'Elena Reembolso', 'pendente', 450.45, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6179', 'Fábio Reembolso', 'cancelado', 211.79, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6443', 'Gisele Reembolso', 'cancelado', 234.43, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1620', 'Hugo Reembolso', 'ativo', 416.2, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-aaacfad548');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6564', 'Ana Despesa', 'ativo', 45.64, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6506', 'Bruno Despesa', 'concluido', 445.06, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2288', 'Carla Despesa', 'ativo', 362.88, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6035', 'Diego Despesa', 'cancelado', 400.35, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7816', 'Elena Despesa', 'ativo', 338.16, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8849', 'Fábio Despesa', 'pendente', 488.49, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-9420', 'Gisele Despesa', 'ativo', 224.2, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-aaacfad548');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4983', 'Hugo Despesa', 'cancelado', 439.83, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-aaacfad548');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9504', 'Ana Colaborador', 'ativo', 25.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-aaacfad548', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1719', 'Bruno Colaborador', 'cancelado', 227.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-aaacfad548', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7776', 'Carla Colaborador', 'ativo', 467.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-aaacfad548', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3784', 'Diego Colaborador', 'ativo', 357.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-aaacfad548', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1479', 'Elena Colaborador', 'cancelado', 234.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-aaacfad548', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4018', 'Fábio Colaborador', 'concluido', 460.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-aaacfad548', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7374', 'Gisele Colaborador', 'concluido', 353.74, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-aaacfad548', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8905', 'Hugo Colaborador', 'pendente', 109.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-aaacfad548', 'hugo.colaborador8@exemplo.local', 'operador');
