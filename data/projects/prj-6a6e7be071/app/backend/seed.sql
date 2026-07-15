-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6a6e7be071
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8193', 'Ana Reembolso', 'pendente', 111.93, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1285', 'Bruno Reembolso', 'pendente', 222.85, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9248', 'Carla Reembolso', 'ativo', 92.48, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6277', 'Diego Reembolso', 'pendente', 212.77, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4568', 'Elena Reembolso', 'ativo', 95.68, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8731', 'Fábio Reembolso', 'cancelado', 437.31, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7653', 'Gisele Reembolso', 'pendente', 276.53, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8455', 'Hugo Reembolso', 'cancelado', 174.55, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-6a6e7be071');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5928', 'Ana Despesa', 'ativo', 449.28, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6468', 'Bruno Despesa', 'ativo', 34.68, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-5627', 'Carla Despesa', 'cancelado', 156.27, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9817', 'Diego Despesa', 'pendente', 468.17, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1940', 'Elena Despesa', 'ativo', 199.4, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9342', 'Fábio Despesa', 'concluido', 43.42, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6372', 'Gisele Despesa', 'ativo', 393.72, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9256', 'Hugo Despesa', 'ativo', 452.56, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-6a6e7be071');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1564', 'Ana Colaborador', 'ativo', 185.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3381', 'Bruno Colaborador', 'pendente', 123.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4954', 'Carla Colaborador', 'concluido', 439.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8948', 'Diego Colaborador', 'ativo', 429.48, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1483', 'Elena Colaborador', 'cancelado', 44.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6099', 'Fábio Colaborador', 'cancelado', 190.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3507', 'Gisele Colaborador', 'cancelado', 415.07, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3565', 'Hugo Colaborador', 'pendente', 155.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6a6e7be071', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1950', 'Ana Centro', 'concluido', 179.5, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2600', 'Bruno Centro', 'ativo', 356.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9121', 'Carla Centro', 'pendente', 461.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7160', 'Diego Centro', 'ativo', 381.6, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9166', 'Elena Centro', 'concluido', 341.66, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3579', 'Fábio Centro', 'cancelado', 315.79, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3320', 'Gisele Centro', 'ativo', 53.2, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6a6e7be071');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6227', 'Hugo Centro', 'cancelado', 242.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6a6e7be071');
