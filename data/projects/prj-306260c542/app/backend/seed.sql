-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-306260c542
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1812', 'Ana Nota', 'ativo', 208.12, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8394', 'Bruno Nota', 'concluido', 33.94, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4033', 'Carla Nota', 'pendente', 190.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3720', 'Diego Nota', 'ativo', 227.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2871', 'Elena Nota', 'cancelado', 298.71, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8161', 'Fábio Nota', 'pendente', 301.61, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5696', 'Gisele Nota', 'ativo', 296.96, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6899', 'Hugo Nota', 'cancelado', 508.99, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-306260c542');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8523', 'Ana Colaborador', 'cancelado', 225.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-306260c542', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8098', 'Bruno Colaborador', 'concluido', 230.98, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-306260c542', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7067', 'Carla Colaborador', 'cancelado', 300.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-306260c542', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4220', 'Diego Colaborador', 'ativo', 472.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-306260c542', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5152', 'Elena Colaborador', 'ativo', 411.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-306260c542', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9059', 'Fábio Colaborador', 'cancelado', 50.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-306260c542', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8795', 'Gisele Colaborador', 'cancelado', 267.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-306260c542', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8117', 'Hugo Colaborador', 'pendente', 81.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-306260c542', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6711', 'Ana Valor', 'cancelado', 67.11, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4438', 'Bruno Valor', 'concluido', 404.38, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1234', 'Carla Valor', 'concluido', 192.34, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9845', 'Diego Valor', 'pendente', 438.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5721', 'Elena Valor', 'pendente', 67.21, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4884', 'Fábio Valor', 'ativo', 128.84, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4784', 'Gisele Valor', 'ativo', 227.84, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7262', 'Hugo Valor', 'concluido', 52.62, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-306260c542');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6821', 'Ana Centro', 'pendente', 18.21, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6685', 'Bruno Centro', 'pendente', 306.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3514', 'Carla Centro', 'concluido', 45.14, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8684', 'Diego Centro', 'ativo', 436.84, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4962', 'Elena Centro', 'concluido', 119.62, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2807', 'Fábio Centro', 'cancelado', 438.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2857', 'Gisele Centro', 'pendente', 238.57, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-306260c542');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5742', 'Hugo Centro', 'concluido', 277.42, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-306260c542');
