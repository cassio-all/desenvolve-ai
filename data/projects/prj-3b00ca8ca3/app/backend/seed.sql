-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3b00ca8ca3
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6507', 'Ana Colaborador', 'cancelado', 95.07, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8469', 'Bruno Colaborador', 'pendente', 204.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1274', 'Carla Colaborador', 'concluido', 152.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4140', 'Diego Colaborador', 'ativo', 421.4, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5738', 'Elena Colaborador', 'concluido', 197.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1005', 'Fábio Colaborador', 'pendente', 140.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6290', 'Gisele Colaborador', 'concluido', 252.9, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5713', 'Hugo Colaborador', 'pendente', 147.13, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2949', 'Ana Solicitacao', 'pendente', 269.49, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-75949', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7283', 'Bruno Solicitacao', 'cancelado', 262.83, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-25283', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7512', 'Carla Solicitacao', 'ativo', 365.12, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-35512', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8031', 'Diego Solicitacao', 'cancelado', 240.31, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-23031', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2801', 'Elena Solicitacao', 'pendente', 168.01, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-15801', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6541', 'Fábio Solicitacao', 'pendente', 355.41, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-34541', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3278', 'Gisele Solicitacao', 'concluido', 502.78, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-99278', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8246', 'Hugo Solicitacao', 'concluido', 362.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3b00ca8ca3', 'REF-85246', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1868', 'Ana Aprovacao', 'ativo', 78.68, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1779', 'Bruno Aprovacao', 'cancelado', 57.79, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1406', 'Carla Aprovacao', 'concluido', 144.06, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5962', 'Diego Aprovacao', 'concluido', 179.62, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7562', 'Elena Aprovacao', 'concluido', 15.62, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8576', 'Fábio Aprovacao', 'ativo', 495.76, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9275', 'Gisele Aprovacao', 'cancelado', 312.75, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8528', 'Hugo Aprovacao', 'ativo', 105.28, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4703', 'Ana Anexo', 'cancelado', 227.03, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6801', 'Bruno Anexo', 'pendente', 438.01, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3254', 'Carla Anexo', 'concluido', 162.54, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5146', 'Diego Anexo', 'concluido', 241.46, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9841', 'Elena Anexo', 'pendente', 68.41, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9332', 'Fábio Anexo', 'ativo', 273.32, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1167', 'Gisele Anexo', 'cancelado', 351.67, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8962', 'Hugo Anexo', 'concluido', 139.62, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3b00ca8ca3');
