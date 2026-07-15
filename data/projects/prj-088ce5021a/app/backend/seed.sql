-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-088ce5021a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7518', 'Ana Colaborador', 'concluido', 215.18, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-088ce5021a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4540', 'Bruno Colaborador', 'ativo', 335.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-088ce5021a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2819', 'Carla Colaborador', 'cancelado', 98.19, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-088ce5021a', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3249', 'Diego Colaborador', 'pendente', 292.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-088ce5021a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7721', 'Elena Colaborador', 'pendente', 317.21, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-088ce5021a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4304', 'Fábio Colaborador', 'ativo', 483.04, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-088ce5021a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2019', 'Gisele Colaborador', 'cancelado', 200.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-088ce5021a', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3098', 'Hugo Colaborador', 'concluido', 20.98, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-088ce5021a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1072', 'Ana Solicitacao', 'ativo', 170.72, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-16072', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3496', 'Bruno Solicitacao', 'ativo', 184.96, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-17496', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7651', 'Carla Solicitacao', 'cancelado', 456.51, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-94651', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8987', 'Diego Solicitacao', 'cancelado', 129.87, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-11987', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4399', 'Elena Solicitacao', 'cancelado', 143.99, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-13399', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9563', 'Fábio Solicitacao', 'cancelado', 75.63, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-06563', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4352', 'Gisele Solicitacao', 'ativo', 233.52, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-72352', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8828', 'Hugo Solicitacao', 'ativo', 348.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-088ce5021a', 'REF-33828', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7145', 'Ana Aprovacao', 'pendente', 221.45, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5003', 'Bruno Aprovacao', 'cancelado', 490.03, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4391', 'Carla Aprovacao', 'cancelado', 193.91, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4934', 'Diego Aprovacao', 'concluido', 499.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6512', 'Elena Aprovacao', 'ativo', 155.12, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2007', 'Fábio Aprovacao', 'cancelado', 420.07, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7529', 'Gisele Aprovacao', 'pendente', 435.29, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9324', 'Hugo Aprovacao', 'ativo', 323.24, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-088ce5021a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7479', 'Ana Anexo', 'cancelado', 424.79, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8033', 'Bruno Anexo', 'pendente', 130.33, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5078', 'Carla Anexo', 'concluido', 230.78, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5672', 'Diego Anexo', 'ativo', 56.72, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8382', 'Elena Anexo', 'concluido', 213.82, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2715', 'Fábio Anexo', 'cancelado', 377.15, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7898', 'Gisele Anexo', 'concluido', 98.98, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-088ce5021a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8210', 'Hugo Anexo', 'concluido', 152.1, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-088ce5021a');
