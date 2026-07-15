-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-66c71967ab
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1718', 'Ana Reembolso', 'concluido', 207.18, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7551', 'Bruno Reembolso', 'cancelado', 365.51, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3600', 'Carla Reembolso', 'ativo', 466.0, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4274', 'Diego Reembolso', 'concluido', 102.74, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4990', 'Elena Reembolso', 'concluido', 409.9, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3258', 'Fábio Reembolso', 'concluido', 152.58, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3705', 'Gisele Reembolso', 'pendente', 327.05, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1448', 'Hugo Reembolso', 'ativo', 324.48, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-66c71967ab');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7549', 'Ana Despesa', 'pendente', 235.49, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7263', 'Bruno Despesa', 'cancelado', 502.63, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6106', 'Carla Despesa', 'concluido', 231.06, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9286', 'Diego Despesa', 'concluido', 52.86, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2210', 'Elena Despesa', 'concluido', 312.1, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4656', 'Fábio Despesa', 'ativo', 506.56, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5170', 'Gisele Despesa', 'concluido', 261.7, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9992', 'Hugo Despesa', 'ativo', 139.92, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-66c71967ab');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8410', 'Ana Colaborador', 'concluido', 224.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-66c71967ab', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5389', 'Bruno Colaborador', 'pendente', 153.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-66c71967ab', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3095', 'Carla Colaborador', 'cancelado', 160.95, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-66c71967ab', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4641', 'Diego Colaborador', 'pendente', 416.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-66c71967ab', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5810', 'Elena Colaborador', 'concluido', 138.1, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-66c71967ab', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1755', 'Fábio Colaborador', 'cancelado', 97.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-66c71967ab', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8937', 'Gisele Colaborador', 'pendente', 79.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-66c71967ab', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2671', 'Hugo Colaborador', 'cancelado', 396.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-66c71967ab', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8207', 'Ana Centro', 'cancelado', 452.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4833', 'Bruno Centro', 'pendente', 468.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4641', 'Carla Centro', 'pendente', 496.41, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2153', 'Diego Centro', 'pendente', 51.53, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1413', 'Elena Centro', 'pendente', 114.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7351', 'Fábio Centro', 'cancelado', 263.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5041', 'Gisele Centro', 'pendente', 410.41, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-66c71967ab');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1040', 'Hugo Centro', 'ativo', 260.4, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-66c71967ab');
