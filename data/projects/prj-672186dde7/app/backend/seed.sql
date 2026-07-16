-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-672186dde7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3012', 'Ana Nota', 'ativo', 190.12, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1675', 'Bruno Nota', 'cancelado', 26.75, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1754', 'Carla Nota', 'concluido', 37.54, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7863', 'Diego Nota', 'cancelado', 48.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8622', 'Elena Nota', 'concluido', 346.22, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3055', 'Fábio Nota', 'cancelado', 20.55, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4746', 'Gisele Nota', 'concluido', 427.46, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5466', 'Hugo Nota', 'concluido', 194.66, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-672186dde7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1156', 'Ana Colaborador', 'ativo', 131.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-672186dde7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9398', 'Bruno Colaborador', 'concluido', 193.98, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-672186dde7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6247', 'Carla Colaborador', 'cancelado', 282.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-672186dde7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9448', 'Diego Colaborador', 'ativo', 504.48, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-672186dde7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9428', 'Elena Colaborador', 'ativo', 384.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-672186dde7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3324', 'Fábio Colaborador', 'ativo', 43.24, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-672186dde7', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2997', 'Gisele Colaborador', 'pendente', 229.97, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-672186dde7', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7697', 'Hugo Colaborador', 'pendente', 416.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-672186dde7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5295', 'Ana Valor', 'cancelado', 282.95, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4189', 'Bruno Valor', 'pendente', 221.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8947', 'Carla Valor', 'cancelado', 439.47, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5697', 'Diego Valor', 'pendente', 436.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6069', 'Elena Valor', 'pendente', 280.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7398', 'Fábio Valor', 'concluido', 413.98, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9368', 'Gisele Valor', 'ativo', 213.68, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5688', 'Hugo Valor', 'ativo', 436.88, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-672186dde7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7533', 'Ana Centro', 'pendente', 35.33, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6526', 'Bruno Centro', 'concluido', 35.26, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2310', 'Carla Centro', 'concluido', 373.1, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2800', 'Diego Centro', 'ativo', 338.0, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7160', 'Elena Centro', 'ativo', 211.6, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9238', 'Fábio Centro', 'concluido', 502.38, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8505', 'Gisele Centro', 'pendente', 445.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-672186dde7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4999', 'Hugo Centro', 'cancelado', 389.99, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-672186dde7');
