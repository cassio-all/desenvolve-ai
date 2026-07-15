-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b831a816c2
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3513', 'Ana Reembolso', 'pendente', 355.13, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6622', 'Bruno Reembolso', 'concluido', 176.22, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1356', 'Carla Reembolso', 'ativo', 223.56, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1738', 'Diego Reembolso', 'concluido', 257.38, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4555', 'Elena Reembolso', 'cancelado', 145.55, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6454', 'Fábio Reembolso', 'concluido', 384.54, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9569', 'Gisele Reembolso', 'pendente', 405.69, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-b831a816c2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7774', 'Hugo Reembolso', 'concluido', 177.74, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-b831a816c2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3509', 'Ana Colaborador', 'pendente', 315.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b831a816c2', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9668', 'Bruno Colaborador', 'ativo', 156.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b831a816c2', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7391', 'Carla Colaborador', 'cancelado', 433.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b831a816c2', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8715', 'Diego Colaborador', 'cancelado', 427.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b831a816c2', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7507', 'Elena Colaborador', 'cancelado', 185.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b831a816c2', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3326', 'Fábio Colaborador', 'concluido', 453.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b831a816c2', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1531', 'Gisele Colaborador', 'cancelado', 195.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b831a816c2', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2421', 'Hugo Colaborador', 'pendente', 354.21, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b831a816c2', 'hugo.colaborador8@exemplo.local', 'operador');
