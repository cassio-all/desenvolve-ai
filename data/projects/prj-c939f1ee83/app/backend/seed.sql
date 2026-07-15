-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c939f1ee83
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3925', 'Ana Nota', 'pendente', 59.25, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4882', 'Bruno Nota', 'concluido', 158.82, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3215', 'Carla Nota', 'cancelado', 32.15, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1861', 'Diego Nota', 'pendente', 478.61, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6830', 'Elena Nota', 'concluido', 218.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9452', 'Fábio Nota', 'ativo', 384.52, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7870', 'Gisele Nota', 'concluido', 268.7, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8032', 'Hugo Nota', 'ativo', 260.32, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c939f1ee83');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7515', 'Ana Colaborador', 'cancelado', 495.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6201', 'Bruno Colaborador', 'pendente', 122.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7748', 'Carla Colaborador', 'ativo', 247.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6134', 'Diego Colaborador', 'concluido', 91.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5525', 'Elena Colaborador', 'pendente', 105.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8334', 'Fábio Colaborador', 'concluido', 103.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3886', 'Gisele Colaborador', 'concluido', 108.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2987', 'Hugo Colaborador', 'cancelado', 149.87, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c939f1ee83', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1602', 'Ana Valor', 'concluido', 356.02, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3193', 'Bruno Valor', 'pendente', 281.93, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6102', 'Carla Valor', 'concluido', 91.02, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9985', 'Diego Valor', 'pendente', 199.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3022', 'Elena Valor', 'concluido', 230.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6604', 'Fábio Valor', 'ativo', 446.04, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2194', 'Gisele Valor', 'concluido', 111.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7855', 'Hugo Valor', 'cancelado', 188.55, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c939f1ee83');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5169', 'Ana Centro', 'pendente', 451.69, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6708', 'Bruno Centro', 'ativo', 297.08, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1275', 'Carla Centro', 'cancelado', 392.75, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5813', 'Diego Centro', 'pendente', 198.13, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9999', 'Elena Centro', 'cancelado', 129.99, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7094', 'Fábio Centro', 'concluido', 160.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3606', 'Gisele Centro', 'concluido', 216.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c939f1ee83');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3458', 'Hugo Centro', 'concluido', 334.58, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c939f1ee83');
