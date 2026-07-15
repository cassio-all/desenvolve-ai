-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fc210729c5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4115', 'Ana Nota', 'cancelado', 161.15, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3234', 'Bruno Nota', 'concluido', 152.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2738', 'Carla Nota', 'concluido', 377.38, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9951', 'Diego Nota', 'cancelado', 139.51, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3839', 'Elena Nota', 'cancelado', 448.39, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2684', 'Fábio Nota', 'ativo', 356.84, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5299', 'Gisele Nota', 'cancelado', 112.99, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5737', 'Hugo Nota', 'pendente', 307.37, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-fc210729c5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9819', 'Ana Colaborador', 'cancelado', 148.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fc210729c5', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6003', 'Bruno Colaborador', 'cancelado', 370.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fc210729c5', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2199', 'Carla Colaborador', 'cancelado', 481.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fc210729c5', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1996', 'Diego Colaborador', 'ativo', 279.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fc210729c5', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4962', 'Elena Colaborador', 'concluido', 209.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fc210729c5', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7330', 'Fábio Colaborador', 'concluido', 243.3, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fc210729c5', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7645', 'Gisele Colaborador', 'pendente', 436.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fc210729c5', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7843', 'Hugo Colaborador', 'cancelado', 28.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fc210729c5', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2352', 'Ana Valor', 'ativo', 443.52, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1671', 'Bruno Valor', 'cancelado', 486.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4280', 'Carla Valor', 'ativo', 432.8, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3584', 'Diego Valor', 'ativo', 85.84, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3785', 'Elena Valor', 'pendente', 47.85, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8891', 'Fábio Valor', 'cancelado', 298.91, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4834', 'Gisele Valor', 'concluido', 128.34, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2717', 'Hugo Valor', 'pendente', 267.17, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-fc210729c5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3387', 'Ana Centro', 'cancelado', 53.87, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3301', 'Bruno Centro', 'pendente', 203.01, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2467', 'Carla Centro', 'cancelado', 34.67, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9488', 'Diego Centro', 'ativo', 444.88, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6809', 'Elena Centro', 'pendente', 348.09, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1019', 'Fábio Centro', 'cancelado', 210.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1666', 'Gisele Centro', 'concluido', 86.66, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-fc210729c5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8588', 'Hugo Centro', 'ativo', 435.88, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-fc210729c5');
