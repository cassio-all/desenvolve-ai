-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-023c680cbf
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1178', 'Ana Colaborador', 'concluido', 461.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-023c680cbf', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2108', 'Bruno Colaborador', 'ativo', 301.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-023c680cbf', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8667', 'Carla Colaborador', 'cancelado', 116.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-023c680cbf', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2520', 'Diego Colaborador', 'ativo', 135.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-023c680cbf', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2306', 'Elena Colaborador', 'concluido', 23.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-023c680cbf', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5508', 'Fábio Colaborador', 'ativo', 135.08, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-023c680cbf', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8734', 'Gisele Colaborador', 'concluido', 107.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-023c680cbf', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2261', 'Hugo Colaborador', 'pendente', 152.61, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-023c680cbf', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9891', 'Ana Solicitacao', 'cancelado', 188.91, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-67891', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6369', 'Bruno Solicitacao', 'pendente', 313.69, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-80369', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8098', 'Carla Solicitacao', 'concluido', 110.98, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-60098', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9933', 'Diego Solicitacao', 'pendente', 429.33, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-91933', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7999', 'Elena Solicitacao', 'cancelado', 479.99, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-96999', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9531', 'Fábio Solicitacao', 'cancelado', 405.31, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-39531', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6185', 'Gisele Solicitacao', 'pendente', 241.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-73185', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5424', 'Hugo Solicitacao', 'ativo', 484.24, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-023c680cbf', 'REF-97424', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8447', 'Ana Aprovacao', 'cancelado', 134.47, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1150', 'Bruno Aprovacao', 'concluido', 151.5, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9613', 'Carla Aprovacao', 'pendente', 506.13, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6948', 'Diego Aprovacao', 'ativo', 439.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7012', 'Elena Aprovacao', 'ativo', 50.12, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9437', 'Fábio Aprovacao', 'pendente', 34.37, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5895', 'Gisele Aprovacao', 'cancelado', 418.95, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5196', 'Hugo Aprovacao', 'ativo', 41.96, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-023c680cbf');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1416', 'Ana Anexo', 'ativo', 14.16, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2551', 'Bruno Anexo', 'cancelado', 175.51, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4138', 'Carla Anexo', 'concluido', 101.38, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6037', 'Diego Anexo', 'pendente', 170.37, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1244', 'Elena Anexo', 'ativo', 452.44, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3901', 'Fábio Anexo', 'pendente', 219.01, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6749', 'Gisele Anexo', 'pendente', 107.49, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-023c680cbf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1182', 'Hugo Anexo', 'concluido', 251.82, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-023c680cbf');
