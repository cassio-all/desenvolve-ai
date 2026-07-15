-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2265f989b4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6635', 'Ana Nota', 'cancelado', 96.35, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6138', 'Bruno Nota', 'concluido', 271.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8088', 'Carla Nota', 'ativo', 240.88, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8226', 'Diego Nota', 'concluido', 102.26, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6040', 'Elena Nota', 'ativo', 60.4, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7139', 'Fábio Nota', 'cancelado', 201.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5134', 'Gisele Nota', 'concluido', 441.34, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7987', 'Hugo Nota', 'cancelado', 329.87, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2265f989b4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2366', 'Ana Colaborador', 'concluido', 153.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2265f989b4', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2924', 'Bruno Colaborador', 'ativo', 159.24, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2265f989b4', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6748', 'Carla Colaborador', 'ativo', 437.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2265f989b4', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2962', 'Diego Colaborador', 'concluido', 149.62, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2265f989b4', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8938', 'Elena Colaborador', 'concluido', 139.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2265f989b4', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2634', 'Fábio Colaborador', 'concluido', 316.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2265f989b4', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6290', 'Gisele Colaborador', 'concluido', 82.9, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2265f989b4', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3394', 'Hugo Colaborador', 'concluido', 193.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2265f989b4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2170', 'Ana Valor', 'concluido', 231.7, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5125', 'Bruno Valor', 'pendente', 121.25, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2999', 'Carla Valor', 'cancelado', 49.99, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7510', 'Diego Valor', 'concluido', 205.1, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9583', 'Elena Valor', 'cancelado', 485.83, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9782', 'Fábio Valor', 'concluido', 97.82, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1966', 'Gisele Valor', 'concluido', 379.66, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8857', 'Hugo Valor', 'pendente', 18.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2265f989b4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4298', 'Ana Centro', 'concluido', 462.98, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7028', 'Bruno Centro', 'ativo', 310.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8677', 'Carla Centro', 'pendente', 86.77, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8574', 'Diego Centro', 'concluido', 55.74, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7844', 'Elena Centro', 'ativo', 508.44, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2192', 'Fábio Centro', 'ativo', 21.92, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8072', 'Gisele Centro', 'ativo', 350.72, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2265f989b4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7994', 'Hugo Centro', 'concluido', 439.94, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2265f989b4');
