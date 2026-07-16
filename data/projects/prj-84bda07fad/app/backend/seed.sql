-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-84bda07fad
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6664', 'Ana Nota', 'ativo', 176.64, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8877', 'Bruno Nota', 'pendente', 58.77, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7902', 'Carla Nota', 'concluido', 369.02, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6669', 'Diego Nota', 'pendente', 436.69, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7034', 'Elena Nota', 'concluido', 190.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7812', 'Fábio Nota', 'ativo', 488.12, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2606', 'Gisele Nota', 'concluido', 226.06, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5826', 'Hugo Nota', 'concluido', 68.26, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-84bda07fad');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2989', 'Ana Colaborador', 'pendente', 69.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-84bda07fad', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9249', 'Bruno Colaborador', 'pendente', 52.49, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-84bda07fad', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3727', 'Carla Colaborador', 'cancelado', 417.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-84bda07fad', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9966', 'Diego Colaborador', 'concluido', 179.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-84bda07fad', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5997', 'Elena Colaborador', 'pendente', 429.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-84bda07fad', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6747', 'Fábio Colaborador', 'cancelado', 257.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-84bda07fad', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2076', 'Gisele Colaborador', 'ativo', 90.76, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-84bda07fad', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9548', 'Hugo Colaborador', 'ativo', 45.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-84bda07fad', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8412', 'Ana Valor', 'ativo', 474.12, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1064', 'Bruno Valor', 'ativo', 250.64, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6466', 'Carla Valor', 'concluido', 504.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9504', 'Diego Valor', 'ativo', 365.04, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8996', 'Elena Valor', 'ativo', 59.96, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6214', 'Fábio Valor', 'concluido', 382.14, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8677', 'Gisele Valor', 'pendente', 426.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6427', 'Hugo Valor', 'cancelado', 194.27, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-84bda07fad');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1574', 'Ana Centro', 'concluido', 195.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6323', 'Bruno Centro', 'cancelado', 93.23, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6857', 'Carla Centro', 'pendente', 208.57, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4464', 'Diego Centro', 'ativo', 384.64, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1915', 'Elena Centro', 'cancelado', 359.15, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4792', 'Fábio Centro', 'ativo', 437.92, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4768', 'Gisele Centro', 'ativo', 327.68, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-84bda07fad');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1029', 'Hugo Centro', 'pendente', 360.29, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-84bda07fad');
