-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-86f48a1d93
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2245', 'Ana Nota', 'pendente', 392.45, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2758', 'Bruno Nota', 'concluido', 117.58, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9852', 'Carla Nota', 'ativo', 278.52, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6542', 'Diego Nota', 'concluido', 125.42, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5187', 'Elena Nota', 'cancelado', 61.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3860', 'Fábio Nota', 'ativo', 398.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1970', 'Gisele Nota', 'concluido', 79.7, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8772', 'Hugo Nota', 'ativo', 87.72, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-86f48a1d93');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2757', 'Ana Colaborador', 'pendente', 17.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3354', 'Bruno Colaborador', 'concluido', 353.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4209', 'Carla Colaborador', 'pendente', 152.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9580', 'Diego Colaborador', 'ativo', 435.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9791', 'Elena Colaborador', 'cancelado', 497.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7013', 'Fábio Colaborador', 'pendente', 100.13, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6747', 'Gisele Colaborador', 'cancelado', 297.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6318', 'Hugo Colaborador', 'concluido', 263.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-86f48a1d93', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7510', 'Ana Valor', 'concluido', 105.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4282', 'Bruno Valor', 'concluido', 212.82, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1206', 'Carla Valor', 'concluido', 212.06, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3217', 'Diego Valor', 'pendente', 282.17, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4611', 'Elena Valor', 'cancelado', 256.11, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4729', 'Fábio Valor', 'pendente', 487.29, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7115', 'Gisele Valor', 'cancelado', 51.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4560', 'Hugo Valor', 'ativo', 185.6, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-86f48a1d93');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9308', 'Ana Centro', 'ativo', 373.08, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4508', 'Bruno Centro', 'ativo', 405.08, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8638', 'Carla Centro', 'concluido', 66.38, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6983', 'Diego Centro', 'cancelado', 19.83, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2502', 'Elena Centro', 'concluido', 55.02, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6726', 'Fábio Centro', 'concluido', 287.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4669', 'Gisele Centro', 'pendente', 296.69, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-86f48a1d93');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4707', 'Hugo Centro', 'cancelado', 317.07, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-86f48a1d93');
