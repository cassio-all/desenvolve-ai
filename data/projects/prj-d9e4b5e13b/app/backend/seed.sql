-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d9e4b5e13b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8198', 'Ana Colaborador', 'concluido', 341.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7046', 'Bruno Colaborador', 'concluido', 210.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3394', 'Carla Colaborador', 'concluido', 433.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5883', 'Diego Colaborador', 'cancelado', 88.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6591', 'Elena Colaborador', 'cancelado', 365.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6518', 'Fábio Colaborador', 'concluido', 95.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2965', 'Gisele Colaborador', 'pendente', 349.65, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3094', 'Hugo Colaborador', 'concluido', 420.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2871', 'Ana Solicitacao', 'cancelado', 58.71, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-54871', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1212', 'Bruno Solicitacao', 'ativo', 252.12, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-24212', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8719', 'Carla Solicitacao', 'cancelado', 317.19, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-30719', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5962', 'Diego Solicitacao', 'concluido', 69.62, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-05962', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8737', 'Elena Solicitacao', 'pendente', 377.37, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-86737', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8775', 'Fábio Solicitacao', 'cancelado', 87.75, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-07775', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1107', 'Gisele Solicitacao', 'cancelado', 81.07, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-07107', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5670', 'Hugo Solicitacao', 'concluido', 306.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d9e4b5e13b', 'REF-79670', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7674', 'Ana Aprovacao', 'concluido', 326.74, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1532', 'Bruno Aprovacao', 'ativo', 345.32, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5875', 'Carla Aprovacao', 'cancelado', 258.75, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9752', 'Diego Aprovacao', 'ativo', 477.52, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9282', 'Elena Aprovacao', 'concluido', 312.82, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7318', 'Fábio Aprovacao', 'concluido', 483.18, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6034', 'Gisele Aprovacao', 'concluido', 500.34, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1786', 'Hugo Aprovacao', 'concluido', 387.86, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3808', 'Ana Anexo', 'ativo', 418.08, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3276', 'Bruno Anexo', 'ativo', 202.76, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7975', 'Carla Anexo', 'cancelado', 299.75, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3940', 'Diego Anexo', 'ativo', 199.4, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1415', 'Elena Anexo', 'cancelado', 464.15, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3122', 'Fábio Anexo', 'concluido', 221.22, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7933', 'Gisele Anexo', 'pendente', 99.33, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4641', 'Hugo Anexo', 'pendente', 456.41, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d9e4b5e13b');
