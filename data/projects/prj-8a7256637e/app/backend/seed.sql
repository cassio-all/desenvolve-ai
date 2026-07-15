-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8a7256637e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5422', 'Ana Colaborador', 'concluido', 424.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8a7256637e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5595', 'Bruno Colaborador', 'cancelado', 55.95, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8a7256637e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7077', 'Carla Colaborador', 'pendente', 100.77, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8a7256637e', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6515', 'Diego Colaborador', 'cancelado', 75.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8a7256637e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2129', 'Elena Colaborador', 'pendente', 231.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8a7256637e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7176', 'Fábio Colaborador', 'ativo', 371.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8a7256637e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4591', 'Gisele Colaborador', 'cancelado', 315.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8a7256637e', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4358', 'Hugo Colaborador', 'concluido', 253.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8a7256637e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6758', 'Ana Solicitacao', 'concluido', 327.58, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-31758', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1451', 'Bruno Solicitacao', 'cancelado', 34.51, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-02451', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9990', 'Carla Solicitacao', 'concluido', 189.9, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-17990', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5204', 'Diego Solicitacao', 'ativo', 52.04, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-04204', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8090', 'Elena Solicitacao', 'concluido', 260.9, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-25090', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7420', 'Fábio Solicitacao', 'ativo', 124.2, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-11420', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7918', 'Gisele Solicitacao', 'concluido', 379.18, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-36918', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8604', 'Hugo Solicitacao', 'ativo', 26.04, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-8a7256637e', 'REF-51604', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6586', 'Ana Aprovacao', 'concluido', 375.86, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5234', 'Bruno Aprovacao', 'concluido', 102.34, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6817', 'Carla Aprovacao', 'pendente', 468.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3471', 'Diego Aprovacao', 'cancelado', 224.71, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2953', 'Elena Aprovacao', 'pendente', 419.53, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7606', 'Fábio Aprovacao', 'concluido', 116.06, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4307', 'Gisele Aprovacao', 'cancelado', 43.07, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3012', 'Hugo Aprovacao', 'ativo', 220.12, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-8a7256637e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6544', 'Ana Anexo', 'ativo', 455.44, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7103', 'Bruno Anexo', 'cancelado', 301.03, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6235', 'Carla Anexo', 'cancelado', 32.35, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9998', 'Diego Anexo', 'concluido', 209.98, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9858', 'Elena Anexo', 'concluido', 308.58, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9327', 'Fábio Anexo', 'cancelado', 23.27, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3134', 'Gisele Anexo', 'concluido', 311.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-8a7256637e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6859', 'Hugo Anexo', 'cancelado', 238.59, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-8a7256637e');
