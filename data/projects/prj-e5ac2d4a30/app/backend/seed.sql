-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e5ac2d4a30
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9766', 'Ana Colaborador', 'concluido', 157.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7500', 'Bruno Colaborador', 'ativo', 175.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2047', 'Carla Colaborador', 'cancelado', 330.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3661', 'Diego Colaborador', 'pendente', 166.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7629', 'Elena Colaborador', 'pendente', 376.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7599', 'Fábio Colaborador', 'cancelado', 395.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2885', 'Gisele Colaborador', 'pendente', 338.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4039', 'Hugo Colaborador', 'cancelado', 300.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3709', 'Ana Solicitacao', 'pendente', 97.09, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-58709', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1003', 'Bruno Solicitacao', 'cancelado', 460.03, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-45003', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5872', 'Carla Solicitacao', 'ativo', 358.72, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-84872', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2859', 'Diego Solicitacao', 'cancelado', 258.59, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-24859', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7318', 'Elena Solicitacao', 'concluido', 63.18, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-05318', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9612', 'Fábio Solicitacao', 'ativo', 116.12, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-60612', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6343', 'Gisele Solicitacao', 'cancelado', 273.43, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-76343', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7258', 'Hugo Solicitacao', 'concluido', 262.58, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e5ac2d4a30', 'REF-75258', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8318', 'Ana Aprovacao', 'concluido', 313.18, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9637', 'Bruno Aprovacao', 'pendente', 166.37, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2957', 'Carla Aprovacao', 'pendente', 309.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2641', 'Diego Aprovacao', 'pendente', 346.41, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5490', 'Elena Aprovacao', 'concluido', 284.9, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9026', 'Fábio Aprovacao', 'concluido', 410.26, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7768', 'Gisele Aprovacao', 'ativo', 497.68, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9312', 'Hugo Aprovacao', 'ativo', 433.12, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1070', 'Ana Anexo', 'concluido', 310.7, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3732', 'Bruno Anexo', 'ativo', 87.32, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9196', 'Carla Anexo', 'ativo', 451.96, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8626', 'Diego Anexo', 'concluido', 106.26, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7053', 'Elena Anexo', 'pendente', 500.53, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7358', 'Fábio Anexo', 'concluido', 253.58, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5941', 'Gisele Anexo', 'pendente', 379.41, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4642', 'Hugo Anexo', 'concluido', 356.42, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e5ac2d4a30');
