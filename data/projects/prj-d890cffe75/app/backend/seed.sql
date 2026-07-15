-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d890cffe75
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5552', 'Ana Colaborador', 'ativo', 375.52, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d890cffe75', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4818', 'Bruno Colaborador', 'concluido', 178.18, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d890cffe75', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9000', 'Carla Colaborador', 'ativo', 400.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d890cffe75', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4085', 'Diego Colaborador', 'pendente', 360.85, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d890cffe75', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7364', 'Elena Colaborador', 'ativo', 143.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d890cffe75', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7748', 'Fábio Colaborador', 'ativo', 217.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d890cffe75', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1696', 'Gisele Colaborador', 'ativo', 176.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d890cffe75', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8628', 'Hugo Colaborador', 'ativo', 446.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d890cffe75', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6287', 'Ana Solicitacao', 'cancelado', 152.87, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-14287', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4035', 'Bruno Solicitacao', 'cancelado', 390.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-88035', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3464', 'Carla Solicitacao', 'ativo', 304.64, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-29464', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4567', 'Diego Solicitacao', 'cancelado', 245.67, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-23567', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2632', 'Elena Solicitacao', 'ativo', 376.32, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-86632', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4306', 'Fábio Solicitacao', 'concluido', 233.06, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-72306', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1682', 'Gisele Solicitacao', 'concluido', 346.82, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-33682', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5907', 'Hugo Solicitacao', 'cancelado', 289.07, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d890cffe75', 'REF-27907', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5389', 'Ana Aprovacao', 'pendente', 423.89, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4440', 'Bruno Aprovacao', 'ativo', 384.4, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2203', 'Carla Aprovacao', 'cancelado', 162.03, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9373', 'Diego Aprovacao', 'pendente', 433.73, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4279', 'Elena Aprovacao', 'cancelado', 432.79, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6466', 'Fábio Aprovacao', 'concluido', 94.66, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1852', 'Gisele Aprovacao', 'ativo', 328.52, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1472', 'Hugo Aprovacao', 'ativo', 184.72, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d890cffe75');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3936', 'Ana Anexo', 'ativo', 39.36, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5778', 'Bruno Anexo', 'concluido', 337.78, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8121', 'Carla Anexo', 'pendente', 51.21, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7167', 'Diego Anexo', 'cancelado', 91.67, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8921', 'Elena Anexo', 'pendente', 299.21, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7315', 'Fábio Anexo', 'cancelado', 83.15, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5383', 'Gisele Anexo', 'cancelado', 203.83, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d890cffe75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7094', 'Hugo Anexo', 'concluido', 270.94, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d890cffe75');
