-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-87fd780973
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3321', 'Ana Reembolso', 'pendente', 503.21, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4621', 'Bruno Reembolso', 'pendente', 296.21, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5374', 'Carla Reembolso', 'concluido', 113.74, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7351', 'Diego Reembolso', 'cancelado', 43.51, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9839', 'Elena Reembolso', 'cancelado', 478.39, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2294', 'Fábio Reembolso', 'concluido', 442.94, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4631', 'Gisele Reembolso', 'cancelado', 126.31, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9518', 'Hugo Reembolso', 'concluido', 125.18, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-87fd780973');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8088', 'Ana Despesa', 'ativo', 250.88, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2963', 'Bruno Despesa', 'cancelado', 429.63, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4355', 'Carla Despesa', 'cancelado', 433.55, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5061', 'Diego Despesa', 'pendente', 80.61, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8572', 'Elena Despesa', 'ativo', 285.72, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7136', 'Fábio Despesa', 'ativo', 21.36, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5729', 'Gisele Despesa', 'pendente', 257.29, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-87fd780973');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8880', 'Hugo Despesa', 'ativo', 208.8, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-87fd780973');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2331', 'Ana Colaborador', 'cancelado', 303.31, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-87fd780973', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8814', 'Bruno Colaborador', 'concluido', 148.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-87fd780973', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1159', 'Carla Colaborador', 'cancelado', 351.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-87fd780973', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5645', 'Diego Colaborador', 'pendente', 436.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-87fd780973', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7016', 'Elena Colaborador', 'ativo', 250.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-87fd780973', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4954', 'Fábio Colaborador', 'concluido', 69.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-87fd780973', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3287', 'Gisele Colaborador', 'cancelado', 22.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-87fd780973', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7551', 'Hugo Colaborador', 'cancelado', 505.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-87fd780973', 'hugo.colaborador8@exemplo.local', 'usuario');
