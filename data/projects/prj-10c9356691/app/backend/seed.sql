-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-10c9356691
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8461', 'Ana Nota', 'pendente', 374.61, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1816', 'Bruno Nota', 'ativo', 328.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4660', 'Carla Nota', 'ativo', 466.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7049', 'Diego Nota', 'pendente', 390.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1974', 'Elena Nota', 'concluido', 449.74, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6066', 'Fábio Nota', 'concluido', 140.66, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8663', 'Gisele Nota', 'cancelado', 156.63, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5822', 'Hugo Nota', 'concluido', 408.22, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-10c9356691');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7115', 'Ana Colaborador', 'cancelado', 361.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-10c9356691', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3701', 'Bruno Colaborador', 'pendente', 197.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-10c9356691', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3159', 'Carla Colaborador', 'cancelado', 431.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-10c9356691', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3878', 'Diego Colaborador', 'concluido', 48.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-10c9356691', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6518', 'Elena Colaborador', 'concluido', 95.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-10c9356691', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3033', 'Fábio Colaborador', 'pendente', 200.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-10c9356691', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1855', 'Gisele Colaborador', 'cancelado', 388.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-10c9356691', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3390', 'Hugo Colaborador', 'concluido', 173.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-10c9356691', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3274', 'Ana Valor', 'concluido', 332.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4424', 'Bruno Valor', 'ativo', 184.24, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2551', 'Carla Valor', 'cancelado', 45.51, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2094', 'Diego Valor', 'concluido', 400.94, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7108', 'Elena Valor', 'ativo', 351.08, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9355', 'Fábio Valor', 'cancelado', 43.55, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3780', 'Gisele Valor', 'ativo', 247.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4427', 'Hugo Valor', 'cancelado', 134.27, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-10c9356691');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1911', 'Ana Centro', 'cancelado', 279.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2959', 'Bruno Centro', 'cancelado', 249.59, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5976', 'Carla Centro', 'ativo', 199.76, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8883', 'Diego Centro', 'cancelado', 188.83, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5580', 'Elena Centro', 'ativo', 405.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1503', 'Fábio Centro', 'cancelado', 185.03, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3764', 'Gisele Centro', 'ativo', 237.64, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-10c9356691');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4625', 'Hugo Centro', 'pendente', 36.25, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-10c9356691');
