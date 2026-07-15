-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3318c94d75
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9536', 'Ana Colaborador', 'ativo', 255.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3318c94d75', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2965', 'Bruno Colaborador', 'pendente', 369.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3318c94d75', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3245', 'Carla Colaborador', 'pendente', 412.45, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3318c94d75', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1080', 'Diego Colaborador', 'ativo', 450.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3318c94d75', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9198', 'Elena Colaborador', 'concluido', 81.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3318c94d75', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8842', 'Fábio Colaborador', 'concluido', 118.42, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3318c94d75', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8682', 'Gisele Colaborador', 'concluido', 396.82, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3318c94d75', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4134', 'Hugo Colaborador', 'concluido', 321.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3318c94d75', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6987', 'Ana Solicitacao', 'cancelado', 249.87, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-73987', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4353', 'Bruno Solicitacao', 'pendente', 233.53, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-22353', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3567', 'Carla Solicitacao', 'cancelado', 115.67, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-10567', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4382', 'Diego Solicitacao', 'concluido', 263.82, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-25382', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1159', 'Elena Solicitacao', 'cancelado', 391.59, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-88159', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7213', 'Fábio Solicitacao', 'pendente', 212.13, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-70213', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6531', 'Gisele Solicitacao', 'cancelado', 395.31, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-38531', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8378', 'Hugo Solicitacao', 'concluido', 453.78, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3318c94d75', 'REF-44378', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6108', 'Ana Aprovacao', 'ativo', 161.08, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1208', 'Bruno Aprovacao', 'ativo', 302.08, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9591', 'Carla Aprovacao', 'cancelado', 395.91, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5572', 'Diego Aprovacao', 'ativo', 395.72, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4214', 'Elena Aprovacao', 'concluido', 132.14, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7558', 'Fábio Aprovacao', 'concluido', 35.58, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9339', 'Gisele Aprovacao', 'cancelado', 323.39, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5650', 'Hugo Aprovacao', 'concluido', 416.5, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3318c94d75');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6643', 'Ana Anexo', 'cancelado', 316.43, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7191', 'Bruno Anexo', 'cancelado', 51.91, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1881', 'Carla Anexo', 'pendente', 188.81, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8336', 'Diego Anexo', 'ativo', 493.36, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4619', 'Elena Anexo', 'cancelado', 446.19, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9787', 'Fábio Anexo', 'cancelado', 447.87, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5848', 'Gisele Anexo', 'ativo', 268.48, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3318c94d75');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3329', 'Hugo Anexo', 'pendente', 383.29, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3318c94d75');
