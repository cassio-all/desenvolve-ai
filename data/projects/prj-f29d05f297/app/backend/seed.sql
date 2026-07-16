-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f29d05f297
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4311', 'Ana Nota', 'cancelado', 213.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1855', 'Bruno Nota', 'cancelado', 288.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5495', 'Carla Nota', 'cancelado', 134.95, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2685', 'Diego Nota', 'pendente', 26.85, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5019', 'Elena Nota', 'cancelado', 260.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8724', 'Fábio Nota', 'ativo', 27.24, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4567', 'Gisele Nota', 'cancelado', 445.67, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9049', 'Hugo Nota', 'pendente', 460.49, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f29d05f297');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8292', 'Ana Colaborador', 'ativo', 162.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f29d05f297', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5291', 'Bruno Colaborador', 'cancelado', 82.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f29d05f297', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2299', 'Carla Colaborador', 'cancelado', 252.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f29d05f297', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5061', 'Diego Colaborador', 'pendente', 480.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f29d05f297', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6739', 'Elena Colaborador', 'cancelado', 467.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f29d05f297', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3723', 'Fábio Colaborador', 'cancelado', 407.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f29d05f297', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6737', 'Gisele Colaborador', 'pendente', 127.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f29d05f297', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8235', 'Hugo Colaborador', 'cancelado', 502.35, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f29d05f297', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5794', 'Ana Valor', 'concluido', 217.94, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7245', 'Bruno Valor', 'pendente', 342.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9853', 'Carla Valor', 'pendente', 498.53, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8900', 'Diego Valor', 'ativo', 379.0, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2517', 'Elena Valor', 'pendente', 35.17, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5530', 'Fábio Valor', 'concluido', 445.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6554', 'Gisele Valor', 'concluido', 95.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8546', 'Hugo Valor', 'concluido', 15.46, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f29d05f297');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1432', 'Ana Centro', 'ativo', 244.32, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2826', 'Bruno Centro', 'concluido', 288.26, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9826', 'Carla Centro', 'concluido', 508.26, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4133', 'Diego Centro', 'pendente', 81.33, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7646', 'Elena Centro', 'concluido', 496.46, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6458', 'Fábio Centro', 'concluido', 224.58, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1189', 'Gisele Centro', 'pendente', 501.89, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f29d05f297');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3944', 'Hugo Centro', 'ativo', 409.44, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f29d05f297');
