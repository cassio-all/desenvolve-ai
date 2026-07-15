-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e7450e4a51
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2961', 'Ana Colaborador', 'pendente', 389.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3059', 'Bruno Colaborador', 'cancelado', 490.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4975', 'Carla Colaborador', 'cancelado', 299.75, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5315', 'Diego Colaborador', 'cancelado', 213.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8208', 'Elena Colaborador', 'ativo', 22.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9899', 'Fábio Colaborador', 'cancelado', 98.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3535', 'Gisele Colaborador', 'cancelado', 235.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2069', 'Hugo Colaborador', 'pendente', 380.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4367', 'Ana Solicitacao', 'cancelado', 133.67, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-62367', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2684', 'Bruno Solicitacao', 'ativo', 216.84, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-20684', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3456', 'Carla Solicitacao', 'ativo', 64.56, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-55456', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7264', 'Diego Solicitacao', 'ativo', 202.64, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-69264', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2937', 'Elena Solicitacao', 'pendente', 99.37, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-58937', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4624', 'Fábio Solicitacao', 'ativo', 426.24, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-91624', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1514', 'Gisele Solicitacao', 'concluido', 445.14, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-43514', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6646', 'Hugo Solicitacao', 'concluido', 16.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e7450e4a51', 'REF-50646', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8673', 'Ana Aprovacao', 'pendente', 436.73, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4290', 'Bruno Aprovacao', 'concluido', 202.9, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1398', 'Carla Aprovacao', 'concluido', 23.98, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6220', 'Diego Aprovacao', 'ativo', 362.2, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4133', 'Elena Aprovacao', 'pendente', 221.33, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7858', 'Fábio Aprovacao', 'concluido', 288.58, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8889', 'Gisele Aprovacao', 'pendente', 458.89, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6556', 'Hugo Aprovacao', 'ativo', 255.56, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e7450e4a51');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2646', 'Ana Anexo', 'concluido', 266.46, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4005', 'Bruno Anexo', 'pendente', 180.05, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7582', 'Carla Anexo', 'concluido', 125.82, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7807', 'Diego Anexo', 'cancelado', 208.07, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2127', 'Elena Anexo', 'cancelado', 451.27, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1472', 'Fábio Anexo', 'ativo', 364.72, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2457', 'Gisele Anexo', 'pendente', 354.57, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e7450e4a51');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5498', 'Hugo Anexo', 'concluido', 504.98, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e7450e4a51');
