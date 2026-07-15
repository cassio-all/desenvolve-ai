-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c7a7932b10
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7567', 'Ana Reembolso', 'cancelado', 235.67, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4139', 'Bruno Reembolso', 'cancelado', 111.39, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6588', 'Carla Reembolso', 'ativo', 465.88, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4469', 'Diego Reembolso', 'pendente', 44.69, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7749', 'Elena Reembolso', 'pendente', 237.49, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7037', 'Fábio Reembolso', 'pendente', 280.37, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1748', 'Gisele Reembolso', 'ativo', 187.48, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8798', 'Hugo Reembolso', 'concluido', 277.98, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-c7a7932b10');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2256', 'Ana Despesa', 'ativo', 152.56, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6276', 'Bruno Despesa', 'ativo', 392.76, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1532', 'Carla Despesa', 'ativo', 315.32, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1074', 'Diego Despesa', 'concluido', 170.74, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4705', 'Elena Despesa', 'pendente', 297.05, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1101', 'Fábio Despesa', 'pendente', 361.01, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1732', 'Gisele Despesa', 'ativo', 347.32, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3843', 'Hugo Despesa', 'cancelado', 98.43, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-c7a7932b10');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2160', 'Ana Colaborador', 'ativo', 101.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4421', 'Bruno Colaborador', 'pendente', 324.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9354', 'Carla Colaborador', 'concluido', 223.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5916', 'Diego Colaborador', 'ativo', 229.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5634', 'Elena Colaborador', 'concluido', 246.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1457', 'Fábio Colaborador', 'pendente', 234.57, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9146', 'Gisele Colaborador', 'concluido', 501.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4476', 'Hugo Colaborador', 'ativo', 294.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c7a7932b10', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9451', 'Ana Centro', 'cancelado', 464.51, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3577', 'Bruno Centro', 'pendente', 165.77, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3033', 'Carla Centro', 'pendente', 80.33, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5231', 'Diego Centro', 'cancelado', 222.31, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9871', 'Elena Centro', 'cancelado', 348.71, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1694', 'Fábio Centro', 'concluido', 226.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4082', 'Gisele Centro', 'concluido', 310.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c7a7932b10');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7417', 'Hugo Centro', 'pendente', 194.17, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c7a7932b10');
