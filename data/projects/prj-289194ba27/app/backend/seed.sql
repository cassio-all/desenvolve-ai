-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-289194ba27
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3659', 'Ana Colaborador', 'cancelado', 276.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-289194ba27', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4433', 'Bruno Colaborador', 'pendente', 184.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-289194ba27', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3760', 'Carla Colaborador', 'ativo', 337.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-289194ba27', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9063', 'Diego Colaborador', 'cancelado', 370.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-289194ba27', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5049', 'Elena Colaborador', 'pendente', 320.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-289194ba27', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7153', 'Fábio Colaborador', 'pendente', 461.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-289194ba27', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8120', 'Gisele Colaborador', 'ativo', 361.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-289194ba27', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2722', 'Hugo Colaborador', 'concluido', 277.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-289194ba27', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4708', 'Ana Solicitacao', 'ativo', 37.08, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-52708', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3165', 'Bruno Solicitacao', 'pendente', 81.65, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-07165', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6830', 'Carla Solicitacao', 'concluido', 128.3, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-11830', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1267', 'Diego Solicitacao', 'cancelado', 432.67, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-92267', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2643', 'Elena Solicitacao', 'cancelado', 206.43, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-19643', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2620', 'Fábio Solicitacao', 'ativo', 496.2, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-98620', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6292', 'Gisele Solicitacao', 'ativo', 192.92, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-68292', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9585', 'Hugo Solicitacao', 'pendente', 205.85, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-289194ba27', 'REF-19585', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6867', 'Ana Aprovacao', 'cancelado', 128.67, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6593', 'Bruno Aprovacao', 'pendente', 245.93, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6373', 'Carla Aprovacao', 'pendente', 183.73, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4196', 'Diego Aprovacao', 'ativo', 501.96, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9100', 'Elena Aprovacao', 'ativo', 231.0, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3838', 'Fábio Aprovacao', 'concluido', 38.38, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6982', 'Gisele Aprovacao', 'concluido', 139.82, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5527', 'Hugo Aprovacao', 'cancelado', 235.27, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-289194ba27');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9898', 'Ana Anexo', 'concluido', 248.98, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7583', 'Bruno Anexo', 'cancelado', 475.83, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6952', 'Carla Anexo', 'ativo', 69.52, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9307', 'Diego Anexo', 'cancelado', 103.07, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5347', 'Elena Anexo', 'cancelado', 153.47, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5605', 'Fábio Anexo', 'pendente', 176.05, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7256', 'Gisele Anexo', 'ativo', 442.56, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-289194ba27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9592', 'Hugo Anexo', 'ativo', 475.92, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-289194ba27');
