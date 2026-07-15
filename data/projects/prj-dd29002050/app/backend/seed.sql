-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dd29002050
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9400', 'Ana Nota', 'ativo', 434.0, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2184', 'Bruno Nota', 'ativo', 421.84, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3648', 'Carla Nota', 'ativo', 156.48, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5306', 'Diego Nota', 'concluido', 93.06, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7443', 'Elena Nota', 'cancelado', 394.43, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6633', 'Fábio Nota', 'pendente', 206.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2310', 'Gisele Nota', 'concluido', 53.1, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2296', 'Hugo Nota', 'ativo', 352.96, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dd29002050');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3410', 'Ana Colaborador', 'concluido', 404.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dd29002050', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6141', 'Bruno Colaborador', 'pendente', 151.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dd29002050', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2666', 'Carla Colaborador', 'concluido', 346.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dd29002050', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2822', 'Diego Colaborador', 'concluido', 58.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dd29002050', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6962', 'Elena Colaborador', 'concluido', 369.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dd29002050', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6841', 'Fábio Colaborador', 'pendente', 268.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dd29002050', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4296', 'Gisele Colaborador', 'ativo', 42.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dd29002050', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9818', 'Hugo Colaborador', 'concluido', 438.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dd29002050', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6763', 'Ana Valor', 'cancelado', 487.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7708', 'Bruno Valor', 'ativo', 367.08, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4354', 'Carla Valor', 'concluido', 383.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3128', 'Diego Valor', 'ativo', 111.28, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8369', 'Elena Valor', 'pendente', 73.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2311', 'Fábio Valor', 'cancelado', 23.11, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2347', 'Gisele Valor', 'cancelado', 323.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6011', 'Hugo Valor', 'cancelado', 110.11, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dd29002050');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3565', 'Ana Centro', 'pendente', 115.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1199', 'Bruno Centro', 'cancelado', 241.99, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8292', 'Carla Centro', 'ativo', 352.92, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1925', 'Diego Centro', 'pendente', 379.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9653', 'Elena Centro', 'pendente', 426.53, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9618', 'Fábio Centro', 'concluido', 486.18, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4733', 'Gisele Centro', 'pendente', 127.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dd29002050');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5098', 'Hugo Centro', 'concluido', 290.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dd29002050');
