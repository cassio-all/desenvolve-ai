-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-526650cfdc
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5367', 'Ana Nota', 'cancelado', 93.67, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7153', 'Bruno Nota', 'pendente', 301.53, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3608', 'Carla Nota', 'ativo', 156.08, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2938', 'Diego Nota', 'concluido', 309.38, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3072', 'Elena Nota', 'ativo', 90.72, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1700', 'Fábio Nota', 'ativo', 57.0, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4915', 'Gisele Nota', 'cancelado', 199.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1282', 'Hugo Nota', 'concluido', 262.82, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-526650cfdc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7197', 'Ana Colaborador', 'pendente', 431.97, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-526650cfdc', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4134', 'Bruno Colaborador', 'concluido', 101.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-526650cfdc', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8762', 'Carla Colaborador', 'concluido', 47.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-526650cfdc', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8406', 'Diego Colaborador', 'concluido', 334.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-526650cfdc', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3441', 'Elena Colaborador', 'pendente', 14.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-526650cfdc', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5044', 'Fábio Colaborador', 'ativo', 110.44, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-526650cfdc', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6632', 'Gisele Colaborador', 'ativo', 246.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-526650cfdc', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7649', 'Hugo Colaborador', 'pendente', 36.49, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-526650cfdc', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6962', 'Ana Valor', 'concluido', 19.62, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9364', 'Bruno Valor', 'ativo', 143.64, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3524', 'Carla Valor', 'ativo', 335.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6319', 'Diego Valor', 'cancelado', 303.19, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7925', 'Elena Valor', 'pendente', 149.25, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5378', 'Fábio Valor', 'concluido', 473.78, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3494', 'Gisele Valor', 'concluido', 64.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6801', 'Hugo Valor', 'pendente', 138.01, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-526650cfdc');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8958', 'Ana Centro', 'concluido', 509.58, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7219', 'Bruno Centro', 'cancelado', 492.19, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4252', 'Carla Centro', 'ativo', 232.52, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5360', 'Diego Centro', 'ativo', 293.6, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4504', 'Elena Centro', 'ativo', 165.04, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9630', 'Fábio Centro', 'concluido', 306.3, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1929', 'Gisele Centro', 'pendente', 509.29, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-526650cfdc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5628', 'Hugo Centro', 'ativo', 216.28, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-526650cfdc');
