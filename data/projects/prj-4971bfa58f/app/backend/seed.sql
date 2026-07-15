-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4971bfa58f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5463', 'Ana Colaborador', 'cancelado', 284.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1916', 'Bruno Colaborador', 'ativo', 119.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9910', 'Carla Colaborador', 'concluido', 39.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4938', 'Diego Colaborador', 'concluido', 39.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9735', 'Elena Colaborador', 'cancelado', 317.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6798', 'Fábio Colaborador', 'concluido', 157.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3307', 'Gisele Colaborador', 'cancelado', 313.07, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1219', 'Hugo Colaborador', 'cancelado', 482.19, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9635', 'Ana Solicitacao', 'cancelado', 386.35, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-37635', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4877', 'Bruno Solicitacao', 'pendente', 138.77, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-12877', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7721', 'Carla Solicitacao', 'pendente', 247.21, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-23721', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6699', 'Diego Solicitacao', 'cancelado', 466.99, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-95699', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9574', 'Elena Solicitacao', 'concluido', 315.74, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-80574', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5616', 'Fábio Solicitacao', 'ativo', 366.16, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-85616', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1128', 'Gisele Solicitacao', 'ativo', 201.28, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-69128', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4075', 'Hugo Solicitacao', 'cancelado', 420.75, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4971bfa58f', 'REF-91075', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9026', 'Ana Aprovacao', 'concluido', 460.26, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7157', 'Bruno Aprovacao', 'pendente', 51.57, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9103', 'Carla Aprovacao', 'cancelado', 461.03, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9060', 'Diego Aprovacao', 'ativo', 60.6, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9817', 'Elena Aprovacao', 'pendente', 438.17, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8594', 'Fábio Aprovacao', 'concluido', 145.94, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9428', 'Gisele Aprovacao', 'ativo', 364.28, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4125', 'Hugo Aprovacao', 'pendente', 11.25, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4971bfa58f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3518', 'Ana Anexo', 'concluido', 125.18, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3994', 'Bruno Anexo', 'concluido', 339.94, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6968', 'Carla Anexo', 'ativo', 309.68, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7763', 'Diego Anexo', 'cancelado', 407.63, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1805', 'Elena Anexo', 'pendente', 248.05, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5123', 'Fábio Anexo', 'cancelado', 111.23, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1483', 'Gisele Anexo', 'cancelado', 474.83, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4971bfa58f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4712', 'Hugo Anexo', 'ativo', 417.12, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4971bfa58f');
