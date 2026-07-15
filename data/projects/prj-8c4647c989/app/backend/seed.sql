-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8c4647c989
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1619', 'Ana Nota', 'cancelado', 426.19, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9756', 'Bruno Nota', 'ativo', 177.56, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6855', 'Carla Nota', 'cancelado', 468.55, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5835', 'Diego Nota', 'cancelado', 188.35, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8434', 'Elena Nota', 'concluido', 204.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1334', 'Fábio Nota', 'concluido', 13.34, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9239', 'Gisele Nota', 'cancelado', 362.39, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6309', 'Hugo Nota', 'pendente', 193.09, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8c4647c989');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3883', 'Ana Colaborador', 'cancelado', 308.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8c4647c989', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1368', 'Bruno Colaborador', 'ativo', 303.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8c4647c989', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3874', 'Carla Colaborador', 'concluido', 388.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8c4647c989', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9810', 'Diego Colaborador', 'concluido', 78.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8c4647c989', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4500', 'Elena Colaborador', 'ativo', 405.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8c4647c989', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9536', 'Fábio Colaborador', 'ativo', 185.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8c4647c989', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6010', 'Gisele Colaborador', 'concluido', 310.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8c4647c989', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1638', 'Hugo Colaborador', 'concluido', 286.38, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8c4647c989', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5516', 'Ana Valor', 'ativo', 315.16, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4025', 'Bruno Valor', 'pendente', 10.25, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8415', 'Carla Valor', 'cancelado', 284.15, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7510', 'Diego Valor', 'concluido', 305.1, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8052', 'Elena Valor', 'ativo', 410.52, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5353', 'Fábio Valor', 'pendente', 303.53, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7926', 'Gisele Valor', 'concluido', 219.26, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9419', 'Hugo Valor', 'cancelado', 174.19, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8c4647c989');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7370', 'Ana Centro', 'concluido', 473.7, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5938', 'Bruno Centro', 'concluido', 449.38, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3419', 'Carla Centro', 'cancelado', 314.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7477', 'Diego Centro', 'pendente', 474.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5012', 'Elena Centro', 'ativo', 160.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7224', 'Fábio Centro', 'ativo', 342.24, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8344', 'Gisele Centro', 'ativo', 173.44, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8c4647c989');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8893', 'Hugo Centro', 'pendente', 468.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8c4647c989');
