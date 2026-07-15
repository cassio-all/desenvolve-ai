-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-83d687f30a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1571', 'Ana Colaborador', 'cancelado', 445.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-83d687f30a', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7942', 'Bruno Colaborador', 'concluido', 409.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-83d687f30a', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7833', 'Carla Colaborador', 'pendente', 48.33, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-83d687f30a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2787', 'Diego Colaborador', 'cancelado', 307.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-83d687f30a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6006', 'Elena Colaborador', 'concluido', 110.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-83d687f30a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1506', 'Fábio Colaborador', 'concluido', 495.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-83d687f30a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4780', 'Gisele Colaborador', 'ativo', 397.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-83d687f30a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3229', 'Hugo Colaborador', 'pendente', 152.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-83d687f30a', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2760', 'Ana Solicitacao', 'ativo', 57.6, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-54760', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1269', 'Bruno Solicitacao', 'pendente', 52.69, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-54269', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2996', 'Carla Solicitacao', 'ativo', 319.96, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-30996', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6610', 'Diego Solicitacao', 'concluido', 176.1, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-66610', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9505', 'Elena Solicitacao', 'pendente', 445.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-93505', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4032', 'Fábio Solicitacao', 'ativo', 180.32, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-67032', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8747', 'Gisele Solicitacao', 'cancelado', 247.47, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-73747', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4583', 'Hugo Solicitacao', 'cancelado', 105.83, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-83d687f30a', 'REF-59583', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2645', 'Ana Aprovacao', 'pendente', 386.45, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2970', 'Bruno Aprovacao', 'concluido', 99.7, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1567', 'Carla Aprovacao', 'cancelado', 435.67, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1161', 'Diego Aprovacao', 'pendente', 251.61, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9168', 'Elena Aprovacao', 'ativo', 61.68, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3076', 'Fábio Aprovacao', 'ativo', 260.76, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4446', 'Gisele Aprovacao', 'concluido', 244.46, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7941', 'Hugo Aprovacao', 'pendente', 479.41, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-83d687f30a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8436', 'Ana Anexo', 'ativo', 494.36, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1460', 'Bruno Anexo', 'ativo', 484.6, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1502', 'Carla Anexo', 'concluido', 65.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6356', 'Diego Anexo', 'ativo', 503.56, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1109', 'Elena Anexo', 'pendente', 291.09, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3428', 'Fábio Anexo', 'ativo', 494.28, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6139', 'Gisele Anexo', 'cancelado', 191.39, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-83d687f30a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2257', 'Hugo Anexo', 'pendente', 332.57, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-83d687f30a');
