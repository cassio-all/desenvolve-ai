-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-aad554d9d5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1589', 'Ana Nota', 'pendente', 485.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9252', 'Bruno Nota', 'ativo', 332.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6206', 'Carla Nota', 'concluido', 412.06, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1548', 'Diego Nota', 'ativo', 275.48, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3764', 'Elena Nota', 'ativo', 127.64, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4964', 'Fábio Nota', 'ativo', 449.64, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6055', 'Gisele Nota', 'cancelado', 170.55, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9136', 'Hugo Nota', 'ativo', 91.36, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-aad554d9d5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1159', 'Ana Colaborador', 'cancelado', 391.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9313', 'Bruno Colaborador', 'pendente', 333.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3802', 'Carla Colaborador', 'concluido', 218.02, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3243', 'Diego Colaborador', 'cancelado', 492.43, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7395', 'Elena Colaborador', 'cancelado', 183.95, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3864', 'Fábio Colaborador', 'ativo', 368.64, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6270', 'Gisele Colaborador', 'concluido', 32.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8116', 'Hugo Colaborador', 'ativo', 261.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-aad554d9d5', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2902', 'Ana Valor', 'concluido', 159.02, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5937', 'Bruno Valor', 'pendente', 79.37, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7826', 'Carla Valor', 'concluido', 88.26, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6374', 'Diego Valor', 'concluido', 153.74, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9886', 'Elena Valor', 'concluido', 368.86, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8062', 'Fábio Valor', 'concluido', 280.62, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2192', 'Gisele Valor', 'ativo', 71.92, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4187', 'Hugo Valor', 'cancelado', 281.87, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-aad554d9d5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8704', 'Ana Centro', 'ativo', 97.04, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8331', 'Bruno Centro', 'cancelado', 133.31, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1757', 'Carla Centro', 'pendente', 257.57, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4972', 'Diego Centro', 'ativo', 69.72, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1920', 'Elena Centro', 'ativo', 429.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8591', 'Fábio Centro', 'cancelado', 505.91, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4702', 'Gisele Centro', 'concluido', 147.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-aad554d9d5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9115', 'Hugo Centro', 'cancelado', 231.15, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-aad554d9d5');
