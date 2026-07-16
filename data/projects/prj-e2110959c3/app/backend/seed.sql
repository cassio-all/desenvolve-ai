-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e2110959c3
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6213', 'Ana Nota', 'pendente', 502.13, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6150', 'Bruno Nota', 'concluido', 21.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2280', 'Carla Nota', 'ativo', 32.8, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5990', 'Diego Nota', 'concluido', 39.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4771', 'Elena Nota', 'cancelado', 167.71, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9970', 'Fábio Nota', 'concluido', 429.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6757', 'Gisele Nota', 'pendente', 17.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3165', 'Hugo Nota', 'pendente', 281.65, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e2110959c3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3424', 'Ana Colaborador', 'ativo', 294.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e2110959c3', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6648', 'Bruno Colaborador', 'ativo', 466.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e2110959c3', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8112', 'Carla Colaborador', 'ativo', 311.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e2110959c3', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7893', 'Diego Colaborador', 'pendente', 28.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e2110959c3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2335', 'Elena Colaborador', 'cancelado', 93.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e2110959c3', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9788', 'Fábio Colaborador', 'ativo', 177.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e2110959c3', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9134', 'Gisele Colaborador', 'concluido', 441.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e2110959c3', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4848', 'Hugo Colaborador', 'ativo', 368.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e2110959c3', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2461', 'Ana Valor', 'pendente', 394.61, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2553', 'Bruno Valor', 'pendente', 425.53, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3820', 'Carla Valor', 'ativo', 78.2, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4092', 'Diego Valor', 'ativo', 120.92, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9369', 'Elena Valor', 'pendente', 483.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5855', 'Fábio Valor', 'cancelado', 498.55, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3801', 'Gisele Valor', 'pendente', 428.01, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2731', 'Hugo Valor', 'cancelado', 147.31, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e2110959c3');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6907', 'Ana Centro', 'cancelado', 219.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5393', 'Bruno Centro', 'pendente', 363.93, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6367', 'Carla Centro', 'cancelado', 113.67, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8266', 'Diego Centro', 'concluido', 92.66, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9295', 'Elena Centro', 'cancelado', 122.95, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1386', 'Fábio Centro', 'concluido', 213.86, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4102', 'Gisele Centro', 'concluido', 271.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e2110959c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3321', 'Hugo Centro', 'pendente', 73.21, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e2110959c3');
