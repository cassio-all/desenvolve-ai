-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cca4017fbc
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9971', 'Ana Colaborador', 'cancelado', 119.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7905', 'Bruno Colaborador', 'pendente', 489.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1468', 'Carla Colaborador', 'ativo', 134.68, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3181', 'Diego Colaborador', 'pendente', 501.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4737', 'Elena Colaborador', 'pendente', 287.37, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6085', 'Fábio Colaborador', 'pendente', 170.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3203', 'Gisele Colaborador', 'cancelado', 362.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5444', 'Hugo Colaborador', 'ativo', 224.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1704', 'Ana Solicitacao', 'ativo', 277.04, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-26704', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2000', 'Bruno Solicitacao', 'ativo', 130.0, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-62000', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1024', 'Carla Solicitacao', 'ativo', 220.24, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-71024', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2280', 'Diego Solicitacao', 'ativo', 12.8, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-50280', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5122', 'Elena Solicitacao', 'concluido', 341.22, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-83122', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7903', 'Fábio Solicitacao', 'cancelado', 449.03, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-43903', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5278', 'Gisele Solicitacao', 'concluido', 292.78, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-78278', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2541', 'Hugo Solicitacao', 'pendente', 345.41, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-cca4017fbc', 'REF-83541', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3722', 'Ana Aprovacao', 'concluido', 457.22, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5334', 'Bruno Aprovacao', 'concluido', 353.34, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6461', 'Carla Aprovacao', 'pendente', 174.61, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6281', 'Diego Aprovacao', 'pendente', 12.81, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2166', 'Elena Aprovacao', 'concluido', 121.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2934', 'Fábio Aprovacao', 'concluido', 459.34, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7112', 'Gisele Aprovacao', 'ativo', 491.12, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4473', 'Hugo Aprovacao', 'pendente', 334.73, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-cca4017fbc');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2898', 'Ana Anexo', 'concluido', 148.98, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8586', 'Bruno Anexo', 'concluido', 335.86, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3466', 'Carla Anexo', 'concluido', 54.66, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6815', 'Diego Anexo', 'cancelado', 158.15, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3581', 'Elena Anexo', 'pendente', 255.81, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6158', 'Fábio Anexo', 'concluido', 201.58, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2114', 'Gisele Anexo', 'concluido', 441.14, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-cca4017fbc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1885', 'Hugo Anexo', 'pendente', 218.85, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-cca4017fbc');
