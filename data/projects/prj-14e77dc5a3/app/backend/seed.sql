-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-14e77dc5a3
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9450', 'Ana Reembolso', 'concluido', 314.5, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7660', 'Bruno Reembolso', 'ativo', 96.6, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7282', 'Carla Reembolso', 'concluido', 302.82, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2226', 'Diego Reembolso', 'concluido', 302.26, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6056', 'Elena Reembolso', 'ativo', 190.56, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5717', 'Fábio Reembolso', 'pendente', 357.17, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5244', 'Gisele Reembolso', 'ativo', 52.44, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1731', 'Hugo Reembolso', 'cancelado', 447.31, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-14e77dc5a3');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7051', 'Ana Despesa', 'cancelado', 170.51, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3623', 'Bruno Despesa', 'cancelado', 36.23, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6915', 'Carla Despesa', 'cancelado', 19.15, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8187', 'Diego Despesa', 'cancelado', 151.87, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4710', 'Elena Despesa', 'concluido', 187.1, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9419', 'Fábio Despesa', 'cancelado', 224.19, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8377', 'Gisele Despesa', 'pendente', 293.77, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2722', 'Hugo Despesa', 'concluido', 277.22, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-14e77dc5a3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1972', 'Ana Colaborador', 'ativo', 279.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5761', 'Bruno Colaborador', 'pendente', 247.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1725', 'Carla Colaborador', 'pendente', 77.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1037', 'Diego Colaborador', 'pendente', 180.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4050', 'Elena Colaborador', 'concluido', 50.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1485', 'Fábio Colaborador', 'pendente', 324.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7950', 'Gisele Colaborador', 'concluido', 349.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9258', 'Hugo Colaborador', 'concluido', 252.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-14e77dc5a3', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9383', 'Ana Centro', 'cancelado', 183.83, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5908', 'Bruno Centro', 'ativo', 499.08, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3927', 'Carla Centro', 'cancelado', 409.27, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6189', 'Diego Centro', 'pendente', 171.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2686', 'Elena Centro', 'concluido', 46.86, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9519', 'Fábio Centro', 'cancelado', 205.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1099', 'Gisele Centro', 'cancelado', 200.99, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3543', 'Hugo Centro', 'cancelado', 95.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-14e77dc5a3');
