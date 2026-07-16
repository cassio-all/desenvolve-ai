-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3b77997784
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1883', 'Ana Nota', 'cancelado', 58.83, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7548', 'Bruno Nota', 'ativo', 425.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9909', 'Carla Nota', 'pendente', 49.09, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8556', 'Diego Nota', 'ativo', 235.56, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5895', 'Elena Nota', 'cancelado', 58.95, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2113', 'Fábio Nota', 'pendente', 241.13, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7927', 'Gisele Nota', 'cancelado', 339.27, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9373', 'Hugo Nota', 'pendente', 33.73, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3b77997784');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5676', 'Ana Colaborador', 'ativo', 506.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3b77997784', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9979', 'Bruno Colaborador', 'cancelado', 449.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3b77997784', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6354', 'Carla Colaborador', 'concluido', 433.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3b77997784', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1034', 'Diego Colaborador', 'concluido', 460.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3b77997784', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1758', 'Elena Colaborador', 'concluido', 237.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3b77997784', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3056', 'Fábio Colaborador', 'ativo', 190.56, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3b77997784', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9972', 'Gisele Colaborador', 'ativo', 29.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3b77997784', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9229', 'Hugo Colaborador', 'pendente', 392.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3b77997784', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2339', 'Ana Valor', 'cancelado', 33.39, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4109', 'Bruno Valor', 'pendente', 51.09, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4976', 'Carla Valor', 'ativo', 159.76, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2253', 'Diego Valor', 'pendente', 102.53, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3616', 'Elena Valor', 'ativo', 426.16, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6349', 'Fábio Valor', 'pendente', 393.49, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3971', 'Gisele Valor', 'cancelado', 79.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4472', 'Hugo Valor', 'ativo', 124.72, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3b77997784');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2252', 'Ana Centro', 'ativo', 322.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7008', 'Bruno Centro', 'ativo', 140.08, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8204', 'Carla Centro', 'ativo', 242.04, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9448', 'Diego Centro', 'ativo', 184.48, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6433', 'Elena Centro', 'pendente', 484.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9415', 'Fábio Centro', 'cancelado', 134.15, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1305', 'Gisele Centro', 'pendente', 93.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3b77997784');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7683', 'Hugo Centro', 'cancelado', 476.83, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3b77997784');
