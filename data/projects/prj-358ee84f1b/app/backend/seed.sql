-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-358ee84f1b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9074', 'Ana Colaborador', 'concluido', 360.74, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9147', 'Bruno Colaborador', 'cancelado', 181.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7546', 'Carla Colaborador', 'concluido', 315.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4431', 'Diego Colaborador', 'cancelado', 424.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1322', 'Elena Colaborador', 'concluido', 343.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5162', 'Fábio Colaborador', 'concluido', 411.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1762', 'Gisele Colaborador', 'concluido', 507.62, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9367', 'Hugo Colaborador', 'cancelado', 283.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7620', 'Ana Solicitacao', 'ativo', 426.2, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-41620', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2754', 'Bruno Solicitacao', 'concluido', 297.54, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-78754', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3108', 'Carla Solicitacao', 'ativo', 261.08, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-75108', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5129', 'Diego Solicitacao', 'pendente', 111.29, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-60129', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6623', 'Elena Solicitacao', 'cancelado', 486.23, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-47623', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6848', 'Fábio Solicitacao', 'ativo', 468.48, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-45848', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3520', 'Gisele Solicitacao', 'ativo', 285.2, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-27520', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9729', 'Hugo Solicitacao', 'pendente', 177.29, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-358ee84f1b', 'REF-66729', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2963', 'Ana Aprovacao', 'cancelado', 489.63, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8857', 'Bruno Aprovacao', 'pendente', 148.57, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2311', 'Carla Aprovacao', 'cancelado', 133.11, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3632', 'Diego Aprovacao', 'ativo', 366.32, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8774', 'Elena Aprovacao', 'concluido', 297.74, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3860', 'Fábio Aprovacao', 'ativo', 228.6, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6233', 'Gisele Aprovacao', 'pendente', 262.33, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4593', 'Hugo Aprovacao', 'pendente', 345.93, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-358ee84f1b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9852', 'Ana Anexo', 'ativo', 448.52, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1231', 'Bruno Anexo', 'cancelado', 212.31, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4074', 'Carla Anexo', 'concluido', 50.74, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8325', 'Diego Anexo', 'pendente', 273.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3953', 'Elena Anexo', 'pendente', 229.53, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5330', 'Fábio Anexo', 'concluido', 223.3, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4365', 'Gisele Anexo', 'pendente', 353.65, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-358ee84f1b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1913', 'Hugo Anexo', 'pendente', 459.13, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-358ee84f1b');
