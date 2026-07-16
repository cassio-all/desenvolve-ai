-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8f9121a670
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2315', 'Ana Nota', 'cancelado', 213.15, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5833', 'Bruno Nota', 'pendente', 258.33, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8715', 'Carla Nota', 'cancelado', 27.15, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2638', 'Diego Nota', 'concluido', 466.38, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1861', 'Elena Nota', 'pendente', 388.61, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5268', 'Fábio Nota', 'ativo', 352.68, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6876', 'Gisele Nota', 'ativo', 158.76, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3557', 'Hugo Nota', 'pendente', 165.57, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8f9121a670');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8287', 'Ana Colaborador', 'cancelado', 392.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8f9121a670', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6862', 'Bruno Colaborador', 'concluido', 308.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8f9121a670', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8779', 'Carla Colaborador', 'cancelado', 257.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8f9121a670', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7698', 'Diego Colaborador', 'concluido', 176.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8f9121a670', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3602', 'Elena Colaborador', 'concluido', 396.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8f9121a670', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9214', 'Fábio Colaborador', 'concluido', 322.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8f9121a670', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8509', 'Gisele Colaborador', 'pendente', 325.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8f9121a670', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8751', 'Hugo Colaborador', 'cancelado', 97.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8f9121a670', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4335', 'Ana Valor', 'cancelado', 133.35, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9141', 'Bruno Valor', 'pendente', 221.41, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2922', 'Carla Valor', 'concluido', 359.22, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6279', 'Diego Valor', 'cancelado', 422.79, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3582', 'Elena Valor', 'concluido', 335.82, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1099', 'Fábio Valor', 'cancelado', 470.99, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9115', 'Gisele Valor', 'cancelado', 481.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9857', 'Hugo Valor', 'pendente', 428.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8f9121a670');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2072', 'Ana Centro', 'ativo', 370.72, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6955', 'Bruno Centro', 'cancelado', 159.55, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8181', 'Carla Centro', 'pendente', 81.81, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1003', 'Diego Centro', 'cancelado', 260.03, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1153', 'Elena Centro', 'pendente', 321.53, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9921', 'Fábio Centro', 'pendente', 349.21, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9181', 'Gisele Centro', 'pendente', 361.81, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8f9121a670');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8583', 'Hugo Centro', 'cancelado', 65.83, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8f9121a670');
