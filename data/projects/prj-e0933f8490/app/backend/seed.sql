-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e0933f8490
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1386', 'Ana Nota', 'concluido', 433.86, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2260', 'Bruno Nota', 'ativo', 92.6, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7474', 'Carla Nota', 'concluido', 184.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4155', 'Diego Nota', 'cancelado', 71.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8245', 'Elena Nota', 'pendente', 252.45, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2942', 'Fábio Nota', 'concluido', 89.42, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9946', 'Gisele Nota', 'concluido', 509.46, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3271', 'Hugo Nota', 'cancelado', 262.71, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e0933f8490');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8301', 'Ana Colaborador', 'pendente', 313.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e0933f8490', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1269', 'Bruno Colaborador', 'pendente', 92.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e0933f8490', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6679', 'Carla Colaborador', 'cancelado', 336.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e0933f8490', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9716', 'Diego Colaborador', 'ativo', 237.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e0933f8490', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5291', 'Elena Colaborador', 'cancelado', 492.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e0933f8490', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5207', 'Fábio Colaborador', 'cancelado', 352.07, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e0933f8490', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5263', 'Gisele Colaborador', 'cancelado', 92.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e0933f8490', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5702', 'Hugo Colaborador', 'concluido', 287.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e0933f8490', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6748', 'Ana Valor', 'ativo', 427.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3483', 'Bruno Valor', 'cancelado', 284.83, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2320', 'Carla Valor', 'ativo', 373.2, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6515', 'Diego Valor', 'cancelado', 365.15, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4460', 'Elena Valor', 'ativo', 314.6, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5879', 'Fábio Valor', 'cancelado', 108.79, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7812', 'Gisele Valor', 'ativo', 78.12, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7920', 'Hugo Valor', 'ativo', 59.2, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e0933f8490');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1858', 'Ana Centro', 'concluido', 78.58, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1015', 'Bruno Centro', 'cancelado', 220.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3950', 'Carla Centro', 'concluido', 209.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4230', 'Diego Centro', 'concluido', 342.3, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3799', 'Elena Centro', 'cancelado', 217.99, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8665', 'Fábio Centro', 'pendente', 236.65, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9762', 'Gisele Centro', 'concluido', 337.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e0933f8490');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8155', 'Hugo Centro', 'cancelado', 281.55, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e0933f8490');
