-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7619c05f29
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4362', 'Ana Reembolso', 'concluido', 103.62, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9571', 'Bruno Reembolso', 'cancelado', 395.71, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4669', 'Carla Reembolso', 'pendente', 226.69, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3061', 'Diego Reembolso', 'pendente', 60.61, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2980', 'Elena Reembolso', 'ativo', 459.8, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3759', 'Fábio Reembolso', 'cancelado', 417.59, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4463', 'Gisele Reembolso', 'cancelado', 144.63, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-2469', 'Hugo Reembolso', 'pendente', 274.69, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7619c05f29');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2949', 'Ana Despesa', 'pendente', 449.49, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3906', 'Bruno Despesa', 'concluido', 389.06, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1937', 'Carla Despesa', 'pendente', 389.37, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2241', 'Diego Despesa', 'pendente', 172.41, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1235', 'Elena Despesa', 'cancelado', 312.35, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2777', 'Fábio Despesa', 'pendente', 407.77, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5248', 'Gisele Despesa', 'ativo', 342.48, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6325', 'Hugo Despesa', 'pendente', 173.25, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7619c05f29');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3846', 'Ana Colaborador', 'concluido', 78.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7619c05f29', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4622', 'Bruno Colaborador', 'concluido', 476.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7619c05f29', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7282', 'Carla Colaborador', 'concluido', 162.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7619c05f29', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8368', 'Diego Colaborador', 'ativo', 53.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7619c05f29', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4024', 'Elena Colaborador', 'ativo', 290.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7619c05f29', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3069', 'Fábio Colaborador', 'pendente', 460.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7619c05f29', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3770', 'Gisele Colaborador', 'concluido', 487.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7619c05f29', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1804', 'Hugo Colaborador', 'ativo', 318.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7619c05f29', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4907', 'Ana Centro', 'cancelado', 169.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5946', 'Bruno Centro', 'concluido', 299.46, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3998', 'Carla Centro', 'concluido', 499.98, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1510', 'Diego Centro', 'concluido', 285.1, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4716', 'Elena Centro', 'ativo', 447.16, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3221', 'Fábio Centro', 'pendente', 62.21, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1896', 'Gisele Centro', 'ativo', 148.96, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7619c05f29');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7347', 'Hugo Centro', 'cancelado', 233.47, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7619c05f29');
