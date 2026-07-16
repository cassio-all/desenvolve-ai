-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-18e2b00913
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1516', 'Ana Reembolso', 'ativo', 195.16, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8755', 'Bruno Reembolso', 'cancelado', 107.55, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3358', 'Carla Reembolso', 'concluido', 63.58, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6631', 'Diego Reembolso', 'cancelado', 346.31, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7262', 'Elena Reembolso', 'concluido', 402.62, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1896', 'Fábio Reembolso', 'ativo', 498.96, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6857', 'Gisele Reembolso', 'pendente', 298.57, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9733', 'Hugo Reembolso', 'pendente', 297.33, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-18e2b00913');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9584', 'Ana Despesa', 'ativo', 85.84, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8715', 'Bruno Despesa', 'cancelado', 27.15, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6484', 'Carla Despesa', 'ativo', 314.84, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8094', 'Diego Despesa', 'concluido', 270.94, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7279', 'Elena Despesa', 'cancelado', 482.79, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8203', 'Fábio Despesa', 'cancelado', 162.03, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2056', 'Gisele Despesa', 'ativo', 30.56, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-18e2b00913');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1128', 'Hugo Despesa', 'ativo', 61.28, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-18e2b00913');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3258', 'Ana Colaborador', 'concluido', 112.58, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-18e2b00913', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7058', 'Bruno Colaborador', 'concluido', 90.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-18e2b00913', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7203', 'Carla Colaborador', 'cancelado', 112.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-18e2b00913', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1478', 'Diego Colaborador', 'concluido', 374.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-18e2b00913', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7603', 'Elena Colaborador', 'cancelado', 136.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-18e2b00913', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3290', 'Fábio Colaborador', 'concluido', 292.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-18e2b00913', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2825', 'Gisele Colaborador', 'pendente', 338.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-18e2b00913', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6564', 'Hugo Colaborador', 'ativo', 485.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-18e2b00913', 'hugo.colaborador8@exemplo.local', 'admin');
