-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2707c94055
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7590', 'Ana Nota', 'concluido', 475.9, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2704', 'Bruno Nota', 'ativo', 317.04, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9328', 'Carla Nota', 'ativo', 123.28, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2532', 'Diego Nota', 'ativo', 175.32, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1558', 'Elena Nota', 'concluido', 475.58, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5999', 'Fábio Nota', 'cancelado', 99.99, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9585', 'Gisele Nota', 'pendente', 95.85, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9728', 'Hugo Nota', 'ativo', 457.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2707c94055');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9603', 'Ana Colaborador', 'cancelado', 396.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2707c94055', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5532', 'Bruno Colaborador', 'ativo', 165.32, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2707c94055', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6253', 'Carla Colaborador', 'pendente', 442.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2707c94055', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1915', 'Diego Colaborador', 'cancelado', 229.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2707c94055', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3329', 'Elena Colaborador', 'pendente', 473.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2707c94055', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1738', 'Fábio Colaborador', 'concluido', 67.38, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2707c94055', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2035', 'Gisele Colaborador', 'cancelado', 390.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2707c94055', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2298', 'Hugo Colaborador', 'concluido', 112.98, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2707c94055', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2454', 'Ana Valor', 'concluido', 344.54, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9684', 'Bruno Valor', 'ativo', 106.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6465', 'Carla Valor', 'pendente', 394.65, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5071', 'Diego Valor', 'cancelado', 420.71, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3568', 'Elena Valor', 'ativo', 55.68, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5312', 'Fábio Valor', 'ativo', 403.12, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4529', 'Gisele Valor', 'pendente', 335.29, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1569', 'Hugo Valor', 'pendente', 265.69, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2707c94055');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1039', 'Ana Centro', 'cancelado', 40.39, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9684', 'Bruno Centro', 'ativo', 186.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6688', 'Carla Centro', 'ativo', 86.88, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2864', 'Diego Centro', 'ativo', 308.64, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4987', 'Elena Centro', 'cancelado', 59.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3516', 'Fábio Centro', 'ativo', 475.16, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8091', 'Gisele Centro', 'cancelado', 80.91, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2707c94055');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9454', 'Hugo Centro', 'concluido', 204.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2707c94055');
