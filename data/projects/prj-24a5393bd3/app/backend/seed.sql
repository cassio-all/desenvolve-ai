-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-24a5393bd3
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2536', 'Ana Colaborador', 'ativo', 455.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9222', 'Bruno Colaborador', 'concluido', 252.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5018', 'Carla Colaborador', 'concluido', 140.18, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5826', 'Diego Colaborador', 'concluido', 138.26, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8430', 'Elena Colaborador', 'concluido', 494.3, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9115', 'Fábio Colaborador', 'cancelado', 471.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1363', 'Gisele Colaborador', 'cancelado', 233.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2727', 'Hugo Colaborador', 'cancelado', 297.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3263', 'Ana Solicitacao', 'cancelado', 492.63, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-98263', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8429', 'Bruno Solicitacao', 'pendente', 144.29, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-63429', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1660', 'Carla Solicitacao', 'ativo', 226.6, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-21660', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3369', 'Diego Solicitacao', 'pendente', 363.69, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-35369', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4238', 'Elena Solicitacao', 'concluido', 172.38, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-16238', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4362', 'Fábio Solicitacao', 'concluido', 253.62, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-24362', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7632', 'Gisele Solicitacao', 'ativo', 336.32, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-32632', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5776', 'Hugo Solicitacao', 'ativo', 207.76, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-24a5393bd3', 'REF-69776', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2779', 'Ana Aprovacao', 'cancelado', 77.79, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2156', 'Bruno Aprovacao', 'ativo', 381.56, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4839', 'Carla Aprovacao', 'cancelado', 178.39, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3281', 'Diego Aprovacao', 'pendente', 452.81, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9898', 'Elena Aprovacao', 'concluido', 278.98, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6472', 'Fábio Aprovacao', 'ativo', 344.72, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3906', 'Gisele Aprovacao', 'concluido', 109.06, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7103', 'Hugo Aprovacao', 'cancelado', 91.03, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-24a5393bd3');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8260', 'Ana Anexo', 'ativo', 432.6, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8989', 'Bruno Anexo', 'pendente', 369.89, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9518', 'Carla Anexo', 'concluido', 15.18, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5166', 'Diego Anexo', 'concluido', 291.66, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3027', 'Elena Anexo', 'cancelado', 90.27, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6091', 'Fábio Anexo', 'cancelado', 340.91, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5404', 'Gisele Anexo', 'ativo', 234.04, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-24a5393bd3');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5482', 'Hugo Anexo', 'concluido', 234.82, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-24a5393bd3');
