-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7bc57b7149
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1028', 'Ana Nota', 'ativo', 290.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8655', 'Bruno Nota', 'cancelado', 146.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3733', 'Carla Nota', 'pendente', 247.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2487', 'Diego Nota', 'cancelado', 424.87, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3743', 'Elena Nota', 'cancelado', 167.43, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2063', 'Fábio Nota', 'cancelado', 180.63, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2430', 'Gisele Nota', 'concluido', 464.3, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2663', 'Hugo Nota', 'cancelado', 496.63, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7bc57b7149');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9654', 'Ana Colaborador', 'concluido', 26.54, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3041', 'Bruno Colaborador', 'pendente', 160.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2817', 'Carla Colaborador', 'pendente', 178.17, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8016', 'Diego Colaborador', 'ativo', 370.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4897', 'Elena Colaborador', 'pendente', 148.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8971', 'Fábio Colaborador', 'cancelado', 169.71, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3246', 'Gisele Colaborador', 'concluido', 492.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7689', 'Hugo Colaborador', 'pendente', 286.89, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7bc57b7149', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6113', 'Ana Valor', 'pendente', 451.13, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3883', 'Bruno Valor', 'cancelado', 78.83, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5530', 'Carla Valor', 'concluido', 425.3, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4827', 'Diego Valor', 'cancelado', 418.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4222', 'Elena Valor', 'concluido', 402.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7263', 'Fábio Valor', 'cancelado', 452.63, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5804', 'Gisele Valor', 'ativo', 468.04, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8121', 'Hugo Valor', 'pendente', 201.21, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7bc57b7149');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9090', 'Ana Centro', 'concluido', 290.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6651', 'Bruno Centro', 'cancelado', 476.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4808', 'Carla Centro', 'ativo', 488.08, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2716', 'Diego Centro', 'ativo', 387.16, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7857', 'Elena Centro', 'pendente', 308.57, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6696', 'Fábio Centro', 'ativo', 226.96, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2147', 'Gisele Centro', 'cancelado', 81.47, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7bc57b7149');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8082', 'Hugo Centro', 'concluido', 50.82, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7bc57b7149');
