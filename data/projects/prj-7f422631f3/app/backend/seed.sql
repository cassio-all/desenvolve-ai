-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7f422631f3
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2765', 'Ana Colaborador', 'pendente', 107.65, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7f422631f3', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1151', 'Bruno Colaborador', 'cancelado', 451.51, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7f422631f3', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2146', 'Carla Colaborador', 'concluido', 11.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7f422631f3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8530', 'Diego Colaborador', 'concluido', 445.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7f422631f3', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5563', 'Elena Colaborador', 'cancelado', 245.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7f422631f3', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6932', 'Fábio Colaborador', 'ativo', 109.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7f422631f3', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2129', 'Gisele Colaborador', 'pendente', 161.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7f422631f3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5005', 'Hugo Colaborador', 'pendente', 150.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7f422631f3', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5990', 'Ana Solicitacao', 'concluido', 219.9, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-70990', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1011', 'Bruno Solicitacao', 'cancelado', 330.11, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-32011', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9659', 'Carla Solicitacao', 'cancelado', 186.59, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-17659', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7486', 'Diego Solicitacao', 'concluido', 334.86, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-82486', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2397', 'Elena Solicitacao', 'pendente', 413.97, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-40397', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6316', 'Fábio Solicitacao', 'ativo', 13.16, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-50316', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3493', 'Gisele Solicitacao', 'pendente', 94.93, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-08493', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2700', 'Hugo Solicitacao', 'ativo', 67.0, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7f422631f3', 'REF-05700', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9183', 'Ana Aprovacao', 'cancelado', 311.83, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8157', 'Bruno Aprovacao', 'pendente', 91.57, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6363', 'Carla Aprovacao', 'cancelado', 223.63, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9248', 'Diego Aprovacao', 'ativo', 132.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3896', 'Elena Aprovacao', 'ativo', 508.96, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9302', 'Fábio Aprovacao', 'concluido', 203.02, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9220', 'Gisele Aprovacao', 'ativo', 212.2, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7582', 'Hugo Aprovacao', 'concluido', 305.82, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7f422631f3');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5823', 'Ana Anexo', 'cancelado', 358.23, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4805', 'Bruno Anexo', 'pendente', 268.05, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7009', 'Carla Anexo', 'pendente', 430.09, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8200', 'Diego Anexo', 'ativo', 62.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7992', 'Elena Anexo', 'ativo', 269.92, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1189', 'Fábio Anexo', 'pendente', 111.89, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1134', 'Gisele Anexo', 'concluido', 441.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7f422631f3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2364', 'Hugo Anexo', 'ativo', 203.64, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7f422631f3');
