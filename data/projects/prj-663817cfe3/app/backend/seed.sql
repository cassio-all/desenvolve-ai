-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-663817cfe3
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6783', 'Ana Colaborador', 'cancelado', 327.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-663817cfe3', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2278', 'Bruno Colaborador', 'concluido', 162.78, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-663817cfe3', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8449', 'Carla Colaborador', 'pendente', 494.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-663817cfe3', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6896', 'Diego Colaborador', 'ativo', 188.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-663817cfe3', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6444', 'Elena Colaborador', 'ativo', 254.44, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-663817cfe3', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8848', 'Fábio Colaborador', 'ativo', 438.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-663817cfe3', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7489', 'Gisele Colaborador', 'pendente', 14.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-663817cfe3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7287', 'Hugo Colaborador', 'cancelado', 32.87, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-663817cfe3', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3011', 'Ana Solicitacao', 'cancelado', 430.11, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-92011', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1223', 'Bruno Solicitacao', 'cancelado', 372.23, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-86223', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2645', 'Carla Solicitacao', 'pendente', 406.45, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-89645', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5733', 'Diego Solicitacao', 'pendente', 407.33, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-89733', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2939', 'Elena Solicitacao', 'cancelado', 399.39, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-38939', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5521', 'Fábio Solicitacao', 'pendente', 25.21, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-51521', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2019', 'Gisele Solicitacao', 'cancelado', 440.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-93019', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3106', 'Hugo Solicitacao', 'concluido', 501.06, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-663817cfe3', 'REF-49106', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7068', 'Ana Aprovacao', 'ativo', 120.68, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2229', 'Bruno Aprovacao', 'pendente', 342.29, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9070', 'Carla Aprovacao', 'concluido', 10.7, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4458', 'Diego Aprovacao', 'concluido', 234.58, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6974', 'Elena Aprovacao', 'concluido', 49.74, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1293', 'Fábio Aprovacao', 'pendente', 422.93, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3348', 'Gisele Aprovacao', 'ativo', 313.48, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1607', 'Hugo Aprovacao', 'cancelado', 296.07, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-663817cfe3');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5997', 'Ana Anexo', 'pendente', 89.97, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7829', 'Bruno Anexo', 'pendente', 58.29, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3761', 'Carla Anexo', 'pendente', 277.61, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6476', 'Diego Anexo', 'ativo', 454.76, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1421', 'Elena Anexo', 'pendente', 314.21, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1629', 'Fábio Anexo', 'pendente', 66.29, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5318', 'Gisele Anexo', 'concluido', 283.18, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-663817cfe3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6688', 'Hugo Anexo', 'ativo', 26.88, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-663817cfe3');
