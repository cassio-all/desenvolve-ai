-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-32b701544d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4201', 'Ana Colaborador', 'pendente', 452.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-32b701544d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4548', 'Bruno Colaborador', 'ativo', 25.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-32b701544d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9053', 'Carla Colaborador', 'pendente', 240.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-32b701544d', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2670', 'Diego Colaborador', 'concluido', 116.7, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-32b701544d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9287', 'Elena Colaborador', 'cancelado', 252.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-32b701544d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1692', 'Fábio Colaborador', 'ativo', 276.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-32b701544d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2320', 'Gisele Colaborador', 'ativo', 343.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-32b701544d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1101', 'Hugo Colaborador', 'pendente', 441.01, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-32b701544d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8880', 'Ana Solicitacao', 'ativo', 378.8, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-86880', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4856', 'Bruno Solicitacao', 'ativo', 118.56, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-60856', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8521', 'Carla Solicitacao', 'pendente', 15.21, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-00521', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3850', 'Diego Solicitacao', 'concluido', 348.5, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-33850', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9379', 'Elena Solicitacao', 'cancelado', 163.79, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-65379', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3109', 'Fábio Solicitacao', 'pendente', 461.09, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-95109', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2185', 'Gisele Solicitacao', 'pendente', 401.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-89185', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1482', 'Hugo Solicitacao', 'concluido', 254.82, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-32b701544d', 'REF-74482', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8416', 'Ana Aprovacao', 'ativo', 94.16, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5095', 'Bruno Aprovacao', 'cancelado', 20.95, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1422', 'Carla Aprovacao', 'concluido', 274.22, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2066', 'Diego Aprovacao', 'concluido', 340.66, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7687', 'Elena Aprovacao', 'cancelado', 376.87, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7520', 'Fábio Aprovacao', 'ativo', 475.2, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8493', 'Gisele Aprovacao', 'pendente', 144.93, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9123', 'Hugo Aprovacao', 'cancelado', 331.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-32b701544d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1844', 'Ana Anexo', 'ativo', 318.44, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2658', 'Bruno Anexo', 'concluido', 206.58, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5992', 'Carla Anexo', 'ativo', 189.92, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6767', 'Diego Anexo', 'cancelado', 167.67, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6107', 'Elena Anexo', 'cancelado', 131.07, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7894', 'Fábio Anexo', 'concluido', 188.94, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4420', 'Gisele Anexo', 'ativo', 94.2, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-32b701544d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4999', 'Hugo Anexo', 'cancelado', 469.99, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-32b701544d');
