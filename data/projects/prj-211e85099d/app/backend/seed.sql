-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-211e85099d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3121', 'Ana Colaborador', 'pendente', 71.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-211e85099d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1104', 'Bruno Colaborador', 'ativo', 71.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-211e85099d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6393', 'Carla Colaborador', 'pendente', 233.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-211e85099d', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6450', 'Diego Colaborador', 'concluido', 394.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-211e85099d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4100', 'Elena Colaborador', 'ativo', 481.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-211e85099d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7032', 'Fábio Colaborador', 'ativo', 240.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-211e85099d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2039', 'Gisele Colaborador', 'cancelado', 220.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-211e85099d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4984', 'Hugo Colaborador', 'ativo', 89.84, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-211e85099d', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8323', 'Ana Solicitacao', 'cancelado', 363.23, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-35323', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4791', 'Bruno Solicitacao', 'cancelado', 397.91, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-88791', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1820', 'Carla Solicitacao', 'ativo', 218.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-20820', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9287', 'Diego Solicitacao', 'cancelado', 362.87, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-85287', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5591', 'Elena Solicitacao', 'cancelado', 195.91, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-68591', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5712', 'Fábio Solicitacao', 'ativo', 37.12, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-02712', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1214', 'Gisele Solicitacao', 'concluido', 132.14, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-12214', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7260', 'Hugo Solicitacao', 'ativo', 272.6, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-211e85099d', 'REF-76260', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8339', 'Ana Aprovacao', 'cancelado', 153.39, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4694', 'Bruno Aprovacao', 'concluido', 106.94, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4595', 'Carla Aprovacao', 'cancelado', 195.95, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1873', 'Diego Aprovacao', 'pendente', 148.73, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4871', 'Elena Aprovacao', 'cancelado', 188.71, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8648', 'Fábio Aprovacao', 'ativo', 476.48, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6248', 'Gisele Aprovacao', 'ativo', 182.48, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8864', 'Hugo Aprovacao', 'ativo', 18.64, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-211e85099d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4104', 'Ana Anexo', 'ativo', 381.04, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2630', 'Bruno Anexo', 'concluido', 46.3, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9978', 'Carla Anexo', 'concluido', 49.78, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6134', 'Diego Anexo', 'concluido', 91.34, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2055', 'Elena Anexo', 'cancelado', 110.55, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1665', 'Fábio Anexo', 'pendente', 106.65, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5604', 'Gisele Anexo', 'ativo', 436.04, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-211e85099d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2370', 'Hugo Anexo', 'concluido', 353.7, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-211e85099d');
