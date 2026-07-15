-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e7b041c442
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2647', 'Ana Colaborador', 'cancelado', 26.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e7b041c442', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5058', 'Bruno Colaborador', 'concluido', 300.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e7b041c442', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7891', 'Carla Colaborador', 'cancelado', 418.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e7b041c442', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3710', 'Diego Colaborador', 'concluido', 187.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e7b041c442', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9471', 'Elena Colaborador', 'cancelado', 324.71, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e7b041c442', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9202', 'Fábio Colaborador', 'concluido', 32.02, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e7b041c442', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1731', 'Gisele Colaborador', 'cancelado', 147.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e7b041c442', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9439', 'Hugo Colaborador', 'cancelado', 374.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e7b041c442', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3970', 'Ana Solicitacao', 'concluido', 119.7, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-60970', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4468', 'Bruno Solicitacao', 'ativo', 384.68, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-37468', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7996', 'Carla Solicitacao', 'ativo', 509.96, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-49996', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7754', 'Diego Solicitacao', 'concluido', 237.54, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-22754', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5205', 'Elena Solicitacao', 'pendente', 392.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-88205', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4253', 'Fábio Solicitacao', 'pendente', 432.53, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-42253', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4467', 'Gisele Solicitacao', 'cancelado', 384.67, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-37467', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9823', 'Hugo Solicitacao', 'cancelado', 68.23, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e7b041c442', 'REF-05823', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1344', 'Ana Aprovacao', 'ativo', 153.44, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9223', 'Bruno Aprovacao', 'cancelado', 462.23, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9084', 'Carla Aprovacao', 'ativo', 80.84, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8984', 'Diego Aprovacao', 'ativo', 399.84, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3338', 'Elena Aprovacao', 'concluido', 153.38, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5721', 'Fábio Aprovacao', 'pendente', 377.21, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9500', 'Gisele Aprovacao', 'ativo', 485.0, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9954', 'Hugo Aprovacao', 'concluido', 149.54, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e7b041c442');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5697', 'Ana Anexo', 'pendente', 26.97, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2028', 'Bruno Anexo', 'ativo', 300.28, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2519', 'Carla Anexo', 'cancelado', 145.19, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7239', 'Diego Anexo', 'cancelado', 462.39, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5919', 'Elena Anexo', 'cancelado', 179.19, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7770', 'Fábio Anexo', 'concluido', 127.7, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2138', 'Gisele Anexo', 'concluido', 271.38, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e7b041c442');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8050', 'Hugo Anexo', 'concluido', 450.5, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e7b041c442');
