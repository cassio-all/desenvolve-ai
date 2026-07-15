-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-69eaa911e0
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7367', 'Ana Colaborador', 'cancelado', 13.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4582', 'Bruno Colaborador', 'concluido', 415.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1623', 'Carla Colaborador', 'cancelado', 506.23, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2457', 'Diego Colaborador', 'pendente', 434.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7771', 'Elena Colaborador', 'cancelado', 27.71, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5638', 'Fábio Colaborador', 'concluido', 476.38, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6905', 'Gisele Colaborador', 'pendente', 489.05, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5708', 'Hugo Colaborador', 'ativo', 177.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1982', 'Ana Solicitacao', 'concluido', 359.82, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-84982', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7544', 'Bruno Solicitacao', 'ativo', 95.44, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-08544', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3801', 'Carla Solicitacao', 'pendente', 478.01, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-96801', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3412', 'Diego Solicitacao', 'ativo', 164.12, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-65412', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4062', 'Elena Solicitacao', 'concluido', 200.62, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-19062', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5771', 'Fábio Solicitacao', 'cancelado', 447.71, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-93771', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7247', 'Gisele Solicitacao', 'cancelado', 472.47, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-46247', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8778', 'Hugo Solicitacao', 'concluido', 267.78, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-69eaa911e0', 'REF-75778', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9095', 'Ana Aprovacao', 'cancelado', 70.95, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8116', 'Bruno Aprovacao', 'ativo', 361.16, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9157', 'Carla Aprovacao', 'pendente', 151.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7385', 'Diego Aprovacao', 'pendente', 233.85, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3261', 'Elena Aprovacao', 'pendente', 122.61, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2377', 'Fábio Aprovacao', 'pendente', 23.77, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6102', 'Gisele Aprovacao', 'concluido', 391.02, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6544', 'Hugo Aprovacao', 'ativo', 455.44, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-69eaa911e0');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5651', 'Ana Anexo', 'cancelado', 476.51, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1850', 'Bruno Anexo', 'concluido', 208.5, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4697', 'Carla Anexo', 'pendente', 166.97, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7094', 'Diego Anexo', 'concluido', 340.94, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5708', 'Elena Anexo', 'ativo', 327.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5826', 'Fábio Anexo', 'concluido', 58.26, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9061', 'Gisele Anexo', 'pendente', 140.61, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-69eaa911e0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8393', 'Hugo Anexo', 'pendente', 103.93, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-69eaa911e0');
