-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4fd3578fc5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6924', 'Ana Colaborador', 'ativo', 99.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9190', 'Bruno Colaborador', 'concluido', 161.9, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2142', 'Carla Colaborador', 'concluido', 281.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1566', 'Diego Colaborador', 'concluido', 315.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3142', 'Elena Colaborador', 'concluido', 261.42, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1387', 'Fábio Colaborador', 'cancelado', 503.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1850', 'Gisele Colaborador', 'concluido', 468.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8240', 'Hugo Colaborador', 'ativo', 172.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5586', 'Ana Solicitacao', 'concluido', 125.86, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-11586', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2462', 'Bruno Solicitacao', 'concluido', 324.62, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-81462', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9996', 'Carla Solicitacao', 'ativo', 59.96, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-54996', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1965', 'Diego Solicitacao', 'pendente', 419.65, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-90965', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9807', 'Elena Solicitacao', 'cancelado', 118.07, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-10807', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5100', 'Fábio Solicitacao', 'ativo', 341.0, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-83100', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8785', 'Gisele Solicitacao', 'pendente', 127.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-61785', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3602', 'Hugo Solicitacao', 'concluido', 136.02, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4fd3578fc5', 'REF-12602', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7709', 'Ana Aprovacao', 'pendente', 327.09, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4326', 'Bruno Aprovacao', 'concluido', 273.26, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9886', 'Carla Aprovacao', 'concluido', 468.86, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9372', 'Diego Aprovacao', 'ativo', 223.72, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8398', 'Elena Aprovacao', 'concluido', 403.98, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6554', 'Fábio Aprovacao', 'concluido', 465.54, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7944', 'Gisele Aprovacao', 'ativo', 349.44, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3580', 'Hugo Aprovacao', 'ativo', 435.8, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4fd3578fc5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6646', 'Ana Anexo', 'concluido', 306.46, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5463', 'Bruno Anexo', 'cancelado', 14.63, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7690', 'Carla Anexo', 'concluido', 386.9, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9225', 'Diego Anexo', 'pendente', 22.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8584', 'Elena Anexo', 'ativo', 315.84, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7629', 'Fábio Anexo', 'pendente', 486.29, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3523', 'Gisele Anexo', 'cancelado', 35.23, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1178', 'Hugo Anexo', 'concluido', 81.78, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4fd3578fc5');
