-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a0c05ca9ee
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7565', 'Ana Nota', 'pendente', 185.65, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2121', 'Bruno Nota', 'pendente', 141.21, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8741', 'Carla Nota', 'pendente', 197.41, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1822', 'Diego Nota', 'concluido', 128.22, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4694', 'Elena Nota', 'concluido', 46.94, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5680', 'Fábio Nota', 'ativo', 296.8, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1556', 'Gisele Nota', 'ativo', 415.56, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3501', 'Hugo Nota', 'pendente', 45.01, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9547', 'Ana Colaborador', 'cancelado', 415.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5410', 'Bruno Colaborador', 'concluido', 124.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5096', 'Carla Colaborador', 'ativo', 210.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7119', 'Diego Colaborador', 'cancelado', 361.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7027', 'Elena Colaborador', 'cancelado', 450.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1582', 'Fábio Colaborador', 'concluido', 235.82, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2639', 'Gisele Colaborador', 'cancelado', 56.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8778', 'Hugo Colaborador', 'concluido', 417.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a0c05ca9ee', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1495', 'Ana Valor', 'cancelado', 124.95, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8958', 'Bruno Valor', 'concluido', 219.58, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2209', 'Carla Valor', 'pendente', 192.09, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2869', 'Diego Valor', 'pendente', 118.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9110', 'Elena Valor', 'concluido', 81.1, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2091', 'Fábio Valor', 'cancelado', 190.91, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7537', 'Gisele Valor', 'pendente', 315.37, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1074', 'Hugo Valor', 'concluido', 500.74, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7215', 'Ana Centro', 'cancelado', 402.15, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6448', 'Bruno Centro', 'ativo', 64.48, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7615', 'Carla Centro', 'cancelado', 146.15, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1759', 'Diego Centro', 'cancelado', 187.59, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7766', 'Elena Centro', 'concluido', 177.66, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3428', 'Fábio Centro', 'ativo', 124.28, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3702', 'Gisele Centro', 'concluido', 477.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9141', 'Hugo Centro', 'pendente', 411.41, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a0c05ca9ee');
