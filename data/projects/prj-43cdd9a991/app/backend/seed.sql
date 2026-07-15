-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-43cdd9a991
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1285', 'Ana Nota', 'pendente', 392.85, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5738', 'Bruno Nota', 'concluido', 317.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8497', 'Carla Nota', 'pendente', 104.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5783', 'Diego Nota', 'cancelado', 227.83, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3183', 'Elena Nota', 'cancelado', 241.83, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5945', 'Fábio Nota', 'pendente', 249.45, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6926', 'Gisele Nota', 'concluido', 369.26, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6367', 'Hugo Nota', 'cancelado', 263.67, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-43cdd9a991');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5862', 'Ana Colaborador', 'concluido', 398.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3460', 'Bruno Colaborador', 'ativo', 84.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8606', 'Carla Colaborador', 'concluido', 196.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6581', 'Diego Colaborador', 'pendente', 485.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5685', 'Elena Colaborador', 'pendente', 336.85, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6481', 'Fábio Colaborador', 'pendente', 264.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3924', 'Gisele Colaborador', 'ativo', 509.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2455', 'Hugo Colaborador', 'cancelado', 234.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-43cdd9a991', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6472', 'Ana Valor', 'ativo', 254.72, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1230', 'Bruno Valor', 'concluido', 132.3, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9632', 'Carla Valor', 'ativo', 96.32, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6280', 'Diego Valor', 'ativo', 382.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6547', 'Elena Valor', 'cancelado', 105.47, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7094', 'Fábio Valor', 'concluido', 110.94, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9376', 'Gisele Valor', 'ativo', 303.76, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8073', 'Hugo Valor', 'pendente', 80.73, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-43cdd9a991');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8830', 'Ana Centro', 'concluido', 48.3, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6627', 'Bruno Centro', 'cancelado', 206.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5734', 'Carla Centro', 'concluido', 327.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8016', 'Diego Centro', 'ativo', 440.16, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6965', 'Elena Centro', 'pendente', 449.65, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8671', 'Fábio Centro', 'cancelado', 336.71, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6634', 'Gisele Centro', 'concluido', 416.34, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-43cdd9a991');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9292', 'Hugo Centro', 'ativo', 32.92, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-43cdd9a991');
