-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1a2ba21036
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5871', 'Ana Reembolso', 'cancelado', 248.71, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8356', 'Bruno Reembolso', 'ativo', 363.56, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6836', 'Carla Reembolso', 'ativo', 248.36, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3915', 'Diego Reembolso', 'cancelado', 99.15, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9729', 'Elena Reembolso', 'pendente', 277.29, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2760', 'Fábio Reembolso', 'ativo', 457.6, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3185', 'Gisele Reembolso', 'pendente', 71.85, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9102', 'Hugo Reembolso', 'concluido', 51.02, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1a2ba21036');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1882', 'Ana Despesa', 'concluido', 78.82, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9190', 'Bruno Despesa', 'concluido', 261.9, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8910', 'Carla Despesa', 'concluido', 309.1, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6404', 'Diego Despesa', 'ativo', 284.04, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4527', 'Elena Despesa', 'cancelado', 225.27, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4710', 'Fábio Despesa', 'concluido', 497.1, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8931', 'Gisele Despesa', 'cancelado', 149.31, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1a2ba21036');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9698', 'Hugo Despesa', 'concluido', 446.98, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1a2ba21036');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9694', 'Ana Colaborador', 'concluido', 346.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3484', 'Bruno Colaborador', 'ativo', 224.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3876', 'Carla Colaborador', 'ativo', 348.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5210', 'Diego Colaborador', 'concluido', 202.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9934', 'Elena Colaborador', 'concluido', 459.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7681', 'Fábio Colaborador', 'pendente', 346.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8323', 'Gisele Colaborador', 'cancelado', 493.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6464', 'Hugo Colaborador', 'ativo', 194.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1a2ba21036', 'hugo.colaborador8@exemplo.local', 'admin');
