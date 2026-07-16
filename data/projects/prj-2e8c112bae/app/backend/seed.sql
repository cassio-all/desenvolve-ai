-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2e8c112bae
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6200', 'Ana Nota', 'ativo', 382.0, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2950', 'Bruno Nota', 'concluido', 189.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8832', 'Carla Nota', 'ativo', 258.32, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2482', 'Diego Nota', 'concluido', 154.82, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1108', 'Elena Nota', 'ativo', 501.08, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8695', 'Fábio Nota', 'cancelado', 226.95, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2624', 'Gisele Nota', 'ativo', 426.24, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6576', 'Hugo Nota', 'ativo', 455.76, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2e8c112bae');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4322', 'Ana Colaborador', 'concluido', 73.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8771', 'Bruno Colaborador', 'cancelado', 367.71, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3891', 'Carla Colaborador', 'cancelado', 248.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5855', 'Diego Colaborador', 'cancelado', 388.55, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4512', 'Elena Colaborador', 'ativo', 465.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7639', 'Fábio Colaborador', 'cancelado', 446.39, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4644', 'Gisele Colaborador', 'ativo', 436.44, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3909', 'Hugo Colaborador', 'pendente', 99.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2e8c112bae', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5792', 'Ana Valor', 'ativo', 87.92, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4988', 'Bruno Valor', 'ativo', 349.88, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7277', 'Carla Valor', 'pendente', 212.77, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3549', 'Diego Valor', 'pendente', 175.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3822', 'Elena Valor', 'concluido', 98.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9799', 'Fábio Valor', 'cancelado', 287.99, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9580', 'Gisele Valor', 'ativo', 55.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5823', 'Hugo Valor', 'cancelado', 218.23, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2e8c112bae');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8400', 'Ana Centro', 'ativo', 324.0, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8935', 'Bruno Centro', 'cancelado', 239.35, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1363', 'Carla Centro', 'cancelado', 223.63, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9482', 'Diego Centro', 'concluido', 384.82, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3859', 'Elena Centro', 'cancelado', 498.59, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2197', 'Fábio Centro', 'pendente', 351.97, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5006', 'Gisele Centro', 'concluido', 340.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2e8c112bae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8000', 'Hugo Centro', 'ativo', 500.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2e8c112bae');
