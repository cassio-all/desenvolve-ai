-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5426cb89ce
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6871', 'Ana Colaborador', 'cancelado', 18.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9141', 'Bruno Colaborador', 'pendente', 41.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4367', 'Carla Colaborador', 'cancelado', 153.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6185', 'Diego Colaborador', 'pendente', 241.85, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1804', 'Elena Colaborador', 'ativo', 328.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7023', 'Fábio Colaborador', 'cancelado', 340.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6066', 'Gisele Colaborador', 'concluido', 500.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4418', 'Hugo Colaborador', 'concluido', 504.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2091', 'Ana Solicitacao', 'cancelado', 450.91, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-44091', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8288', 'Bruno Solicitacao', 'ativo', 22.88, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-51288', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7436', 'Carla Solicitacao', 'ativo', 474.36, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-96436', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1969', 'Diego Solicitacao', 'pendente', 149.69, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-13969', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8364', 'Elena Solicitacao', 'ativo', 503.64, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-99364', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6072', 'Fábio Solicitacao', 'ativo', 420.72, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-41072', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9561', 'Gisele Solicitacao', 'pendente', 35.61, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-02561', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7646', 'Hugo Solicitacao', 'concluido', 326.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-5426cb89ce', 'REF-31646', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1564', 'Ana Aprovacao', 'ativo', 145.64, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2366', 'Bruno Aprovacao', 'concluido', 113.66, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7074', 'Carla Aprovacao', 'concluido', 10.74, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6099', 'Diego Aprovacao', 'cancelado', 140.99, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2756', 'Elena Aprovacao', 'ativo', 27.56, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7845', 'Fábio Aprovacao', 'pendente', 488.45, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1198', 'Gisele Aprovacao', 'concluido', 311.98, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3914', 'Hugo Aprovacao', 'concluido', 189.14, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-5426cb89ce');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2717', 'Ana Anexo', 'pendente', 337.17, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6925', 'Bruno Anexo', 'pendente', 349.25, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5383', 'Carla Anexo', 'cancelado', 43.83, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7886', 'Diego Anexo', 'concluido', 98.86, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4008', 'Elena Anexo', 'ativo', 340.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7112', 'Fábio Anexo', 'ativo', 441.12, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4754', 'Gisele Anexo', 'concluido', 257.54, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-5426cb89ce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8539', 'Hugo Anexo', 'cancelado', 85.39, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-5426cb89ce');
