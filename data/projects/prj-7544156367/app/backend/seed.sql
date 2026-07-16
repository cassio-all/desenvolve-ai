-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7544156367
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1608', 'Ana Reembolso', 'ativo', 116.08, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2195', 'Bruno Reembolso', 'cancelado', 341.95, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7054', 'Carla Reembolso', 'concluido', 350.54, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4853', 'Diego Reembolso', 'pendente', 48.53, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2755', 'Elena Reembolso', 'cancelado', 277.55, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5354', 'Fábio Reembolso', 'concluido', 393.54, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4017', 'Gisele Reembolso', 'pendente', 230.17, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-2030', 'Hugo Reembolso', 'concluido', 450.3, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7544156367');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3845', 'Ana Despesa', 'pendente', 138.45, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1604', 'Bruno Despesa', 'ativo', 236.04, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-5894', 'Carla Despesa', 'concluido', 118.94, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2549', 'Diego Despesa', 'pendente', 435.49, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6952', 'Elena Despesa', 'ativo', 379.52, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8782', 'Fábio Despesa', 'concluido', 287.82, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8693', 'Gisele Despesa', 'pendente', 506.93, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1982', 'Hugo Despesa', 'concluido', 179.82, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7544156367');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5570', 'Ana Colaborador', 'concluido', 75.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7544156367', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6622', 'Bruno Colaborador', 'concluido', 96.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7544156367', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8458', 'Carla Colaborador', 'concluido', 424.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7544156367', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2254', 'Diego Colaborador', 'concluido', 102.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7544156367', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3855', 'Elena Colaborador', 'cancelado', 98.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7544156367', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3309', 'Fábio Colaborador', 'pendente', 213.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7544156367', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5952', 'Gisele Colaborador', 'ativo', 239.52, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7544156367', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8883', 'Hugo Colaborador', 'cancelado', 178.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7544156367', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2592', 'Ana Centro', 'ativo', 225.92, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2541', 'Bruno Centro', 'pendente', 335.41, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4827', 'Carla Centro', 'cancelado', 358.27, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4214', 'Diego Centro', 'concluido', 172.14, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5387', 'Elena Centro', 'cancelado', 363.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3788', 'Fábio Centro', 'ativo', 217.88, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3703', 'Gisele Centro', 'cancelado', 347.03, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7544156367');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7229', 'Hugo Centro', 'pendente', 492.29, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7544156367');
