-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0b373a49a4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3648', 'Ana Nota', 'ativo', 156.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1919', 'Bruno Nota', 'cancelado', 419.19, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9276', 'Carla Nota', 'ativo', 152.76, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8645', 'Diego Nota', 'pendente', 406.45, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2245', 'Elena Nota', 'pendente', 82.45, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2428', 'Fábio Nota', 'ativo', 94.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5004', 'Gisele Nota', 'ativo', 100.04, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2915', 'Hugo Nota', 'cancelado', 89.15, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0b373a49a4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8406', 'Ana Colaborador', 'concluido', 314.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8723', 'Bruno Colaborador', 'cancelado', 277.23, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2794', 'Carla Colaborador', 'concluido', 237.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5302', 'Diego Colaborador', 'concluido', 183.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4361', 'Elena Colaborador', 'pendente', 43.61, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9435', 'Fábio Colaborador', 'cancelado', 264.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3821', 'Gisele Colaborador', 'pendente', 458.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4354', 'Hugo Colaborador', 'concluido', 223.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0b373a49a4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4576', 'Ana Valor', 'ativo', 65.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3929', 'Bruno Valor', 'pendente', 239.29, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4300', 'Carla Valor', 'ativo', 393.0, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9512', 'Diego Valor', 'ativo', 195.12, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8681', 'Elena Valor', 'pendente', 306.81, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2889', 'Fábio Valor', 'pendente', 448.89, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5371', 'Gisele Valor', 'cancelado', 233.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1965', 'Hugo Valor', 'pendente', 259.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0b373a49a4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5842', 'Ana Centro', 'concluido', 388.42, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2211', 'Bruno Centro', 'cancelado', 382.11, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2085', 'Carla Centro', 'pendente', 400.85, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2236', 'Diego Centro', 'ativo', 482.36, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4291', 'Elena Centro', 'cancelado', 82.91, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9298', 'Fábio Centro', 'concluido', 202.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6202', 'Gisele Centro', 'concluido', 402.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0b373a49a4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6112', 'Hugo Centro', 'ativo', 41.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0b373a49a4');
