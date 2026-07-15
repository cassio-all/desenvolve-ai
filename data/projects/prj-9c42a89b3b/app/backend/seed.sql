-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9c42a89b3b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3528', 'Ana Colaborador', 'ativo', 245.28, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7453', 'Bruno Colaborador', 'pendente', 324.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5803', 'Carla Colaborador', 'cancelado', 348.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2805', 'Diego Colaborador', 'pendente', 288.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5566', 'Elena Colaborador', 'concluido', 125.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2524', 'Fábio Colaborador', 'ativo', 95.24, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3570', 'Gisele Colaborador', 'concluido', 195.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2522', 'Hugo Colaborador', 'concluido', 165.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8953', 'Ana Solicitacao', 'pendente', 169.53, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-15953', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1286', 'Bruno Solicitacao', 'concluido', 52.86, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-54286', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2989', 'Carla Solicitacao', 'pendente', 269.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-25989', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1150', 'Diego Solicitacao', 'concluido', 121.5, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-61150', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1341', 'Elena Solicitacao', 'pendente', 73.41, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-56341', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8267', 'Fábio Solicitacao', 'cancelado', 212.67, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-20267', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9559', 'Gisele Solicitacao', 'cancelado', 255.59, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-74559', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5428', 'Hugo Solicitacao', 'ativo', 114.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9c42a89b3b', 'REF-60428', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8304', 'Ana Aprovacao', 'ativo', 263.04, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1487', 'Bruno Aprovacao', 'cancelado', 244.87, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4456', 'Carla Aprovacao', 'ativo', 44.56, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8365', 'Diego Aprovacao', 'pendente', 433.65, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8857', 'Elena Aprovacao', 'pendente', 328.57, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3296', 'Fábio Aprovacao', 'ativo', 232.96, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2322', 'Gisele Aprovacao', 'concluido', 173.22, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7095', 'Hugo Aprovacao', 'cancelado', 430.95, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9c42a89b3b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6348', 'Ana Anexo', 'ativo', 363.48, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5710', 'Bruno Anexo', 'concluido', 87.1, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7041', 'Carla Anexo', 'pendente', 40.41, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5201', 'Diego Anexo', 'pendente', 362.01, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1045', 'Elena Anexo', 'pendente', 440.45, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8868', 'Fábio Anexo', 'ativo', 398.68, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8229', 'Gisele Anexo', 'pendente', 282.29, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1047', 'Hugo Anexo', 'cancelado', 300.47, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9c42a89b3b');
