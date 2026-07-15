-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2eeb145ffa
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7439', 'Ana Nota', 'cancelado', 204.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1941', 'Bruno Nota', 'pendente', 219.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2171', 'Carla Nota', 'cancelado', 331.71, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2124', 'Diego Nota', 'ativo', 371.24, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1063', 'Elena Nota', 'cancelado', 20.63, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8921', 'Fábio Nota', 'pendente', 329.21, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8332', 'Gisele Nota', 'ativo', 403.32, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5122', 'Hugo Nota', 'concluido', 131.22, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2eeb145ffa');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1491', 'Ana Colaborador', 'cancelado', 384.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7704', 'Bruno Colaborador', 'ativo', 447.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4209', 'Carla Colaborador', 'pendente', 192.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9900', 'Diego Colaborador', 'ativo', 59.0, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9611', 'Elena Colaborador', 'cancelado', 26.11, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5732', 'Fábio Colaborador', 'ativo', 307.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2574', 'Gisele Colaborador', 'concluido', 145.74, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3922', 'Hugo Colaborador', 'concluido', 49.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2eeb145ffa', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1061', 'Ana Valor', 'pendente', 40.61, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5415', 'Bruno Valor', 'cancelado', 404.15, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1661', 'Carla Valor', 'pendente', 86.61, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4584', 'Diego Valor', 'ativo', 95.84, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3420', 'Elena Valor', 'ativo', 464.2, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8583', 'Fábio Valor', 'cancelado', 305.83, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2803', 'Gisele Valor', 'cancelado', 498.03, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4009', 'Hugo Valor', 'pendente', 220.09, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2eeb145ffa');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9476', 'Ana Centro', 'ativo', 464.76, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6228', 'Bruno Centro', 'ativo', 72.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8200', 'Carla Centro', 'ativo', 382.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2365', 'Diego Centro', 'pendente', 493.65, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3912', 'Elena Centro', 'ativo', 469.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1560', 'Fábio Centro', 'ativo', 485.6, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1130', 'Gisele Centro', 'concluido', 321.3, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2775', 'Hugo Centro', 'cancelado', 297.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2eeb145ffa');
