-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7da6040148
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4292', 'Ana Nota', 'ativo', 242.92, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2068', 'Bruno Nota', 'ativo', 420.68, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3317', 'Carla Nota', 'pendente', 403.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6613', 'Diego Nota', 'pendente', 316.13, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8428', 'Elena Nota', 'ativo', 84.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9866', 'Fábio Nota', 'concluido', 68.66, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4459', 'Gisele Nota', 'cancelado', 344.59, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1485', 'Hugo Nota', 'pendente', 344.85, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7da6040148');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6527', 'Ana Colaborador', 'cancelado', 465.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7da6040148', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6091', 'Bruno Colaborador', 'cancelado', 460.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7da6040148', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1603', 'Carla Colaborador', 'cancelado', 476.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7da6040148', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8414', 'Diego Colaborador', 'concluido', 244.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7da6040148', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1089', 'Elena Colaborador', 'pendente', 160.89, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7da6040148', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2328', 'Fábio Colaborador', 'ativo', 333.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7da6040148', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7916', 'Gisele Colaborador', 'ativo', 429.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7da6040148', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6723', 'Hugo Colaborador', 'cancelado', 407.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7da6040148', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4980', 'Ana Valor', 'ativo', 299.8, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4102', 'Bruno Valor', 'concluido', 191.02, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6185', 'Carla Valor', 'pendente', 431.85, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1809', 'Diego Valor', 'pendente', 278.09, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5989', 'Elena Valor', 'pendente', 479.89, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4296', 'Fábio Valor', 'ativo', 172.96, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4720', 'Gisele Valor', 'ativo', 157.2, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3417', 'Hugo Valor', 'pendente', 374.17, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7da6040148');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6185', 'Ana Centro', 'pendente', 31.85, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2905', 'Bruno Centro', 'pendente', 169.05, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5985', 'Carla Centro', 'pendente', 289.85, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3494', 'Diego Centro', 'concluido', 404.94, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3590', 'Elena Centro', 'concluido', 335.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8400', 'Fábio Centro', 'ativo', 134.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6805', 'Gisele Centro', 'pendente', 298.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7da6040148');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1310', 'Hugo Centro', 'concluido', 193.1, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7da6040148');
