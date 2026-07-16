-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8bd27747eb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9132', 'Ana Nota', 'ativo', 131.32, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5311', 'Bruno Nota', 'cancelado', 153.11, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1072', 'Carla Nota', 'ativo', 180.72, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8246', 'Diego Nota', 'concluido', 162.46, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4298', 'Elena Nota', 'concluido', 482.98, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8165', 'Fábio Nota', 'pendente', 111.65, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3185', 'Gisele Nota', 'pendente', 451.85, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6221', 'Hugo Nota', 'pendente', 42.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8bd27747eb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4789', 'Ana Colaborador', 'pendente', 407.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3691', 'Bruno Colaborador', 'cancelado', 136.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2652', 'Carla Colaborador', 'ativo', 96.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5510', 'Diego Colaborador', 'concluido', 65.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1750', 'Elena Colaborador', 'concluido', 467.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2193', 'Fábio Colaborador', 'pendente', 311.93, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8836', 'Gisele Colaborador', 'ativo', 138.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7488', 'Hugo Colaborador', 'ativo', 164.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8bd27747eb', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1758', 'Ana Valor', 'concluido', 267.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7825', 'Bruno Valor', 'pendente', 418.25, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6660', 'Carla Valor', 'ativo', 446.6, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7097', 'Diego Valor', 'pendente', 340.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9073', 'Elena Valor', 'pendente', 190.73, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2621', 'Fábio Valor', 'pendente', 286.21, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1809', 'Gisele Valor', 'pendente', 98.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3306', 'Hugo Valor', 'concluido', 343.06, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8bd27747eb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1372', 'Ana Centro', 'ativo', 143.72, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8051', 'Bruno Centro', 'cancelado', 480.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8985', 'Carla Centro', 'pendente', 149.85, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6186', 'Diego Centro', 'concluido', 361.86, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4502', 'Elena Centro', 'concluido', 335.02, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9143', 'Fábio Centro', 'cancelado', 51.43, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1582', 'Gisele Centro', 'concluido', 145.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8bd27747eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3548', 'Hugo Centro', 'ativo', 25.48, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8bd27747eb');
