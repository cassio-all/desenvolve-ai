-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fabc065de4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8299', 'Ana Colaborador', 'cancelado', 482.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fabc065de4', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6954', 'Bruno Colaborador', 'concluido', 389.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fabc065de4', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4486', 'Carla Colaborador', 'concluido', 24.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fabc065de4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8602', 'Diego Colaborador', 'concluido', 196.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fabc065de4', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6616', 'Elena Colaborador', 'ativo', 316.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fabc065de4', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7205', 'Fábio Colaborador', 'pendente', 312.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fabc065de4', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2235', 'Gisele Colaborador', 'cancelado', 82.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fabc065de4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4892', 'Hugo Colaborador', 'ativo', 498.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fabc065de4', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5331', 'Ana Solicitacao', 'cancelado', 383.31, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-37331', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3691', 'Bruno Solicitacao', 'cancelado', 166.91, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-15691', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3429', 'Carla Solicitacao', 'pendente', 374.29, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-36429', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7468', 'Diego Solicitacao', 'ativo', 194.68, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-18468', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3163', 'Elena Solicitacao', 'cancelado', 101.63, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-09163', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6828', 'Fábio Solicitacao', 'ativo', 448.28, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-43828', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6318', 'Gisele Solicitacao', 'concluido', 223.18, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-21318', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3051', 'Hugo Solicitacao', 'cancelado', 470.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-fabc065de4', 'REF-46051', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5186', 'Ana Aprovacao', 'concluido', 441.86, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6692', 'Bruno Aprovacao', 'ativo', 506.92, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6798', 'Carla Aprovacao', 'concluido', 387.98, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8089', 'Diego Aprovacao', 'pendente', 240.89, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3053', 'Elena Aprovacao', 'pendente', 160.53, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8048', 'Fábio Aprovacao', 'ativo', 190.48, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6595', 'Gisele Aprovacao', 'cancelado', 485.95, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7721', 'Hugo Aprovacao', 'pendente', 267.21, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-fabc065de4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5209', 'Ana Anexo', 'pendente', 122.09, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8892', 'Bruno Anexo', 'ativo', 338.92, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5502', 'Carla Anexo', 'concluido', 385.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2182', 'Diego Anexo', 'concluido', 191.82, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9154', 'Elena Anexo', 'concluido', 411.54, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7281', 'Fábio Anexo', 'pendente', 52.81, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3366', 'Gisele Anexo', 'concluido', 133.66, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-fabc065de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5459', 'Hugo Anexo', 'cancelado', 414.59, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-fabc065de4');
