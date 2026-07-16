-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0c1b761696
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6186', 'Ana Nota', 'concluido', 321.86, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3630', 'Bruno Nota', 'concluido', 296.3, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3150', 'Carla Nota', 'concluido', 481.5, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3120', 'Diego Nota', 'ativo', 201.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7984', 'Elena Nota', 'ativo', 419.84, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5686', 'Fábio Nota', 'concluido', 386.86, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7042', 'Gisele Nota', 'concluido', 140.42, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9684', 'Hugo Nota', 'ativo', 346.84, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0c1b761696');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4963', 'Ana Colaborador', 'cancelado', 209.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0c1b761696', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9435', 'Bruno Colaborador', 'cancelado', 74.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0c1b761696', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7369', 'Carla Colaborador', 'pendente', 13.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0c1b761696', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5602', 'Diego Colaborador', 'concluido', 466.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0c1b761696', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2091', 'Elena Colaborador', 'cancelado', 90.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0c1b761696', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8826', 'Fábio Colaborador', 'concluido', 238.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0c1b761696', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8347', 'Gisele Colaborador', 'cancelado', 203.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0c1b761696', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2264', 'Hugo Colaborador', 'ativo', 92.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0c1b761696', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6758', 'Ana Valor', 'concluido', 177.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3351', 'Bruno Valor', 'cancelado', 153.51, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1312', 'Carla Valor', 'ativo', 283.12, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6818', 'Diego Valor', 'concluido', 148.18, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2564', 'Elena Valor', 'ativo', 335.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8935', 'Fábio Valor', 'cancelado', 119.35, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9685', 'Gisele Valor', 'pendente', 186.85, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3701', 'Hugo Valor', 'pendente', 337.01, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0c1b761696');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8193', 'Ana Centro', 'pendente', 81.93, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6857', 'Bruno Centro', 'pendente', 388.57, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8853', 'Carla Centro', 'pendente', 78.53, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7125', 'Diego Centro', 'pendente', 181.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7868', 'Elena Centro', 'ativo', 138.68, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4566', 'Fábio Centro', 'concluido', 445.66, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7392', 'Gisele Centro', 'ativo', 243.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0c1b761696');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5103', 'Hugo Centro', 'cancelado', 141.03, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0c1b761696');
