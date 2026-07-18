-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-18802090c9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5323', 'Ana Nota', 'cancelado', 373.23, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9338', 'Bruno Nota', 'concluido', 283.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4648', 'Carla Nota', 'ativo', 216.48, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4726', 'Diego Nota', 'concluido', 37.26, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6235', 'Elena Nota', 'cancelado', 332.35, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3992', 'Fábio Nota', 'ativo', 49.92, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5846', 'Gisele Nota', 'concluido', 238.46, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8834', 'Hugo Nota', 'concluido', 358.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-18802090c9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8157', 'Ana Colaborador', 'pendente', 261.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-18802090c9', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6948', 'Bruno Colaborador', 'ativo', 209.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-18802090c9', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3390', 'Carla Colaborador', 'concluido', 123.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-18802090c9', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8206', 'Diego Colaborador', 'concluido', 52.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-18802090c9', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7840', 'Elena Colaborador', 'ativo', 168.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-18802090c9', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2690', 'Fábio Colaborador', 'concluido', 156.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-18802090c9', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6407', 'Gisele Colaborador', 'cancelado', 204.07, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-18802090c9', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5488', 'Hugo Colaborador', 'ativo', 434.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-18802090c9', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6094', 'Ana Valor', 'concluido', 50.94, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6398', 'Bruno Valor', 'concluido', 263.98, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3976', 'Carla Valor', 'ativo', 79.76, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7462', 'Diego Valor', 'concluido', 354.62, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2066', 'Elena Valor', 'concluido', 290.66, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6062', 'Fábio Valor', 'concluido', 280.62, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9082', 'Gisele Valor', 'concluido', 130.82, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3645', 'Hugo Valor', 'pendente', 56.45, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-18802090c9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3221', 'Ana Centro', 'pendente', 52.21, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7683', 'Bruno Centro', 'cancelado', 96.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4048', 'Carla Centro', 'ativo', 120.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8343', 'Diego Centro', 'cancelado', 393.43, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7966', 'Elena Centro', 'concluido', 239.66, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7469', 'Fábio Centro', 'pendente', 444.69, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5393', 'Gisele Centro', 'pendente', 123.93, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-18802090c9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3651', 'Hugo Centro', 'cancelado', 406.51, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-18802090c9');
