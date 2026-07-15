-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c0813218d8
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3241', 'Ana Reembolso', 'pendente', 332.41, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4720', 'Bruno Reembolso', 'ativo', 347.2, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9152', 'Carla Reembolso', 'ativo', 321.52, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6677', 'Diego Reembolso', 'pendente', 146.77, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9643', 'Elena Reembolso', 'cancelado', 466.43, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1297', 'Fábio Reembolso', 'pendente', 342.97, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1695', 'Gisele Reembolso', 'cancelado', 276.95, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8876', 'Hugo Reembolso', 'ativo', 168.76, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-c0813218d8');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1128', 'Ana Despesa', 'ativo', 421.28, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3317', 'Bruno Despesa', 'pendente', 63.17, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-5138', 'Carla Despesa', 'concluido', 451.38, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1131', 'Diego Despesa', 'cancelado', 91.31, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2258', 'Elena Despesa', 'concluido', 122.58, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1105', 'Fábio Despesa', 'pendente', 381.05, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8897', 'Gisele Despesa', 'pendente', 268.97, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-c0813218d8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6577', 'Hugo Despesa', 'pendente', 335.77, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-c0813218d8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6315', 'Ana Colaborador', 'cancelado', 273.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c0813218d8', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2833', 'Bruno Colaborador', 'pendente', 208.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c0813218d8', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8379', 'Carla Colaborador', 'cancelado', 193.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c0813218d8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1195', 'Diego Colaborador', 'cancelado', 331.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c0813218d8', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3035', 'Elena Colaborador', 'cancelado', 370.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c0813218d8', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9694', 'Fábio Colaborador', 'concluido', 456.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c0813218d8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5856', 'Gisele Colaborador', 'ativo', 18.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c0813218d8', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1736', 'Hugo Colaborador', 'ativo', 257.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c0813218d8', 'hugo.colaborador8@exemplo.local', 'admin');
