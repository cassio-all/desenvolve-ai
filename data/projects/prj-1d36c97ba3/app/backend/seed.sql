-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1d36c97ba3
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1827', 'Ana Reembolso', 'cancelado', 48.27, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8845', 'Bruno Reembolso', 'pendente', 498.45, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3643', 'Carla Reembolso', 'cancelado', 86.43, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8491', 'Diego Reembolso', 'cancelado', 234.91, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7657', 'Elena Reembolso', 'pendente', 346.57, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7818', 'Fábio Reembolso', 'concluido', 178.18, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4373', 'Gisele Reembolso', 'pendente', 233.73, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6501', 'Hugo Reembolso', 'pendente', 255.01, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1d36c97ba3');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3379', 'Ana Despesa', 'cancelado', 123.79, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4616', 'Bruno Despesa', 'ativo', 266.16, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8123', 'Carla Despesa', 'cancelado', 41.23, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9189', 'Diego Despesa', 'pendente', 261.89, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9663', 'Elena Despesa', 'cancelado', 66.63, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8434', 'Fábio Despesa', 'concluido', 244.34, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6719', 'Gisele Despesa', 'cancelado', 187.19, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1d36c97ba3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2773', 'Hugo Despesa', 'pendente', 157.73, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1d36c97ba3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7793', 'Ana Colaborador', 'pendente', 17.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9653', 'Bruno Colaborador', 'pendente', 436.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8882', 'Carla Colaborador', 'concluido', 148.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8489', 'Diego Colaborador', 'pendente', 424.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2652', 'Elena Colaborador', 'ativo', 276.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7895', 'Fábio Colaborador', 'cancelado', 298.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6716', 'Gisele Colaborador', 'ativo', 67.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9272', 'Hugo Colaborador', 'ativo', 332.72, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1d36c97ba3', 'hugo.colaborador8@exemplo.local', 'admin');
