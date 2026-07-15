-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d0bc6426d6
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8351', 'Ana Nota', 'cancelado', 323.51, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6969', 'Bruno Nota', 'pendente', 109.69, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8413', 'Carla Nota', 'pendente', 84.13, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5053', 'Diego Nota', 'pendente', 30.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4542', 'Elena Nota', 'concluido', 475.42, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8868', 'Fábio Nota', 'ativo', 438.68, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8243', 'Gisele Nota', 'cancelado', 352.43, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2698', 'Hugo Nota', 'concluido', 86.98, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d0bc6426d6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6980', 'Ana Colaborador', 'ativo', 269.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2206', 'Bruno Colaborador', 'concluido', 172.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1776', 'Carla Colaborador', 'ativo', 467.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4375', 'Diego Colaborador', 'cancelado', 163.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1209', 'Elena Colaborador', 'pendente', 232.09, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9346', 'Fábio Colaborador', 'concluido', 503.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5504', 'Gisele Colaborador', 'ativo', 385.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2842', 'Hugo Colaborador', 'concluido', 288.42, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d0bc6426d6', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3531', 'Ana Valor', 'cancelado', 375.31, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9060', 'Bruno Valor', 'ativo', 270.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4277', 'Carla Valor', 'pendente', 192.77, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8687', 'Diego Valor', 'cancelado', 406.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8093', 'Elena Valor', 'pendente', 440.93, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8240', 'Fábio Valor', 'ativo', 352.4, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3176', 'Gisele Valor', 'ativo', 331.76, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9338', 'Hugo Valor', 'concluido', 503.38, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d0bc6426d6');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7996', 'Ana Centro', 'ativo', 509.96, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3012', 'Bruno Centro', 'ativo', 460.12, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5786', 'Carla Centro', 'concluido', 17.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9727', 'Diego Centro', 'cancelado', 147.27, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9545', 'Elena Centro', 'pendente', 475.45, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8827', 'Fábio Centro', 'cancelado', 358.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9471', 'Gisele Centro', 'cancelado', 314.71, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8833', 'Hugo Centro', 'pendente', 468.33, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d0bc6426d6');
