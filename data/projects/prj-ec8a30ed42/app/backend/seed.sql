-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ec8a30ed42
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4986', 'Ana Colaborador', 'concluido', 469.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9029', 'Bruno Colaborador', 'pendente', 140.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5048', 'Carla Colaborador', 'ativo', 260.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1256', 'Diego Colaborador', 'ativo', 62.56, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1707', 'Elena Colaborador', 'cancelado', 217.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9322', 'Fábio Colaborador', 'concluido', 303.22, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5010', 'Gisele Colaborador', 'concluido', 140.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4406', 'Hugo Colaborador', 'concluido', 24.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2427', 'Ana Solicitacao', 'cancelado', 64.27, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-55427', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2227', 'Bruno Solicitacao', 'cancelado', 142.27, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-63227', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2220', 'Carla Solicitacao', 'ativo', 472.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-96220', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9703', 'Diego Solicitacao', 'cancelado', 247.03, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-23703', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1489', 'Elena Solicitacao', 'pendente', 114.89, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-10489', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3206', 'Fábio Solicitacao', 'concluido', 212.06, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-70206', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3717', 'Gisele Solicitacao', 'pendente', 127.17, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-11717', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8246', 'Hugo Solicitacao', 'concluido', 432.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ec8a30ed42', 'REF-42246', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5596', 'Ana Aprovacao', 'ativo', 475.96, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9210', 'Bruno Aprovacao', 'concluido', 182.1, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7558', 'Carla Aprovacao', 'concluido', 455.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2148', 'Diego Aprovacao', 'ativo', 441.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1600', 'Elena Aprovacao', 'ativo', 466.0, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2750', 'Fábio Aprovacao', 'concluido', 277.5, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5074', 'Gisele Aprovacao', 'concluido', 30.74, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7992', 'Hugo Aprovacao', 'ativo', 199.92, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ec8a30ed42');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6966', 'Ana Anexo', 'concluido', 459.66, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1834', 'Bruno Anexo', 'concluido', 298.34, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7311', 'Carla Anexo', 'cancelado', 463.11, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4014', 'Diego Anexo', 'concluido', 210.14, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1856', 'Elena Anexo', 'ativo', 388.56, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4675', 'Fábio Anexo', 'cancelado', 306.75, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4778', 'Gisele Anexo', 'concluido', 507.78, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1068', 'Hugo Anexo', 'ativo', 90.68, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ec8a30ed42');
