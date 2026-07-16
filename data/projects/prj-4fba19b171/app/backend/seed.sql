-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4fba19b171
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4254', 'Ana Reembolso', 'concluido', 302.54, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6770', 'Bruno Reembolso', 'concluido', 217.7, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9057', 'Carla Reembolso', 'pendente', 240.57, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2789', 'Diego Reembolso', 'pendente', 137.89, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9345', 'Elena Reembolso', 'pendente', 73.45, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2783', 'Fábio Reembolso', 'cancelado', 107.83, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4220', 'Gisele Reembolso', 'ativo', 292.2, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6647', 'Hugo Reembolso', 'cancelado', 156.47, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-4fba19b171');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1583', 'Ana Despesa', 'cancelado', 105.83, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8730', 'Bruno Despesa', 'concluido', 247.3, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8320', 'Carla Despesa', 'ativo', 123.2, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3285', 'Diego Despesa', 'pendente', 42.85, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2445', 'Elena Despesa', 'pendente', 494.45, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1499', 'Fábio Despesa', 'cancelado', 184.99, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-9352', 'Gisele Despesa', 'ativo', 263.52, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-4fba19b171');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1894', 'Hugo Despesa', 'concluido', 308.94, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-4fba19b171');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2345', 'Ana Colaborador', 'pendente', 223.45, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4fba19b171', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7828', 'Bruno Colaborador', 'ativo', 248.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4fba19b171', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1551', 'Carla Colaborador', 'cancelado', 205.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4fba19b171', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1077', 'Diego Colaborador', 'pendente', 380.77, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4fba19b171', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9882', 'Elena Colaborador', 'concluido', 108.82, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4fba19b171', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1712', 'Fábio Colaborador', 'ativo', 377.12, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4fba19b171', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6146', 'Gisele Colaborador', 'concluido', 321.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4fba19b171', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2383', 'Hugo Colaborador', 'cancelado', 393.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4fba19b171', 'hugo.colaborador8@exemplo.local', 'usuario');
