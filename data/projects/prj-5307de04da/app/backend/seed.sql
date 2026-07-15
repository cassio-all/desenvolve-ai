-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5307de04da
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8066', 'Ana Nota', 'concluido', 300.66, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2561', 'Bruno Nota', 'pendente', 315.61, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7783', 'Carla Nota', 'cancelado', 287.83, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9808', 'Diego Nota', 'ativo', 268.08, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7316', 'Elena Nota', 'ativo', 113.16, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1228', 'Fábio Nota', 'ativo', 292.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9694', 'Gisele Nota', 'concluido', 206.94, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3128', 'Hugo Nota', 'ativo', 41.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5307de04da');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4086', 'Ana Colaborador', 'concluido', 130.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5307de04da', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3239', 'Bruno Colaborador', 'cancelado', 362.39, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5307de04da', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3917', 'Carla Colaborador', 'pendente', 99.17, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5307de04da', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5264', 'Diego Colaborador', 'ativo', 212.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5307de04da', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3921', 'Elena Colaborador', 'pendente', 299.21, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5307de04da', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3834', 'Fábio Colaborador', 'concluido', 238.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5307de04da', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5263', 'Gisele Colaborador', 'cancelado', 292.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5307de04da', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3486', 'Hugo Colaborador', 'concluido', 54.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5307de04da', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7848', 'Ana Valor', 'ativo', 118.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9979', 'Bruno Valor', 'cancelado', 449.79, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6912', 'Carla Valor', 'ativo', 449.12, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9538', 'Diego Valor', 'concluido', 375.38, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4044', 'Elena Valor', 'ativo', 10.44, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6924', 'Fábio Valor', 'ativo', 219.24, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9446', 'Gisele Valor', 'concluido', 474.46, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4435', 'Hugo Valor', 'cancelado', 404.35, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5307de04da');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4864', 'Ana Centro', 'ativo', 308.64, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3134', 'Bruno Centro', 'concluido', 31.34, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3800', 'Carla Centro', 'ativo', 238.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1871', 'Diego Centro', 'cancelado', 348.71, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4980', 'Elena Centro', 'ativo', 69.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5899', 'Fábio Centro', 'cancelado', 258.99, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1729', 'Gisele Centro', 'pendente', 237.29, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5307de04da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5021', 'Hugo Centro', 'pendente', 390.21, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5307de04da');
