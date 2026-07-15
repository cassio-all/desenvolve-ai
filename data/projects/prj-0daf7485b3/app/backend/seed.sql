-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0daf7485b3
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2497', 'Ana Colaborador', 'pendente', 254.97, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6754', 'Bruno Colaborador', 'concluido', 327.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6823', 'Carla Colaborador', 'cancelado', 398.23, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5437', 'Diego Colaborador', 'pendente', 334.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1230', 'Elena Colaborador', 'concluido', 312.3, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2484', 'Fábio Colaborador', 'ativo', 224.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3169', 'Gisele Colaborador', 'pendente', 441.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7963', 'Hugo Colaborador', 'cancelado', 89.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3573', 'Ana Solicitacao', 'pendente', 505.73, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-49573', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4321', 'Bruno Solicitacao', 'pendente', 233.21, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-22321', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4291', 'Carla Solicitacao', 'cancelado', 82.91, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-57291', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9853', 'Diego Solicitacao', 'pendente', 288.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-27853', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1136', 'Elena Solicitacao', 'ativo', 131.36, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-62136', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8251', 'Fábio Solicitacao', 'cancelado', 152.51, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-64251', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3363', 'Gisele Solicitacao', 'cancelado', 343.63, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-83363', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4973', 'Hugo Solicitacao', 'pendente', 459.73, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-0daf7485b3', 'REF-94973', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4354', 'Ana Aprovacao', 'concluido', 213.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5336', 'Bruno Aprovacao', 'ativo', 223.36, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2538', 'Carla Aprovacao', 'concluido', 115.38, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2634', 'Diego Aprovacao', 'concluido', 356.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5791', 'Elena Aprovacao', 'cancelado', 157.91, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6921', 'Fábio Aprovacao', 'pendente', 49.21, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3592', 'Gisele Aprovacao', 'ativo', 505.92, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1243', 'Hugo Aprovacao', 'cancelado', 72.43, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-0daf7485b3');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3698', 'Ana Anexo', 'concluido', 156.98, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4853', 'Bruno Anexo', 'pendente', 268.53, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4932', 'Carla Anexo', 'ativo', 59.32, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1059', 'Diego Anexo', 'cancelado', 100.59, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1096', 'Elena Anexo', 'ativo', 70.96, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2648', 'Fábio Anexo', 'ativo', 446.48, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4376', 'Gisele Anexo', 'ativo', 33.76, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-0daf7485b3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7187', 'Hugo Anexo', 'cancelado', 151.87, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-0daf7485b3');
