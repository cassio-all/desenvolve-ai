-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-abd05d5085
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5639', 'Ana Nota', 'cancelado', 266.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3722', 'Bruno Nota', 'concluido', 457.22, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3514', 'Carla Nota', 'concluido', 365.14, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5737', 'Diego Nota', 'pendente', 477.37, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5157', 'Elena Nota', 'pendente', 201.57, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2839', 'Fábio Nota', 'cancelado', 158.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7629', 'Gisele Nota', 'pendente', 86.29, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8863', 'Hugo Nota', 'cancelado', 218.63, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-abd05d5085');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7997', 'Ana Colaborador', 'pendente', 89.97, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-abd05d5085', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2624', 'Bruno Colaborador', 'ativo', 166.24, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-abd05d5085', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9304', 'Carla Colaborador', 'ativo', 463.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-abd05d5085', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1236', 'Diego Colaborador', 'ativo', 272.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-abd05d5085', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9855', 'Elena Colaborador', 'cancelado', 248.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-abd05d5085', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4300', 'Fábio Colaborador', 'ativo', 233.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-abd05d5085', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4115', 'Gisele Colaborador', 'cancelado', 301.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-abd05d5085', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9746', 'Hugo Colaborador', 'concluido', 107.46, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-abd05d5085', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8755', 'Ana Valor', 'cancelado', 437.55, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5735', 'Bruno Valor', 'cancelado', 307.35, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1166', 'Carla Valor', 'concluido', 231.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3436', 'Diego Valor', 'ativo', 334.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1854', 'Elena Valor', 'concluido', 168.54, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3044', 'Fábio Valor', 'ativo', 130.44, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8436', 'Gisele Valor', 'ativo', 454.36, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2794', 'Hugo Valor', 'concluido', 177.94, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-abd05d5085');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8673', 'Ana Centro', 'pendente', 366.73, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5381', 'Bruno Centro', 'pendente', 243.81, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3425', 'Carla Centro', 'pendente', 64.25, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9892', 'Diego Centro', 'ativo', 418.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1109', 'Elena Centro', 'pendente', 261.09, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5847', 'Fábio Centro', 'cancelado', 438.47, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5798', 'Gisele Centro', 'concluido', 437.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-abd05d5085');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2993', 'Hugo Centro', 'pendente', 459.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-abd05d5085');
