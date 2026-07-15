-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a145fbb051
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5843', 'Ana Colaborador', 'cancelado', 148.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a145fbb051', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9905', 'Bruno Colaborador', 'pendente', 279.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a145fbb051', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4507', 'Carla Colaborador', 'cancelado', 25.07, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a145fbb051', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2228', 'Diego Colaborador', 'ativo', 52.28, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a145fbb051', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3443', 'Elena Colaborador', 'cancelado', 274.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a145fbb051', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7741', 'Fábio Colaborador', 'pendente', 197.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a145fbb051', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6369', 'Gisele Colaborador', 'pendente', 143.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a145fbb051', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2967', 'Hugo Colaborador', 'cancelado', 159.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a145fbb051', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2062', 'Ana Solicitacao', 'concluido', 140.62, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-63062', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3103', 'Bruno Solicitacao', 'cancelado', 231.03, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-22103', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4752', 'Carla Solicitacao', 'ativo', 367.52, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-35752', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9559', 'Diego Solicitacao', 'cancelado', 335.59, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-32559', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1241', 'Elena Solicitacao', 'pendente', 472.41, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-46241', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5746', 'Fábio Solicitacao', 'concluido', 387.46, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-37746', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9950', 'Gisele Solicitacao', 'concluido', 379.5, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-36950', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8928', 'Hugo Solicitacao', 'ativo', 259.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a145fbb051', 'REF-74928', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4221', 'Ana Aprovacao', 'pendente', 132.21, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8983', 'Bruno Aprovacao', 'cancelado', 259.83, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4322', 'Carla Aprovacao', 'concluido', 63.22, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6223', 'Diego Aprovacao', 'cancelado', 52.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9856', 'Elena Aprovacao', 'ativo', 138.56, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6803', 'Fábio Aprovacao', 'cancelado', 158.03, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6497', 'Gisele Aprovacao', 'pendente', 74.97, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2573', 'Hugo Aprovacao', 'pendente', 165.73, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a145fbb051');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2737', 'Ana Anexo', 'pendente', 397.37, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2881', 'Bruno Anexo', 'pendente', 128.81, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6233', 'Carla Anexo', 'pendente', 12.33, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5466', 'Diego Anexo', 'concluido', 494.66, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6679', 'Elena Anexo', 'cancelado', 266.79, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4758', 'Fábio Anexo', 'concluido', 507.58, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5695', 'Gisele Anexo', 'cancelado', 206.95, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a145fbb051');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3901', 'Hugo Anexo', 'pendente', 29.01, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a145fbb051');
