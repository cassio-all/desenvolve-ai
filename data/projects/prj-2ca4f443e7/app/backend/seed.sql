-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2ca4f443e7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5279', 'Ana Nota', 'cancelado', 362.79, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5034', 'Bruno Nota', 'concluido', 330.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6343', 'Carla Nota', 'cancelado', 83.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3716', 'Diego Nota', 'ativo', 67.16, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5789', 'Elena Nota', 'pendente', 297.89, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7769', 'Fábio Nota', 'pendente', 267.69, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3775', 'Gisele Nota', 'cancelado', 307.75, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4210', 'Hugo Nota', 'concluido', 352.1, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2ca4f443e7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2500', 'Ana Colaborador', 'ativo', 405.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5114', 'Bruno Colaborador', 'concluido', 451.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1927', 'Carla Colaborador', 'cancelado', 189.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1747', 'Diego Colaborador', 'cancelado', 497.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7994', 'Elena Colaborador', 'concluido', 69.94, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7857', 'Fábio Colaborador', 'pendente', 48.57, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3701', 'Gisele Colaborador', 'pendente', 277.01, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8290', 'Hugo Colaborador', 'concluido', 252.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2ca4f443e7', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5461', 'Ana Valor', 'pendente', 134.61, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8768', 'Bruno Valor', 'ativo', 367.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8187', 'Carla Valor', 'cancelado', 241.87, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6378', 'Diego Valor', 'concluido', 123.78, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5534', 'Elena Valor', 'concluido', 55.34, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7165', 'Fábio Valor', 'pendente', 311.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4683', 'Gisele Valor', 'cancelado', 16.83, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8286', 'Hugo Valor', 'concluido', 432.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2ca4f443e7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1747', 'Ana Centro', 'cancelado', 117.47, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3857', 'Bruno Centro', 'pendente', 78.57, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7222', 'Carla Centro', 'concluido', 342.22, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2796', 'Diego Centro', 'ativo', 477.96, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3081', 'Elena Centro', 'pendente', 60.81, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8424', 'Fábio Centro', 'ativo', 324.24, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6360', 'Gisele Centro', 'ativo', 483.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9423', 'Hugo Centro', 'cancelado', 234.23, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2ca4f443e7');
