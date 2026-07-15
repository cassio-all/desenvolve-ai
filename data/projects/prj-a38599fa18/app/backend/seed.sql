-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a38599fa18
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1095', 'Ana Nota', 'cancelado', 60.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4728', 'Bruno Nota', 'ativo', 377.28, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4994', 'Carla Nota', 'concluido', 429.94, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5058', 'Diego Nota', 'concluido', 80.58, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6794', 'Elena Nota', 'concluido', 187.94, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9234', 'Fábio Nota', 'concluido', 332.34, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3217', 'Gisele Nota', 'pendente', 192.17, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5650', 'Hugo Nota', 'concluido', 336.5, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a38599fa18');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4517', 'Ana Colaborador', 'pendente', 235.17, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a38599fa18', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2733', 'Bruno Colaborador', 'pendente', 27.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a38599fa18', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9794', 'Carla Colaborador', 'concluido', 207.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a38599fa18', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4776', 'Diego Colaborador', 'ativo', 337.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a38599fa18', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7073', 'Elena Colaborador', 'pendente', 220.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a38599fa18', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9466', 'Fábio Colaborador', 'concluido', 394.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a38599fa18', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5332', 'Gisele Colaborador', 'ativo', 113.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a38599fa18', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8128', 'Hugo Colaborador', 'ativo', 101.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a38599fa18', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6239', 'Ana Valor', 'cancelado', 392.39, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3709', 'Bruno Valor', 'pendente', 127.09, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4319', 'Carla Valor', 'cancelado', 183.19, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6940', 'Diego Valor', 'ativo', 239.4, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3487', 'Elena Valor', 'cancelado', 234.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8416', 'Fábio Valor', 'ativo', 294.16, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8288', 'Gisele Valor', 'ativo', 212.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6000', 'Hugo Valor', 'ativo', 100.0, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a38599fa18');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7127', 'Ana Centro', 'cancelado', 91.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4715', 'Bruno Centro', 'cancelado', 347.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7957', 'Carla Centro', 'pendente', 249.57, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6348', 'Diego Centro', 'ativo', 383.48, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2280', 'Elena Centro', 'ativo', 322.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6961', 'Fábio Centro', 'pendente', 279.61, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5650', 'Gisele Centro', 'concluido', 136.5, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a38599fa18');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1782', 'Hugo Centro', 'concluido', 467.82, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a38599fa18');
