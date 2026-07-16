-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4e2cbe16bd
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2828', 'Ana Nota', 'ativo', 398.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7368', 'Bruno Nota', 'ativo', 103.68, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9398', 'Carla Nota', 'concluido', 283.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7211', 'Diego Nota', 'cancelado', 162.11, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2412', 'Elena Nota', 'ativo', 494.12, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8752', 'Fábio Nota', 'ativo', 117.52, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7097', 'Gisele Nota', 'pendente', 400.97, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5635', 'Hugo Nota', 'cancelado', 446.35, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2672', 'Ana Colaborador', 'ativo', 96.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8732', 'Bruno Colaborador', 'ativo', 337.32, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8199', 'Carla Colaborador', 'cancelado', 21.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6389', 'Diego Colaborador', 'pendente', 83.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3439', 'Elena Colaborador', 'cancelado', 284.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4895', 'Fábio Colaborador', 'cancelado', 308.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1254', 'Gisele Colaborador', 'concluido', 372.54, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6454', 'Hugo Colaborador', 'concluido', 434.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4e2cbe16bd', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2748', 'Ana Valor', 'ativo', 397.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8540', 'Bruno Valor', 'ativo', 475.4, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2875', 'Carla Valor', 'cancelado', 428.75, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8498', 'Diego Valor', 'concluido', 244.98, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1252', 'Elena Valor', 'ativo', 122.52, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7739', 'Fábio Valor', 'cancelado', 457.39, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9651', 'Gisele Valor', 'cancelado', 96.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3160', 'Hugo Valor', 'ativo', 271.6, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5310', 'Ana Centro', 'concluido', 243.1, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3732', 'Bruno Centro', 'ativo', 317.32, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7650', 'Carla Centro', 'concluido', 156.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8503', 'Diego Centro', 'cancelado', 175.03, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9748', 'Elena Centro', 'ativo', 57.48, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3048', 'Fábio Centro', 'ativo', 60.48, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6126', 'Gisele Centro', 'concluido', 141.26, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6982', 'Hugo Centro', 'concluido', 159.82, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4e2cbe16bd');
