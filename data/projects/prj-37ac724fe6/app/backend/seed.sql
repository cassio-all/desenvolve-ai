-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-37ac724fe6
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3987', 'Ana Reembolso', 'cancelado', 229.87, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4299', 'Bruno Reembolso', 'cancelado', 432.99, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7069', 'Carla Reembolso', 'pendente', 110.69, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5121', 'Diego Reembolso', 'pendente', 201.21, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1187', 'Elena Reembolso', 'cancelado', 191.87, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5453', 'Fábio Reembolso', 'pendente', 44.53, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8639', 'Gisele Reembolso', 'cancelado', 336.39, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8858', 'Hugo Reembolso', 'concluido', 238.58, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-37ac724fe6');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2730', 'Ana Despesa', 'concluido', 377.3, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2181', 'Bruno Despesa', 'pendente', 171.81, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1485', 'Carla Despesa', 'pendente', 44.85, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3587', 'Diego Despesa', 'cancelado', 305.87, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4418', 'Elena Despesa', 'concluido', 184.18, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2000', 'Fábio Despesa', 'ativo', 200.0, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7652', 'Gisele Despesa', 'ativo', 126.52, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-37ac724fe6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7394', 'Hugo Despesa', 'concluido', 463.94, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-37ac724fe6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5245', 'Ana Colaborador', 'pendente', 322.45, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4982', 'Bruno Colaborador', 'concluido', 219.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3606', 'Carla Colaborador', 'concluido', 116.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1041', 'Diego Colaborador', 'pendente', 370.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7091', 'Elena Colaborador', 'cancelado', 170.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5859', 'Fábio Colaborador', 'cancelado', 448.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2475', 'Gisele Colaborador', 'cancelado', 54.75, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9588', 'Hugo Colaborador', 'ativo', 285.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-37ac724fe6', 'hugo.colaborador8@exemplo.local', 'admin');
