-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-484c110a72
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4327', 'Ana Colaborador', 'cancelado', 273.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-484c110a72', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2569', 'Bruno Colaborador', 'pendente', 505.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-484c110a72', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8858', 'Carla Colaborador', 'concluido', 498.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-484c110a72', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3216', 'Diego Colaborador', 'ativo', 382.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-484c110a72', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2859', 'Elena Colaborador', 'cancelado', 238.59, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-484c110a72', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4150', 'Fábio Colaborador', 'concluido', 201.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-484c110a72', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5233', 'Gisele Colaborador', 'pendente', 32.33, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-484c110a72', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6054', 'Hugo Colaborador', 'concluido', 190.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-484c110a72', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2340', 'Ana Solicitacao', 'ativo', 453.4, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-94340', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4597', 'Bruno Solicitacao', 'pendente', 325.97, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-31597', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6831', 'Carla Solicitacao', 'cancelado', 508.31, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-99831', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4558', 'Diego Solicitacao', 'concluido', 485.58, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-97558', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6341', 'Elena Solicitacao', 'pendente', 83.41, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-57341', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9812', 'Fábio Solicitacao', 'ativo', 428.12, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-91812', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6793', 'Gisele Solicitacao', 'pendente', 197.93, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-68793', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8511', 'Hugo Solicitacao', 'cancelado', 95.11, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-484c110a72', 'REF-58511', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8238', 'Ana Aprovacao', 'concluido', 262.38, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1521', 'Bruno Aprovacao', 'pendente', 125.21, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2504', 'Carla Aprovacao', 'ativo', 55.04, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4667', 'Diego Aprovacao', 'cancelado', 266.67, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5477', 'Elena Aprovacao', 'pendente', 24.77, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4050', 'Fábio Aprovacao', 'concluido', 370.5, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1867', 'Gisele Aprovacao', 'cancelado', 498.67, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6961', 'Hugo Aprovacao', 'pendente', 269.61, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-484c110a72');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9917', 'Ana Anexo', 'pendente', 309.17, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4489', 'Bruno Anexo', 'pendente', 94.89, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6171', 'Carla Anexo', 'cancelado', 121.71, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5342', 'Diego Anexo', 'concluido', 53.42, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1682', 'Elena Anexo', 'concluido', 156.82, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4605', 'Fábio Anexo', 'pendente', 206.05, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1896', 'Gisele Anexo', 'ativo', 18.96, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-484c110a72');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6650', 'Hugo Anexo', 'concluido', 196.5, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-484c110a72');
