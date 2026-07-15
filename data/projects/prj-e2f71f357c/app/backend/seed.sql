-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e2f71f357c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2285', 'Ana Colaborador', 'pendente', 252.85, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5482', 'Bruno Colaborador', 'concluido', 414.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6464', 'Carla Colaborador', 'ativo', 94.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5660', 'Diego Colaborador', 'ativo', 126.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7703', 'Elena Colaborador', 'cancelado', 447.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9869', 'Fábio Colaborador', 'pendente', 218.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8863', 'Gisele Colaborador', 'cancelado', 468.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1379', 'Hugo Colaborador', 'cancelado', 343.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1784', 'Ana Solicitacao', 'ativo', 437.84, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-92784', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7850', 'Bruno Solicitacao', 'concluido', 408.5, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-89850', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3635', 'Carla Solicitacao', 'cancelado', 66.35, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-05635', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6220', 'Diego Solicitacao', 'ativo', 202.2, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-19220', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7773', 'Elena Solicitacao', 'pendente', 67.73, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-55773', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1464', 'Fábio Solicitacao', 'ativo', 294.64, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-78464', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9514', 'Gisele Solicitacao', 'concluido', 455.14, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-94514', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4941', 'Hugo Solicitacao', 'pendente', 459.41, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e2f71f357c', 'REF-44941', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5974', 'Ana Aprovacao', 'concluido', 309.74, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1472', 'Bruno Aprovacao', 'ativo', 424.72, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6153', 'Carla Aprovacao', 'pendente', 61.53, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1097', 'Diego Aprovacao', 'pendente', 270.97, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5739', 'Elena Aprovacao', 'cancelado', 17.39, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2567', 'Fábio Aprovacao', 'cancelado', 65.67, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1010', 'Gisele Aprovacao', 'concluido', 490.1, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1500', 'Hugo Aprovacao', 'ativo', 185.0, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e2f71f357c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3186', 'Ana Anexo', 'concluido', 291.86, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4146', 'Bruno Anexo', 'concluido', 351.46, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4910', 'Carla Anexo', 'concluido', 19.1, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2438', 'Diego Anexo', 'concluido', 24.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6473', 'Elena Anexo', 'pendente', 414.73, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2011', 'Fábio Anexo', 'cancelado', 80.11, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9999', 'Gisele Anexo', 'cancelado', 249.99, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e2f71f357c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1440', 'Hugo Anexo', 'ativo', 254.4, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e2f71f357c');
