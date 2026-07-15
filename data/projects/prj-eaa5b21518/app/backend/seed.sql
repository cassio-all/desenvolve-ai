-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-eaa5b21518
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8638', 'Ana Colaborador', 'concluido', 456.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1978', 'Bruno Colaborador', 'concluido', 389.78, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4049', 'Carla Colaborador', 'pendente', 430.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9095', 'Diego Colaborador', 'cancelado', 210.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8797', 'Elena Colaborador', 'pendente', 117.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9112', 'Fábio Colaborador', 'ativo', 501.12, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7883', 'Gisele Colaborador', 'cancelado', 348.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7466', 'Hugo Colaborador', 'concluido', 404.66, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7358', 'Ana Solicitacao', 'concluido', 143.58, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-63358', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7695', 'Bruno Solicitacao', 'cancelado', 396.95, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-88695', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2511', 'Carla Solicitacao', 'cancelado', 265.11, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-75511', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8105', 'Diego Solicitacao', 'pendente', 221.05, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-21105', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7013', 'Elena Solicitacao', 'pendente', 340.13, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-33013', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8074', 'Fábio Solicitacao', 'concluido', 290.74, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-78074', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4507', 'Gisele Solicitacao', 'cancelado', 135.07, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-12507', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2215', 'Hugo Solicitacao', 'cancelado', 222.15, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-eaa5b21518', 'REF-71215', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2790', 'Ana Aprovacao', 'concluido', 27.9, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5059', 'Bruno Aprovacao', 'cancelado', 240.59, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3839', 'Carla Aprovacao', 'cancelado', 368.39, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2495', 'Diego Aprovacao', 'cancelado', 244.95, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5515', 'Elena Aprovacao', 'cancelado', 115.15, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6757', 'Fábio Aprovacao', 'pendente', 327.57, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8335', 'Gisele Aprovacao', 'cancelado', 183.35, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4263', 'Hugo Aprovacao', 'cancelado', 392.63, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-eaa5b21518');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6577', 'Ana Anexo', 'pendente', 215.77, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2356', 'Bruno Anexo', 'ativo', 333.56, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3823', 'Carla Anexo', 'cancelado', 318.23, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3830', 'Diego Anexo', 'concluido', 208.3, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5194', 'Elena Anexo', 'concluido', 341.94, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4073', 'Fábio Anexo', 'pendente', 100.73, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7509', 'Gisele Anexo', 'pendente', 215.09, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-eaa5b21518');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3883', 'Hugo Anexo', 'cancelado', 138.83, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-eaa5b21518');
