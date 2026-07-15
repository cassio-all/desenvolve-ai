-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0e6149c373
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9988', 'Ana Nota', 'ativo', 399.88, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8301', 'Bruno Nota', 'pendente', 353.01, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6616', 'Carla Nota', 'ativo', 56.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9302', 'Diego Nota', 'concluido', 173.02, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3550', 'Elena Nota', 'concluido', 465.5, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1736', 'Fábio Nota', 'ativo', 427.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4300', 'Gisele Nota', 'ativo', 253.0, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4795', 'Hugo Nota', 'cancelado', 207.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0e6149c373');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4882', 'Ana Colaborador', 'concluido', 408.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0e6149c373', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5329', 'Bruno Colaborador', 'pendente', 403.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0e6149c373', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6861', 'Carla Colaborador', 'pendente', 508.61, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0e6149c373', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4310', 'Diego Colaborador', 'concluido', 133.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0e6149c373', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9358', 'Elena Colaborador', 'concluido', 203.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0e6149c373', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4694', 'Fábio Colaborador', 'concluido', 256.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0e6149c373', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4326', 'Gisele Colaborador', 'concluido', 343.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0e6149c373', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8573', 'Hugo Colaborador', 'pendente', 445.73, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0e6149c373', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7926', 'Ana Valor', 'concluido', 279.26, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4755', 'Bruno Valor', 'cancelado', 457.55, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6786', 'Carla Valor', 'concluido', 447.86, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7567', 'Diego Valor', 'cancelado', 185.67, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9122', 'Elena Valor', 'concluido', 101.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3898', 'Fábio Valor', 'concluido', 288.98, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3750', 'Gisele Valor', 'concluido', 397.5, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2859', 'Hugo Valor', 'cancelado', 18.59, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0e6149c373');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1801', 'Ana Centro', 'pendente', 208.01, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5653', 'Bruno Centro', 'pendente', 206.53, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8101', 'Carla Centro', 'pendente', 471.01, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3971', 'Diego Centro', 'cancelado', 219.71, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6576', 'Elena Centro', 'ativo', 265.76, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6544', 'Fábio Centro', 'ativo', 225.44, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5262', 'Gisele Centro', 'concluido', 112.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0e6149c373');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6301', 'Hugo Centro', 'pendente', 133.01, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0e6149c373');
