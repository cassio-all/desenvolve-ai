-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-979e3f8a45
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4508', 'Ana Colaborador', 'ativo', 365.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4985', 'Bruno Colaborador', 'pendente', 179.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4392', 'Carla Colaborador', 'ativo', 323.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7045', 'Diego Colaborador', 'pendente', 80.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2322', 'Elena Colaborador', 'concluido', 363.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9066', 'Fábio Colaborador', 'concluido', 230.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6372', 'Gisele Colaborador', 'ativo', 183.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1763', 'Hugo Colaborador', 'cancelado', 67.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6295', 'Ana Solicitacao', 'cancelado', 352.95, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-84295', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6073', 'Bruno Solicitacao', 'pendente', 330.73, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-32073', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3709', 'Carla Solicitacao', 'pendente', 277.09, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-26709', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2932', 'Diego Solicitacao', 'ativo', 169.32, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-15932', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3674', 'Elena Solicitacao', 'concluido', 16.74, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-00674', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2857', 'Fábio Solicitacao', 'pendente', 298.57, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-78857', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3135', 'Gisele Solicitacao', 'cancelado', 381.35, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-37135', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7085', 'Hugo Solicitacao', 'pendente', 340.85, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-979e3f8a45', 'REF-83085', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9353', 'Ana Aprovacao', 'pendente', 423.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4547', 'Bruno Aprovacao', 'cancelado', 485.47, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2511', 'Carla Aprovacao', 'cancelado', 115.11, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2609', 'Diego Aprovacao', 'pendente', 266.09, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8409', 'Elena Aprovacao', 'pendente', 414.09, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6824', 'Fábio Aprovacao', 'ativo', 198.24, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8269', 'Gisele Aprovacao', 'pendente', 262.69, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3632', 'Hugo Aprovacao', 'ativo', 456.32, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-979e3f8a45');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1026', 'Ana Anexo', 'concluido', 240.26, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6203', 'Bruno Anexo', 'cancelado', 112.03, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6818', 'Carla Anexo', 'concluido', 168.18, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2992', 'Diego Anexo', 'ativo', 409.92, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9508', 'Elena Anexo', 'ativo', 335.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1456', 'Fábio Anexo', 'ativo', 454.56, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9621', 'Gisele Anexo', 'pendente', 426.21, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-979e3f8a45');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6141', 'Hugo Anexo', 'pendente', 21.41, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-979e3f8a45');
