-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-748d74bbb7
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6514', 'Ana Reembolso', 'concluido', 265.14, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6617', 'Bruno Reembolso', 'pendente', 106.17, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5328', 'Carla Reembolso', 'ativo', 13.28, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2921', 'Diego Reembolso', 'pendente', 339.21, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7954', 'Elena Reembolso', 'concluido', 39.54, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6517', 'Fábio Reembolso', 'pendente', 475.17, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3959', 'Gisele Reembolso', 'cancelado', 449.59, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5475', 'Hugo Reembolso', 'cancelado', 454.75, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-748d74bbb7');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5989', 'Ana Despesa', 'pendente', 309.89, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2880', 'Bruno Despesa', 'ativo', 28.8, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3944', 'Carla Despesa', 'ativo', 479.44, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8939', 'Diego Despesa', 'cancelado', 339.39, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5046', 'Elena Despesa', 'concluido', 30.46, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1186', 'Fábio Despesa', 'concluido', 281.86, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5228', 'Gisele Despesa', 'ativo', 12.28, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-748d74bbb7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2797', 'Hugo Despesa', 'pendente', 187.97, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-748d74bbb7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3157', 'Ana Colaborador', 'pendente', 351.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1706', 'Bruno Colaborador', 'concluido', 507.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2904', 'Carla Colaborador', 'ativo', 39.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4915', 'Diego Colaborador', 'cancelado', 229.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2836', 'Elena Colaborador', 'ativo', 298.36, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4906', 'Fábio Colaborador', 'concluido', 369.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9174', 'Gisele Colaborador', 'concluido', 131.74, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9680', 'Hugo Colaborador', 'ativo', 466.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-748d74bbb7', 'hugo.colaborador8@exemplo.local', 'admin');
