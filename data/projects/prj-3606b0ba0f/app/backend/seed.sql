-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3606b0ba0f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4619', 'Ana Colaborador', 'cancelado', 356.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6642', 'Bruno Colaborador', 'concluido', 456.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5746', 'Carla Colaborador', 'concluido', 67.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1745', 'Diego Colaborador', 'pendente', 107.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1986', 'Elena Colaborador', 'concluido', 359.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4980', 'Fábio Colaborador', 'ativo', 389.8, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4322', 'Gisele Colaborador', 'concluido', 343.22, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9462', 'Hugo Colaborador', 'concluido', 84.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5315', 'Ana Solicitacao', 'cancelado', 123.15, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-61315', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3159', 'Bruno Solicitacao', 'cancelado', 191.59, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-68159', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1805', 'Carla Solicitacao', 'pendente', 238.05, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-22805', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8826', 'Diego Solicitacao', 'concluido', 368.26, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-85826', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6503', 'Elena Solicitacao', 'cancelado', 25.03, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-01503', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8347', 'Fábio Solicitacao', 'cancelado', 213.47, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-20347', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6780', 'Gisele Solicitacao', 'ativo', 177.8, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-16780', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6845', 'Hugo Solicitacao', 'pendente', 248.45, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3606b0ba0f', 'REF-73845', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5198', 'Ana Aprovacao', 'concluido', 491.98, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3427', 'Bruno Aprovacao', 'cancelado', 244.27, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5146', 'Carla Aprovacao', 'concluido', 471.46, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8468', 'Diego Aprovacao', 'ativo', 104.68, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6755', 'Elena Aprovacao', 'cancelado', 487.55, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6493', 'Fábio Aprovacao', 'pendente', 244.93, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6613', 'Gisele Aprovacao', 'pendente', 96.13, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9731', 'Hugo Aprovacao', 'cancelado', 47.31, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3606b0ba0f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1334', 'Ana Anexo', 'concluido', 53.34, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8256', 'Bruno Anexo', 'ativo', 202.56, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1605', 'Carla Anexo', 'pendente', 496.05, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7627', 'Diego Anexo', 'cancelado', 416.27, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1104', 'Elena Anexo', 'ativo', 401.04, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1409', 'Fábio Anexo', 'pendente', 54.09, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5415', 'Gisele Anexo', 'cancelado', 34.15, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2252', 'Hugo Anexo', 'ativo', 12.52, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3606b0ba0f');
