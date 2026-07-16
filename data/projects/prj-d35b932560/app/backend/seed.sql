-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d35b932560
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7056', 'Ana Reembolso', 'ativo', 80.56, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6611', 'Bruno Reembolso', 'cancelado', 466.11, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5711', 'Carla Reembolso', 'cancelado', 77.11, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9581', 'Diego Reembolso', 'pendente', 485.81, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8474', 'Elena Reembolso', 'concluido', 184.74, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4029', 'Fábio Reembolso', 'pendente', 340.29, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7595', 'Gisele Reembolso', 'cancelado', 125.95, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8657', 'Hugo Reembolso', 'pendente', 336.57, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-d35b932560');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5564', 'Ana Despesa', 'ativo', 215.64, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2032', 'Bruno Despesa', 'ativo', 430.32, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6284', 'Carla Despesa', 'ativo', 112.84, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2040', 'Diego Despesa', 'ativo', 80.4, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8556', 'Elena Despesa', 'ativo', 205.56, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9802', 'Fábio Despesa', 'concluido', 268.02, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1025', 'Gisele Despesa', 'pendente', 500.25, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-d35b932560');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6675', 'Hugo Despesa', 'cancelado', 106.75, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-d35b932560');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6423', 'Ana Colaborador', 'cancelado', 334.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d35b932560', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6407', 'Bruno Colaborador', 'cancelado', 194.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d35b932560', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9774', 'Carla Colaborador', 'concluido', 47.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d35b932560', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3171', 'Diego Colaborador', 'cancelado', 481.71, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d35b932560', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5207', 'Elena Colaborador', 'cancelado', 152.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d35b932560', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9103', 'Fábio Colaborador', 'cancelado', 371.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d35b932560', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9181', 'Gisele Colaborador', 'pendente', 211.81, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d35b932560', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6516', 'Hugo Colaborador', 'ativo', 285.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d35b932560', 'hugo.colaborador8@exemplo.local', 'admin');
