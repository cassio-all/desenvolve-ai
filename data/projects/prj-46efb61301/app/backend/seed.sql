-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-46efb61301
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2544', 'Ana Nota', 'ativo', 35.44, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6376', 'Bruno Nota', 'ativo', 273.76, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4611', 'Carla Nota', 'cancelado', 326.11, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4175', 'Diego Nota', 'cancelado', 151.75, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3292', 'Elena Nota', 'ativo', 432.92, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9896', 'Fábio Nota', 'ativo', 88.96, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5530', 'Gisele Nota', 'concluido', 455.3, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6429', 'Hugo Nota', 'pendente', 504.29, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-46efb61301');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7116', 'Ana Colaborador', 'ativo', 241.16, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-46efb61301', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5417', 'Bruno Colaborador', 'pendente', 474.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-46efb61301', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4146', 'Carla Colaborador', 'concluido', 221.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-46efb61301', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7183', 'Diego Colaborador', 'cancelado', 381.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-46efb61301', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8532', 'Elena Colaborador', 'ativo', 115.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-46efb61301', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4023', 'Fábio Colaborador', 'cancelado', 200.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-46efb61301', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5082', 'Gisele Colaborador', 'concluido', 150.82, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-46efb61301', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1714', 'Hugo Colaborador', 'concluido', 347.14, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-46efb61301', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1984', 'Ana Valor', 'ativo', 99.84, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9085', 'Bruno Valor', 'pendente', 70.85, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2201', 'Carla Valor', 'pendente', 292.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6077', 'Diego Valor', 'pendente', 500.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9354', 'Elena Valor', 'concluido', 483.54, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2659', 'Fábio Valor', 'cancelado', 136.59, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2874', 'Gisele Valor', 'concluido', 238.74, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1757', 'Hugo Valor', 'pendente', 227.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-46efb61301');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8948', 'Ana Centro', 'ativo', 99.48, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5290', 'Bruno Centro', 'concluido', 172.9, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5169', 'Carla Centro', 'pendente', 321.69, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5802', 'Diego Centro', 'concluido', 68.02, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1590', 'Elena Centro', 'concluido', 95.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2219', 'Fábio Centro', 'cancelado', 12.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9153', 'Gisele Centro', 'pendente', 141.53, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-46efb61301');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4460', 'Hugo Centro', 'ativo', 104.6, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-46efb61301');
