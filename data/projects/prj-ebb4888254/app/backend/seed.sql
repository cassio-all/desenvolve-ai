-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ebb4888254
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7772', 'Ana Colaborador', 'ativo', 227.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ebb4888254', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8989', 'Bruno Colaborador', 'pendente', 229.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ebb4888254', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5263', 'Carla Colaborador', 'cancelado', 322.63, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ebb4888254', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1760', 'Diego Colaborador', 'ativo', 387.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ebb4888254', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5117', 'Elena Colaborador', 'pendente', 151.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ebb4888254', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6094', 'Fábio Colaborador', 'concluido', 170.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ebb4888254', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8412', 'Gisele Colaborador', 'ativo', 214.12, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ebb4888254', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2650', 'Hugo Colaborador', 'concluido', 346.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ebb4888254', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9955', 'Ana Solicitacao', 'cancelado', 509.55, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-99955', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3261', 'Bruno Solicitacao', 'pendente', 252.61, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-24261', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2607', 'Carla Solicitacao', 'cancelado', 396.07, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-38607', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7471', 'Diego Solicitacao', 'cancelado', 24.71, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-01471', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4634', 'Elena Solicitacao', 'concluido', 106.34, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-59634', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7741', 'Fábio Solicitacao', 'pendente', 97.41, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-58741', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7535', 'Gisele Solicitacao', 'cancelado', 115.35, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-10535', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7089', 'Hugo Solicitacao', 'pendente', 370.89, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ebb4888254', 'REF-86089', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1636', 'Ana Aprovacao', 'ativo', 416.36, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4675', 'Bruno Aprovacao', 'cancelado', 156.75, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1004', 'Carla Aprovacao', 'ativo', 480.04, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4219', 'Diego Aprovacao', 'cancelado', 152.19, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1960', 'Elena Aprovacao', 'ativo', 299.6, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2711', 'Fábio Aprovacao', 'cancelado', 357.11, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9061', 'Gisele Aprovacao', 'pendente', 180.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6321', 'Hugo Aprovacao', 'pendente', 273.21, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ebb4888254');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3202', 'Ana Anexo', 'concluido', 122.02, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5577', 'Bruno Anexo', 'pendente', 435.77, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9584', 'Carla Anexo', 'ativo', 145.84, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1994', 'Diego Anexo', 'concluido', 429.94, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3415', 'Elena Anexo', 'cancelado', 344.15, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7155', 'Fábio Anexo', 'cancelado', 471.55, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3053', 'Gisele Anexo', 'pendente', 310.53, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ebb4888254');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7294', 'Hugo Anexo', 'concluido', 262.94, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ebb4888254');
