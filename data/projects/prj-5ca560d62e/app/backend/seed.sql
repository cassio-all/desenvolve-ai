-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5ca560d62e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6949', 'Ana Nota', 'pendente', 229.49, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2590', 'Bruno Nota', 'concluido', 195.9, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2445', 'Carla Nota', 'pendente', 34.45, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2003', 'Diego Nota', 'cancelado', 280.03, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7408', 'Elena Nota', 'ativo', 234.08, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5361', 'Fábio Nota', 'pendente', 223.61, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7565', 'Gisele Nota', 'pendente', 145.65, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3552', 'Hugo Nota', 'ativo', 55.52, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5ca560d62e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2148', 'Ana Colaborador', 'ativo', 21.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1259', 'Bruno Colaborador', 'cancelado', 102.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2942', 'Carla Colaborador', 'concluido', 249.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8232', 'Diego Colaborador', 'ativo', 332.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6408', 'Elena Colaborador', 'ativo', 234.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1018', 'Fábio Colaborador', 'concluido', 180.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4293', 'Gisele Colaborador', 'pendente', 242.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4714', 'Hugo Colaborador', 'concluido', 497.14, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5ca560d62e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3263', 'Ana Valor', 'cancelado', 492.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8256', 'Bruno Valor', 'ativo', 112.56, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7111', 'Carla Valor', 'cancelado', 281.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2021', 'Diego Valor', 'pendente', 460.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8453', 'Elena Valor', 'pendente', 54.53, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8503', 'Fábio Valor', 'cancelado', 205.03, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1379', 'Gisele Valor', 'cancelado', 313.79, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5258', 'Hugo Valor', 'concluido', 372.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5ca560d62e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5542', 'Ana Centro', 'concluido', 435.42, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6973', 'Bruno Centro', 'pendente', 159.73, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4293', 'Carla Centro', 'pendente', 502.93, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9965', 'Diego Centro', 'pendente', 189.65, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7731', 'Elena Centro', 'cancelado', 247.31, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3704', 'Fábio Centro', 'ativo', 297.04, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3932', 'Gisele Centro', 'ativo', 99.32, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5ca560d62e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2012', 'Hugo Centro', 'ativo', 440.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5ca560d62e');
