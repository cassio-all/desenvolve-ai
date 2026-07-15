-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-92181733de
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7803', 'Ana Colaborador', 'cancelado', 78.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-92181733de', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9908', 'Bruno Colaborador', 'ativo', 259.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-92181733de', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7987', 'Carla Colaborador', 'cancelado', 459.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-92181733de', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8582', 'Diego Colaborador', 'concluido', 85.82, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-92181733de', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9414', 'Elena Colaborador', 'concluido', 164.14, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-92181733de', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4285', 'Fábio Colaborador', 'pendente', 452.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-92181733de', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9572', 'Gisele Colaborador', 'ativo', 395.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-92181733de', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1725', 'Hugo Colaborador', 'pendente', 187.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-92181733de', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9333', 'Ana Solicitacao', 'pendente', 73.33, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-06333', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3615', 'Bruno Solicitacao', 'cancelado', 196.15, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-68615', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5354', 'Carla Solicitacao', 'concluido', 343.54, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-83354', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6342', 'Diego Solicitacao', 'concluido', 223.42, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-71342', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4649', 'Elena Solicitacao', 'pendente', 236.49, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-72649', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1097', 'Fábio Solicitacao', 'pendente', 400.97, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-39097', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4678', 'Gisele Solicitacao', 'concluido', 416.78, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-90678', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8834', 'Hugo Solicitacao', 'concluido', 208.34, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-92181733de', 'REF-69834', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1784', 'Ana Aprovacao', 'ativo', 347.84, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1707', 'Bruno Aprovacao', 'cancelado', 307.07, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1530', 'Carla Aprovacao', 'concluido', 15.3, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5139', 'Diego Aprovacao', 'cancelado', 341.39, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8149', 'Elena Aprovacao', 'pendente', 181.49, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7163', 'Fábio Aprovacao', 'cancelado', 201.63, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2597', 'Gisele Aprovacao', 'pendente', 275.97, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9396', 'Hugo Aprovacao', 'ativo', 323.96, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-92181733de');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8727', 'Ana Anexo', 'cancelado', 467.27, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7355', 'Bruno Anexo', 'cancelado', 273.55, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5551', 'Carla Anexo', 'cancelado', 505.51, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1072', 'Diego Anexo', 'ativo', 340.72, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1546', 'Elena Anexo', 'concluido', 325.46, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4530', 'Fábio Anexo', 'concluido', 275.3, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7855', 'Gisele Anexo', 'cancelado', 418.55, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-92181733de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8666', 'Hugo Anexo', 'concluido', 166.66, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-92181733de');
