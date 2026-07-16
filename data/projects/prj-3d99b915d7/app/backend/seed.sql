-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3d99b915d7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4631', 'Ana Nota', 'cancelado', 76.31, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7063', 'Bruno Nota', 'cancelado', 310.63, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5128', 'Carla Nota', 'ativo', 281.28, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9522', 'Diego Nota', 'concluido', 315.22, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3406', 'Elena Nota', 'concluido', 244.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7499', 'Fábio Nota', 'cancelado', 444.99, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3755', 'Gisele Nota', 'cancelado', 247.55, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7219', 'Hugo Nota', 'cancelado', 112.19, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3d99b915d7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1050', 'Ana Colaborador', 'concluido', 320.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3956', 'Bruno Colaborador', 'ativo', 349.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3276', 'Carla Colaborador', 'ativo', 332.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4943', 'Diego Colaborador', 'cancelado', 239.43, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4553', 'Elena Colaborador', 'pendente', 15.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2785', 'Fábio Colaborador', 'pendente', 207.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2099', 'Gisele Colaborador', 'cancelado', 330.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1081', 'Hugo Colaborador', 'pendente', 320.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3d99b915d7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8246', 'Ana Valor', 'concluido', 332.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8543', 'Bruno Valor', 'cancelado', 55.43, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9469', 'Carla Valor', 'pendente', 284.69, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4093', 'Diego Valor', 'pendente', 50.93, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4132', 'Elena Valor', 'ativo', 421.32, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8934', 'Fábio Valor', 'concluido', 389.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1243', 'Gisele Valor', 'cancelado', 372.43, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2619', 'Hugo Valor', 'cancelado', 456.19, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3d99b915d7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3026', 'Ana Centro', 'concluido', 320.26, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5528', 'Bruno Centro', 'ativo', 225.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4264', 'Carla Centro', 'ativo', 52.64, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5993', 'Diego Centro', 'pendente', 429.93, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9229', 'Elena Centro', 'pendente', 492.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3798', 'Fábio Centro', 'concluido', 227.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5054', 'Gisele Centro', 'concluido', 130.54, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3d99b915d7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2392', 'Hugo Centro', 'ativo', 23.92, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3d99b915d7');
