-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-04765ed9e8
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6884', 'Ana Colaborador', 'ativo', 228.84, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4917', 'Bruno Colaborador', 'pendente', 159.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6713', 'Carla Colaborador', 'pendente', 137.13, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6384', 'Diego Colaborador', 'ativo', 143.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3228', 'Elena Colaborador', 'ativo', 132.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4060', 'Fábio Colaborador', 'ativo', 190.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4914', 'Gisele Colaborador', 'concluido', 309.14, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6545', 'Hugo Colaborador', 'pendente', 25.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1551', 'Ana Solicitacao', 'cancelado', 375.51, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-36551', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8547', 'Bruno Solicitacao', 'cancelado', 425.47, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-91547', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7343', 'Carla Solicitacao', 'cancelado', 223.43, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-21343', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8453', 'Diego Solicitacao', 'pendente', 444.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-93453', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4748', 'Elena Solicitacao', 'ativo', 247.48, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-23748', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8161', 'Fábio Solicitacao', 'pendente', 111.61, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-60161', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7367', 'Gisele Solicitacao', 'cancelado', 73.67, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-06367', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8607', 'Hugo Solicitacao', 'cancelado', 416.07, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-04765ed9e8', 'REF-90607', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2405', 'Ana Aprovacao', 'pendente', 144.05, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9565', 'Bruno Aprovacao', 'pendente', 265.65, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8578', 'Carla Aprovacao', 'concluido', 25.78, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1691', 'Diego Aprovacao', 'cancelado', 36.91, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5138', 'Elena Aprovacao', 'concluido', 441.38, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9901', 'Fábio Aprovacao', 'pendente', 79.01, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4824', 'Gisele Aprovacao', 'ativo', 478.24, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9924', 'Hugo Aprovacao', 'ativo', 379.24, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-04765ed9e8');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6110', 'Ana Anexo', 'concluido', 221.1, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8211', 'Bruno Anexo', 'cancelado', 252.11, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1557', 'Carla Anexo', 'pendente', 225.57, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1837', 'Diego Anexo', 'pendente', 298.37, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6446', 'Elena Anexo', 'concluido', 254.46, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3829', 'Fábio Anexo', 'pendente', 98.29, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9223', 'Gisele Anexo', 'cancelado', 312.23, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-04765ed9e8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4108', 'Hugo Anexo', 'ativo', 181.08, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-04765ed9e8');
