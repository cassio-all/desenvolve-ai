-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e4956c694a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9814', 'Ana Nota', 'concluido', 238.14, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5637', 'Bruno Nota', 'pendente', 296.37, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8894', 'Carla Nota', 'concluido', 68.94, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4090', 'Diego Nota', 'concluido', 330.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2352', 'Elena Nota', 'ativo', 293.52, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5038', 'Fábio Nota', 'concluido', 280.38, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5552', 'Gisele Nota', 'ativo', 435.52, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8843', 'Hugo Nota', 'cancelado', 428.43, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e4956c694a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4251', 'Ana Colaborador', 'cancelado', 452.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e4956c694a', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2308', 'Bruno Colaborador', 'ativo', 353.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e4956c694a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3614', 'Carla Colaborador', 'concluido', 306.14, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e4956c694a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8766', 'Diego Colaborador', 'concluido', 17.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e4956c694a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5599', 'Elena Colaborador', 'cancelado', 235.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e4956c694a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1081', 'Fábio Colaborador', 'pendente', 160.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e4956c694a', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7898', 'Gisele Colaborador', 'concluido', 448.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e4956c694a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3846', 'Hugo Colaborador', 'concluido', 428.46, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e4956c694a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6596', 'Ana Valor', 'ativo', 345.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4927', 'Bruno Valor', 'cancelado', 99.27, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9201', 'Carla Valor', 'pendente', 432.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4292', 'Diego Valor', 'ativo', 42.92, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4104', 'Elena Valor', 'ativo', 481.04, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6250', 'Fábio Valor', 'concluido', 92.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9939', 'Gisele Valor', 'cancelado', 199.39, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7823', 'Hugo Valor', 'cancelado', 258.23, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e4956c694a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4845', 'Ana Centro', 'pendente', 378.45, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7687', 'Bruno Centro', 'cancelado', 316.87, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4850', 'Carla Centro', 'concluido', 438.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8893', 'Diego Centro', 'pendente', 458.93, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8411', 'Elena Centro', 'cancelado', 404.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1828', 'Fábio Centro', 'ativo', 418.28, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4608', 'Gisele Centro', 'ativo', 356.08, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e4956c694a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9255', 'Hugo Centro', 'cancelado', 482.55, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e4956c694a');
