-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-821e351253
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7666', 'Ana Colaborador', 'concluido', 36.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-821e351253', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5686', 'Bruno Colaborador', 'concluido', 486.86, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-821e351253', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8035', 'Carla Colaborador', 'cancelado', 450.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-821e351253', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4010', 'Diego Colaborador', 'concluido', 190.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-821e351253', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5875', 'Elena Colaborador', 'cancelado', 78.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-821e351253', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3481', 'Fábio Colaborador', 'pendente', 404.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-821e351253', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8828', 'Gisele Colaborador', 'ativo', 458.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-821e351253', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1476', 'Hugo Colaborador', 'ativo', 444.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-821e351253', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7252', 'Ana Solicitacao', 'ativo', 242.52, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-23252', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7286', 'Bruno Solicitacao', 'concluido', 132.86, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-12286', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5176', 'Carla Solicitacao', 'ativo', 71.76, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-56176', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7431', 'Diego Solicitacao', 'cancelado', 224.31, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-71431', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4880', 'Elena Solicitacao', 'ativo', 278.8, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-76880', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1027', 'Fábio Solicitacao', 'cancelado', 180.27, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-67027', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3785', 'Gisele Solicitacao', 'pendente', 447.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-43785', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2844', 'Hugo Solicitacao', 'ativo', 178.44, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-821e351253', 'REF-66844', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9542', 'Ana Aprovacao', 'concluido', 335.42, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3780', 'Bruno Aprovacao', 'ativo', 107.8, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5885', 'Carla Aprovacao', 'pendente', 338.85, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9008', 'Diego Aprovacao', 'ativo', 380.08, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7566', 'Elena Aprovacao', 'concluido', 355.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1353', 'Fábio Aprovacao', 'pendente', 493.53, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6224', 'Gisele Aprovacao', 'ativo', 242.24, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7116', 'Hugo Aprovacao', 'ativo', 231.16, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-821e351253');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3796', 'Ana Anexo', 'ativo', 337.96, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6072', 'Bruno Anexo', 'ativo', 450.72, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8441', 'Carla Anexo', 'pendente', 324.41, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4760', 'Diego Anexo', 'ativo', 377.6, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2176', 'Elena Anexo', 'ativo', 151.76, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7561', 'Fábio Anexo', 'pendente', 215.61, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4839', 'Gisele Anexo', 'cancelado', 438.39, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-821e351253');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7868', 'Hugo Anexo', 'ativo', 168.68, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-821e351253');
