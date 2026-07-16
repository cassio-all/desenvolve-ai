-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-902f6c9f59
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9622', 'Ana Reembolso', 'concluido', 506.22, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4954', 'Bruno Reembolso', 'concluido', 129.54, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5675', 'Carla Reembolso', 'cancelado', 506.75, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7831', 'Diego Reembolso', 'cancelado', 68.31, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7474', 'Elena Reembolso', 'concluido', 404.74, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3380', 'Fábio Reembolso', 'ativo', 83.8, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6156', 'Gisele Reembolso', 'ativo', 271.56, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5032', 'Hugo Reembolso', 'ativo', 30.32, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-902f6c9f59');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1287', 'Ana Despesa', 'cancelado', 172.87, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7888', 'Bruno Despesa', 'ativo', 408.88, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3639', 'Carla Despesa', 'cancelado', 106.39, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3729', 'Diego Despesa', 'pendente', 437.29, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7238', 'Elena Despesa', 'concluido', 22.38, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7073', 'Fábio Despesa', 'pendente', 170.73, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3240', 'Gisele Despesa', 'ativo', 132.4, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-902f6c9f59');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5871', 'Hugo Despesa', 'cancelado', 98.71, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-902f6c9f59');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3769', 'Ana Colaborador', 'pendente', 247.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4512', 'Bruno Colaborador', 'ativo', 45.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5827', 'Carla Colaborador', 'cancelado', 248.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6724', 'Diego Colaborador', 'ativo', 357.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3297', 'Elena Colaborador', 'pendente', 262.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9989', 'Fábio Colaborador', 'pendente', 39.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4963', 'Gisele Colaborador', 'cancelado', 49.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8704', 'Hugo Colaborador', 'ativo', 87.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-902f6c9f59', 'hugo.colaborador8@exemplo.local', 'admin');
