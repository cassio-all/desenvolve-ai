-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e5cc63092c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9234', 'Ana Nota', 'concluido', 492.34, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5154', 'Bruno Nota', 'concluido', 11.54, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3236', 'Carla Nota', 'ativo', 32.36, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3980', 'Diego Nota', 'ativo', 419.8, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6216', 'Elena Nota', 'ativo', 182.16, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9261', 'Fábio Nota', 'pendente', 422.61, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4436', 'Gisele Nota', 'ativo', 224.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3736', 'Hugo Nota', 'ativo', 457.36, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e5cc63092c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2920', 'Ana Colaborador', 'ativo', 79.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7709', 'Bruno Colaborador', 'pendente', 127.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3958', 'Carla Colaborador', 'concluido', 289.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1054', 'Diego Colaborador', 'concluido', 400.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8114', 'Elena Colaborador', 'concluido', 431.14, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7288', 'Fábio Colaborador', 'ativo', 302.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8514', 'Gisele Colaborador', 'concluido', 495.14, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7054', 'Hugo Colaborador', 'concluido', 210.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e5cc63092c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7283', 'Ana Valor', 'cancelado', 202.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3226', 'Bruno Valor', 'concluido', 22.26, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8259', 'Carla Valor', 'cancelado', 162.59, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4244', 'Diego Valor', 'ativo', 32.44, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6010', 'Elena Valor', 'concluido', 500.1, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2031', 'Fábio Valor', 'cancelado', 60.31, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1828', 'Gisele Valor', 'ativo', 158.28, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8197', 'Hugo Valor', 'pendente', 361.97, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e5cc63092c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2438', 'Ana Centro', 'concluido', 154.38, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7253', 'Bruno Centro', 'pendente', 502.53, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8914', 'Carla Centro', 'concluido', 219.14, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3023', 'Diego Centro', 'cancelado', 40.23, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3930', 'Elena Centro', 'concluido', 349.3, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7257', 'Fábio Centro', 'pendente', 82.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5608', 'Gisele Centro', 'ativo', 86.08, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e5cc63092c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8633', 'Hugo Centro', 'pendente', 476.33, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e5cc63092c');
