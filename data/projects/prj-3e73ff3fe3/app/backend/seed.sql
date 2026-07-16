-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3e73ff3fe3
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1689', 'Ana Nota', 'pendente', 256.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2744', 'Bruno Nota', 'ativo', 397.44, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5717', 'Carla Nota', 'pendente', 287.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3383', 'Diego Nota', 'cancelado', 403.83, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7999', 'Elena Nota', 'cancelado', 229.99, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9948', 'Fábio Nota', 'ativo', 119.48, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9392', 'Gisele Nota', 'ativo', 343.92, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4745', 'Hugo Nota', 'pendente', 357.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5680', 'Ana Colaborador', 'ativo', 336.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3729', 'Bruno Colaborador', 'pendente', 227.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1520', 'Carla Colaborador', 'ativo', 135.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1022', 'Diego Colaborador', 'concluido', 150.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3535', 'Elena Colaborador', 'cancelado', 45.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5533', 'Fábio Colaborador', 'pendente', 495.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2698', 'Gisele Colaborador', 'concluido', 256.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1327', 'Hugo Colaborador', 'cancelado', 463.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3e73ff3fe3', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1230', 'Ana Valor', 'concluido', 432.3, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3533', 'Bruno Valor', 'pendente', 125.33, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5066', 'Carla Valor', 'concluido', 260.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1449', 'Diego Valor', 'pendente', 344.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4849', 'Elena Valor', 'pendente', 48.49, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2556', 'Fábio Valor', 'ativo', 495.56, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2050', 'Gisele Valor', 'concluido', 210.5, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6949', 'Hugo Valor', 'pendente', 159.49, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9473', 'Ana Centro', 'pendente', 184.73, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6815', 'Bruno Centro', 'cancelado', 488.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2372', 'Carla Centro', 'ativo', 253.72, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7178', 'Diego Centro', 'concluido', 291.78, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5690', 'Elena Centro', 'concluido', 136.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4904', 'Fábio Centro', 'ativo', 319.04, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6050', 'Gisele Centro', 'concluido', 140.5, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3237', 'Hugo Centro', 'pendente', 482.37, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3e73ff3fe3');
