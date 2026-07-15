-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a6dc908a48
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5594', 'Ana Colaborador', 'concluido', 315.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1193', 'Bruno Colaborador', 'pendente', 271.93, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3559', 'Carla Colaborador', 'cancelado', 405.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8433', 'Diego Colaborador', 'pendente', 144.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4091', 'Elena Colaborador', 'cancelado', 10.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6877', 'Fábio Colaborador', 'pendente', 358.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3070', 'Gisele Colaborador', 'concluido', 370.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2854', 'Hugo Colaborador', 'concluido', 118.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3723', 'Ana Solicitacao', 'cancelado', 167.23, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-15723', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1893', 'Bruno Solicitacao', 'pendente', 188.93, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-67893', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3191', 'Carla Solicitacao', 'cancelado', 131.91, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-62191', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3358', 'Diego Solicitacao', 'concluido', 473.58, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-96358', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9920', 'Elena Solicitacao', 'ativo', 449.2, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-93920', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5736', 'Fábio Solicitacao', 'ativo', 457.36, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-94736', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4814', 'Gisele Solicitacao', 'concluido', 228.14, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-71814', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2703', 'Hugo Solicitacao', 'cancelado', 107.03, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a6dc908a48', 'REF-59703', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7920', 'Ana Aprovacao', 'ativo', 239.2, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1901', 'Bruno Aprovacao', 'pendente', 389.01, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8198', 'Carla Aprovacao', 'concluido', 41.98, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3555', 'Diego Aprovacao', 'cancelado', 155.55, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5139', 'Elena Aprovacao', 'cancelado', 211.39, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7019', 'Fábio Aprovacao', 'cancelado', 350.19, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6721', 'Gisele Aprovacao', 'pendente', 357.21, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3051', 'Hugo Aprovacao', 'cancelado', 270.51, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a6dc908a48');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2837', 'Ana Anexo', 'pendente', 308.37, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1198', 'Bruno Anexo', 'concluido', 51.98, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1517', 'Carla Anexo', 'pendente', 365.17, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3948', 'Diego Anexo', 'ativo', 349.48, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8086', 'Elena Anexo', 'concluido', 290.86, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7911', 'Fábio Anexo', 'cancelado', 279.11, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6619', 'Gisele Anexo', 'cancelado', 156.19, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a6dc908a48');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9209', 'Hugo Anexo', 'pendente', 142.09, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a6dc908a48');
