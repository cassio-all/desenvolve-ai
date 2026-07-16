-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ef47fc19c1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5201', 'Ana Nota', 'pendente', 342.01, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4191', 'Bruno Nota', 'cancelado', 361.91, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2517', 'Carla Nota', 'pendente', 465.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4010', 'Diego Nota', 'concluido', 90.1, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7938', 'Elena Nota', 'concluido', 159.38, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4496', 'Fábio Nota', 'ativo', 234.96, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9252', 'Gisele Nota', 'ativo', 392.52, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8097', 'Hugo Nota', 'pendente', 150.97, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ef47fc19c1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3466', 'Ana Colaborador', 'concluido', 94.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9004', 'Bruno Colaborador', 'ativo', 250.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6364', 'Carla Colaborador', 'ativo', 13.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5521', 'Diego Colaborador', 'pendente', 445.21, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8863', 'Elena Colaborador', 'cancelado', 58.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4161', 'Fábio Colaborador', 'pendente', 181.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5964', 'Gisele Colaborador', 'ativo', 19.64, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6571', 'Hugo Colaborador', 'cancelado', 485.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ef47fc19c1', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1738', 'Ana Valor', 'concluido', 497.38, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4723', 'Bruno Valor', 'cancelado', 317.23, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9171', 'Carla Valor', 'cancelado', 501.71, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6889', 'Diego Valor', 'pendente', 28.89, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3283', 'Elena Valor', 'cancelado', 402.83, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1062', 'Fábio Valor', 'concluido', 140.62, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3181', 'Gisele Valor', 'pendente', 411.81, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6121', 'Hugo Valor', 'pendente', 351.21, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ef47fc19c1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1834', 'Ana Centro', 'concluido', 38.34, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4168', 'Bruno Centro', 'ativo', 91.68, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4417', 'Carla Centro', 'pendente', 424.17, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9170', 'Diego Centro', 'concluido', 11.7, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7567', 'Elena Centro', 'cancelado', 165.67, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7818', 'Fábio Centro', 'concluido', 378.18, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9101', 'Gisele Centro', 'pendente', 271.01, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9090', 'Hugo Centro', 'concluido', 300.9, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ef47fc19c1');
