-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-72f7459304
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5234', 'Ana Nota', 'concluido', 332.34, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3983', 'Bruno Nota', 'cancelado', 309.83, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6620', 'Carla Nota', 'ativo', 356.2, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3465', 'Diego Nota', 'pendente', 284.65, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4900', 'Elena Nota', 'ativo', 359.0, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3378', 'Fábio Nota', 'concluido', 493.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2183', 'Gisele Nota', 'cancelado', 101.83, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5047', 'Hugo Nota', 'cancelado', 100.47, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-72f7459304');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4653', 'Ana Colaborador', 'pendente', 476.53, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-72f7459304', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7992', 'Bruno Colaborador', 'ativo', 99.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-72f7459304', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8228', 'Carla Colaborador', 'ativo', 462.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-72f7459304', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4953', 'Diego Colaborador', 'pendente', 429.53, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-72f7459304', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4065', 'Elena Colaborador', 'pendente', 470.65, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-72f7459304', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4144', 'Fábio Colaborador', 'ativo', 491.44, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-72f7459304', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4504', 'Gisele Colaborador', 'ativo', 175.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-72f7459304', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5302', 'Hugo Colaborador', 'concluido', 493.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-72f7459304', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6120', 'Ana Valor', 'ativo', 21.2, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6692', 'Bruno Valor', 'ativo', 186.92, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5298', 'Carla Valor', 'concluido', 442.98, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3646', 'Diego Valor', 'concluido', 436.46, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6083', 'Elena Valor', 'cancelado', 480.83, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9605', 'Fábio Valor', 'pendente', 376.05, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6037', 'Gisele Valor', 'pendente', 410.37, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8780', 'Hugo Valor', 'ativo', 257.8, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-72f7459304');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4916', 'Ana Centro', 'ativo', 479.16, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7078', 'Bruno Centro', 'concluido', 10.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4564', 'Carla Centro', 'ativo', 425.64, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9972', 'Diego Centro', 'ativo', 339.72, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6755', 'Elena Centro', 'cancelado', 107.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9045', 'Fábio Centro', 'pendente', 60.45, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6324', 'Gisele Centro', 'ativo', 253.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-72f7459304');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5647', 'Hugo Centro', 'cancelado', 176.47, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-72f7459304');
