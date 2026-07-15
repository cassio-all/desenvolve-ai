-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cff869d37c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9869', 'Ana Nota', 'pendente', 148.69, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4397', 'Bruno Nota', 'pendente', 303.97, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7705', 'Carla Nota', 'pendente', 437.05, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2092', 'Diego Nota', 'ativo', 130.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4999', 'Elena Nota', 'cancelado', 499.99, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8803', 'Fábio Nota', 'cancelado', 78.03, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8445', 'Gisele Nota', 'pendente', 234.45, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5738', 'Hugo Nota', 'concluido', 447.38, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-cff869d37c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9830', 'Ana Colaborador', 'concluido', 458.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cff869d37c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8649', 'Bruno Colaborador', 'pendente', 106.49, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cff869d37c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8149', 'Carla Colaborador', 'pendente', 21.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cff869d37c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7099', 'Diego Colaborador', 'cancelado', 380.99, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cff869d37c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5469', 'Elena Colaborador', 'pendente', 244.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cff869d37c', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5561', 'Fábio Colaborador', 'pendente', 365.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cff869d37c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2350', 'Gisele Colaborador', 'concluido', 163.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cff869d37c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6283', 'Hugo Colaborador', 'cancelado', 352.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cff869d37c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6329', 'Ana Valor', 'pendente', 293.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4486', 'Bruno Valor', 'concluido', 154.86, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3344', 'Carla Valor', 'ativo', 353.44, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7094', 'Diego Valor', 'concluido', 470.94, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8690', 'Elena Valor', 'concluido', 116.9, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3494', 'Fábio Valor', 'concluido', 334.94, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9980', 'Gisele Valor', 'ativo', 69.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2871', 'Hugo Valor', 'cancelado', 28.71, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-cff869d37c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6616', 'Ana Centro', 'ativo', 406.16, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4422', 'Bruno Centro', 'concluido', 224.22, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3486', 'Carla Centro', 'concluido', 444.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5101', 'Diego Centro', 'pendente', 81.01, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5724', 'Elena Centro', 'ativo', 467.24, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1788', 'Fábio Centro', 'ativo', 147.88, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4773', 'Gisele Centro', 'pendente', 307.73, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-cff869d37c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5675', 'Hugo Centro', 'cancelado', 186.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-cff869d37c');
