-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3e2906e73e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7803', 'Ana Nota', 'cancelado', 428.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9252', 'Bruno Nota', 'ativo', 42.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6616', 'Carla Nota', 'ativo', 446.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9267', 'Diego Nota', 'cancelado', 192.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3003', 'Elena Nota', 'cancelado', 370.03, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6706', 'Fábio Nota', 'concluido', 457.06, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1221', 'Gisele Nota', 'pendente', 312.21, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9124', 'Hugo Nota', 'ativo', 291.24, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3e2906e73e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3609', 'Ana Colaborador', 'pendente', 76.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9355', 'Bruno Colaborador', 'cancelado', 323.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1251', 'Carla Colaborador', 'cancelado', 122.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3475', 'Diego Colaborador', 'cancelado', 204.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6041', 'Elena Colaborador', 'pendente', 440.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1328', 'Fábio Colaborador', 'ativo', 213.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4209', 'Gisele Colaborador', 'pendente', 72.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5085', 'Hugo Colaborador', 'pendente', 350.85, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3e2906e73e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7482', 'Ana Valor', 'concluido', 154.82, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9097', 'Bruno Valor', 'pendente', 500.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6829', 'Carla Valor', 'pendente', 368.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1347', 'Diego Valor', 'cancelado', 403.47, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1609', 'Elena Valor', 'pendente', 376.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9336', 'Fábio Valor', 'ativo', 143.36, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9306', 'Gisele Valor', 'concluido', 123.06, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8548', 'Hugo Valor', 'ativo', 255.48, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3e2906e73e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4848', 'Ana Centro', 'ativo', 218.48, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1264', 'Bruno Centro', 'ativo', 412.64, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3821', 'Carla Centro', 'pendente', 498.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1130', 'Diego Centro', 'concluido', 281.3, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8642', 'Elena Centro', 'concluido', 506.42, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4174', 'Fábio Centro', 'concluido', 91.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7692', 'Gisele Centro', 'ativo', 26.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3e2906e73e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3074', 'Hugo Centro', 'concluido', 350.74, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3e2906e73e');
