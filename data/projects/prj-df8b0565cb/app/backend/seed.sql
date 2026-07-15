-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-df8b0565cb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4470', 'Ana Nota', 'concluido', 154.7, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9900', 'Bruno Nota', 'ativo', 329.0, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6365', 'Carla Nota', 'pendente', 293.65, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2358', 'Diego Nota', 'concluido', 203.58, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6328', 'Elena Nota', 'ativo', 43.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3077', 'Fábio Nota', 'pendente', 150.77, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4527', 'Gisele Nota', 'cancelado', 235.27, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7458', 'Hugo Nota', 'concluido', 114.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-df8b0565cb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2824', 'Ana Colaborador', 'ativo', 238.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7595', 'Bruno Colaborador', 'cancelado', 425.95, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7804', 'Carla Colaborador', 'ativo', 148.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9158', 'Diego Colaborador', 'concluido', 441.58, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5141', 'Elena Colaborador', 'pendente', 241.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5729', 'Fábio Colaborador', 'pendente', 87.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1447', 'Gisele Colaborador', 'cancelado', 484.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9689', 'Hugo Colaborador', 'pendente', 386.89, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-df8b0565cb', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9524', 'Ana Valor', 'ativo', 165.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7548', 'Bruno Valor', 'ativo', 455.48, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6969', 'Carla Valor', 'pendente', 419.69, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4522', 'Diego Valor', 'concluido', 455.22, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4873', 'Elena Valor', 'pendente', 18.73, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4340', 'Fábio Valor', 'ativo', 313.4, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1826', 'Gisele Valor', 'concluido', 388.26, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6312', 'Hugo Valor', 'ativo', 253.12, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-df8b0565cb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5290', 'Ana Centro', 'concluido', 312.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2018', 'Bruno Centro', 'concluido', 450.18, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9989', 'Carla Centro', 'pendente', 339.89, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6878', 'Diego Centro', 'concluido', 408.78, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9072', 'Elena Centro', 'ativo', 320.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8101', 'Fábio Centro', 'pendente', 321.01, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2154', 'Gisele Centro', 'concluido', 421.54, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-df8b0565cb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4809', 'Hugo Centro', 'pendente', 288.09, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-df8b0565cb');
