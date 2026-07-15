-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-60a3bcd4e9
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9457', 'Ana Colaborador', 'pendente', 324.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4991', 'Bruno Colaborador', 'cancelado', 219.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3312', 'Carla Colaborador', 'ativo', 83.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7131', 'Diego Colaborador', 'cancelado', 231.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8470', 'Elena Colaborador', 'concluido', 374.7, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1894', 'Fábio Colaborador', 'concluido', 308.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1509', 'Gisele Colaborador', 'pendente', 45.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8385', 'Hugo Colaborador', 'pendente', 33.85, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2523', 'Ana Solicitacao', 'cancelado', 475.23, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-96523', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1243', 'Bruno Solicitacao', 'cancelado', 152.43, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-64243', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4057', 'Carla Solicitacao', 'pendente', 60.57, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-05057', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4967', 'Diego Solicitacao', 'cancelado', 319.67, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-80967', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9855', 'Elena Solicitacao', 'cancelado', 378.55, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-86855', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2546', 'Fábio Solicitacao', 'concluido', 425.46, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-41546', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7101', 'Gisele Solicitacao', 'pendente', 221.01, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-71101', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5429', 'Hugo Solicitacao', 'pendente', 254.29, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-60a3bcd4e9', 'REF-24429', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7169', 'Ana Aprovacao', 'pendente', 311.69, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9354', 'Bruno Aprovacao', 'concluido', 303.54, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4863', 'Carla Aprovacao', 'cancelado', 78.63, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2771', 'Diego Aprovacao', 'cancelado', 127.71, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8772', 'Elena Aprovacao', 'ativo', 57.72, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7687', 'Fábio Aprovacao', 'cancelado', 366.87, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9854', 'Gisele Aprovacao', 'concluido', 238.54, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9301', 'Hugo Aprovacao', 'pendente', 133.01, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2379', 'Ana Anexo', 'cancelado', 63.79, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5016', 'Bruno Anexo', 'ativo', 280.16, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8955', 'Carla Anexo', 'cancelado', 299.55, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3014', 'Diego Anexo', 'concluido', 120.14, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8391', 'Elena Anexo', 'cancelado', 323.91, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2528', 'Fábio Anexo', 'ativo', 65.28, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5401', 'Gisele Anexo', 'pendente', 474.01, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3293', 'Hugo Anexo', 'pendente', 52.93, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-60a3bcd4e9');
