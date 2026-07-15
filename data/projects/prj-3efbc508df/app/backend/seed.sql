-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3efbc508df
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9103', 'Ana Colaborador', 'cancelado', 151.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3efbc508df', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2237', 'Bruno Colaborador', 'pendente', 362.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3efbc508df', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4154', 'Carla Colaborador', 'concluido', 381.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3efbc508df', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1888', 'Diego Colaborador', 'ativo', 218.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3efbc508df', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8077', 'Elena Colaborador', 'pendente', 470.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3efbc508df', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4808', 'Fábio Colaborador', 'ativo', 328.08, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3efbc508df', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9351', 'Gisele Colaborador', 'cancelado', 163.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3efbc508df', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7247', 'Hugo Colaborador', 'cancelado', 292.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3efbc508df', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9871', 'Ana Solicitacao', 'cancelado', 168.71, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-15871', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1735', 'Bruno Solicitacao', 'cancelado', 367.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-85735', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2726', 'Carla Solicitacao', 'concluido', 287.26, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-77726', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4535', 'Diego Solicitacao', 'cancelado', 495.35, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-98535', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7749', 'Elena Solicitacao', 'pendente', 207.49, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-69749', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1613', 'Fábio Solicitacao', 'pendente', 16.13, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-00613', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6099', 'Gisele Solicitacao', 'cancelado', 280.99, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-27099', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3451', 'Hugo Solicitacao', 'cancelado', 114.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3efbc508df', 'REF-60451', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2038', 'Ana Aprovacao', 'concluido', 90.38, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3923', 'Bruno Aprovacao', 'cancelado', 509.23, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1758', 'Carla Aprovacao', 'concluido', 487.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2065', 'Diego Aprovacao', 'pendente', 220.65, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1629', 'Elena Aprovacao', 'pendente', 376.29, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1276', 'Fábio Aprovacao', 'ativo', 232.76, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2202', 'Gisele Aprovacao', 'concluido', 492.02, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8005', 'Hugo Aprovacao', 'pendente', 100.05, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3efbc508df');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2855', 'Ana Anexo', 'cancelado', 358.55, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6396', 'Bruno Anexo', 'ativo', 163.96, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9422', 'Carla Anexo', 'concluido', 274.22, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4601', 'Diego Anexo', 'pendente', 356.01, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9077', 'Elena Anexo', 'pendente', 30.77, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3055', 'Fábio Anexo', 'cancelado', 350.55, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2612', 'Gisele Anexo', 'ativo', 406.12, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3efbc508df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7475', 'Hugo Anexo', 'cancelado', 484.75, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3efbc508df');
