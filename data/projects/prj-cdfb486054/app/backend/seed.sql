-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cdfb486054
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3136', 'Ana Reembolso', 'ativo', 341.36, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2400', 'Bruno Reembolso', 'ativo', 224.0, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6733', 'Carla Reembolso', 'pendente', 127.33, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2689', 'Diego Reembolso', 'pendente', 356.89, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6032', 'Elena Reembolso', 'ativo', 290.32, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8720', 'Fábio Reembolso', 'ativo', 17.2, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6939', 'Gisele Reembolso', 'cancelado', 329.39, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6975', 'Hugo Reembolso', 'cancelado', 439.75, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-cdfb486054');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1563', 'Ana Despesa', 'cancelado', 225.63, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1936', 'Bruno Despesa', 'ativo', 259.36, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3522', 'Carla Despesa', 'concluido', 425.22, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5942', 'Diego Despesa', 'concluido', 459.42, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9385', 'Elena Despesa', 'pendente', 463.85, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3878', 'Fábio Despesa', 'concluido', 258.78, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2698', 'Gisele Despesa', 'concluido', 186.98, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-cdfb486054');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7469', 'Hugo Despesa', 'pendente', 304.69, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-cdfb486054');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4471', 'Ana Colaborador', 'cancelado', 204.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cdfb486054', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4553', 'Bruno Colaborador', 'pendente', 415.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cdfb486054', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5413', 'Carla Colaborador', 'pendente', 134.13, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cdfb486054', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4659', 'Diego Colaborador', 'cancelado', 446.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cdfb486054', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7249', 'Elena Colaborador', 'pendente', 382.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cdfb486054', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6295', 'Fábio Colaborador', 'cancelado', 422.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cdfb486054', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1723', 'Gisele Colaborador', 'cancelado', 497.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cdfb486054', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6775', 'Hugo Colaborador', 'cancelado', 407.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cdfb486054', 'hugo.colaborador8@exemplo.local', 'usuario');
