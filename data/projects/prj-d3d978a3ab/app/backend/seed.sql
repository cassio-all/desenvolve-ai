-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d3d978a3ab
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9193', 'Ana Nota', 'pendente', 131.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7459', 'Bruno Nota', 'cancelado', 274.59, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6397', 'Carla Nota', 'pendente', 493.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3063', 'Diego Nota', 'cancelado', 40.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3443', 'Elena Nota', 'cancelado', 154.43, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9876', 'Fábio Nota', 'ativo', 138.76, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2638', 'Gisele Nota', 'concluido', 356.38, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8628', 'Hugo Nota', 'ativo', 116.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d3d978a3ab');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2751', 'Ana Colaborador', 'cancelado', 67.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6457', 'Bruno Colaborador', 'pendente', 284.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8712', 'Carla Colaborador', 'ativo', 77.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7760', 'Diego Colaborador', 'ativo', 17.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9583', 'Elena Colaborador', 'cancelado', 135.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8290', 'Fábio Colaborador', 'concluido', 42.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7996', 'Gisele Colaborador', 'ativo', 219.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5392', 'Hugo Colaborador', 'ativo', 383.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d3d978a3ab', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8591', 'Ana Valor', 'cancelado', 325.91, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4203', 'Bruno Valor', 'cancelado', 72.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1501', 'Carla Valor', 'pendente', 45.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4903', 'Diego Valor', 'cancelado', 289.03, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3659', 'Elena Valor', 'cancelado', 96.59, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3466', 'Fábio Valor', 'concluido', 94.66, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6935', 'Gisele Valor', 'cancelado', 149.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1076', 'Hugo Valor', 'ativo', 220.76, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d3d978a3ab');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3130', 'Ana Centro', 'concluido', 451.3, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1465', 'Bruno Centro', 'pendente', 114.65, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1321', 'Carla Centro', 'pendente', 393.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9838', 'Diego Centro', 'concluido', 318.38, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3581', 'Elena Centro', 'pendente', 135.81, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4621', 'Fábio Centro', 'pendente', 466.21, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2704', 'Gisele Centro', 'ativo', 87.04, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7838', 'Hugo Centro', 'concluido', 408.38, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d3d978a3ab');
