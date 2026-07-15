-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1fe93430e9
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4426', 'Ana Reembolso', 'concluido', 14.26, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1314', 'Bruno Reembolso', 'concluido', 63.14, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6765', 'Carla Reembolso', 'pendente', 207.65, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5682', 'Diego Reembolso', 'concluido', 126.82, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8739', 'Elena Reembolso', 'cancelado', 47.39, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9492', 'Fábio Reembolso', 'ativo', 374.92, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3946', 'Gisele Reembolso', 'concluido', 129.46, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7650', 'Hugo Reembolso', 'concluido', 36.5, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1fe93430e9');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1076', 'Ana Despesa', 'ativo', 480.76, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3156', 'Bruno Despesa', 'ativo', 331.56, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2094', 'Carla Despesa', 'concluido', 420.94, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4036', 'Diego Despesa', 'ativo', 230.36, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4855', 'Elena Despesa', 'cancelado', 508.55, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5093', 'Fábio Despesa', 'pendente', 210.93, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4363', 'Gisele Despesa', 'cancelado', 243.63, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1fe93430e9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7741', 'Hugo Despesa', 'pendente', 367.41, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1fe93430e9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1364', 'Ana Colaborador', 'ativo', 213.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1082', 'Bruno Colaborador', 'concluido', 350.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9470', 'Carla Colaborador', 'concluido', 404.7, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3780', 'Diego Colaborador', 'ativo', 367.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4041', 'Elena Colaborador', 'pendente', 450.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4635', 'Fábio Colaborador', 'cancelado', 56.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7242', 'Gisele Colaborador', 'concluido', 212.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1960', 'Hugo Colaborador', 'ativo', 449.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1fe93430e9', 'hugo.colaborador8@exemplo.local', 'admin');
