-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-297d7c1d54
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2770', 'Ana Nota', 'concluido', 337.7, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8727', 'Bruno Nota', 'cancelado', 107.27, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7939', 'Carla Nota', 'cancelado', 69.39, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1690', 'Diego Nota', 'concluido', 286.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9849', 'Elena Nota', 'pendente', 148.49, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4716', 'Fábio Nota', 'ativo', 57.16, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5744', 'Gisele Nota', 'ativo', 47.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3500', 'Hugo Nota', 'ativo', 355.0, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-297d7c1d54');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4213', 'Ana Colaborador', 'pendente', 22.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9440', 'Bruno Colaborador', 'ativo', 324.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3627', 'Carla Colaborador', 'cancelado', 166.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5743', 'Diego Colaborador', 'cancelado', 77.43, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8046', 'Elena Colaborador', 'concluido', 80.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9698', 'Fábio Colaborador', 'concluido', 456.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6886', 'Gisele Colaborador', 'concluido', 438.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5638', 'Hugo Colaborador', 'concluido', 146.38, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-297d7c1d54', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4036', 'Ana Valor', 'ativo', 40.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4876', 'Bruno Valor', 'ativo', 358.76, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2035', 'Carla Valor', 'cancelado', 260.35, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6583', 'Diego Valor', 'cancelado', 475.83, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1136', 'Elena Valor', 'ativo', 411.36, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5561', 'Fábio Valor', 'pendente', 245.61, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1936', 'Gisele Valor', 'ativo', 119.36, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9421', 'Hugo Valor', 'pendente', 184.21, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-297d7c1d54');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1217', 'Ana Centro', 'pendente', 162.17, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6772', 'Bruno Centro', 'ativo', 167.72, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9663', 'Carla Centro', 'cancelado', 126.63, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4194', 'Diego Centro', 'concluido', 341.94, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7911', 'Elena Centro', 'cancelado', 429.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7701', 'Fábio Centro', 'pendente', 107.01, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5346', 'Gisele Centro', 'concluido', 103.46, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-297d7c1d54');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7775', 'Hugo Centro', 'cancelado', 177.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-297d7c1d54');
