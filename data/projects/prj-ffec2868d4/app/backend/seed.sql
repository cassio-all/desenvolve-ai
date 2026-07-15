-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ffec2868d4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4412', 'Ana Colaborador', 'ativo', 394.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5647', 'Bruno Colaborador', 'cancelado', 36.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9497', 'Carla Colaborador', 'pendente', 474.97, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5044', 'Diego Colaborador', 'ativo', 310.44, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5092', 'Elena Colaborador', 'ativo', 250.92, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8969', 'Fábio Colaborador', 'pendente', 249.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6157', 'Gisele Colaborador', 'pendente', 321.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4034', 'Hugo Colaborador', 'concluido', 310.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3247', 'Ana Solicitacao', 'cancelado', 412.47, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-40247', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5747', 'Bruno Solicitacao', 'cancelado', 417.47, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-90747', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1600', 'Carla Solicitacao', 'ativo', 276.0, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-26600', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3778', 'Diego Solicitacao', 'concluido', 257.78, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-24778', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3026', 'Elena Solicitacao', 'concluido', 310.26, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-80026', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6050', 'Fábio Solicitacao', 'concluido', 180.5, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-17050', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2555', 'Gisele Solicitacao', 'cancelado', 275.55, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-76555', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2618', 'Hugo Solicitacao', 'concluido', 506.18, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ffec2868d4', 'REF-99618', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7043', 'Ana Aprovacao', 'cancelado', 140.43, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9095', 'Bruno Aprovacao', 'cancelado', 470.95, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2218', 'Carla Aprovacao', 'concluido', 82.18, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9048', 'Diego Aprovacao', 'ativo', 240.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8398', 'Elena Aprovacao', 'concluido', 423.98, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5285', 'Fábio Aprovacao', 'pendente', 222.85, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9729', 'Gisele Aprovacao', 'pendente', 27.29, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1693', 'Hugo Aprovacao', 'pendente', 96.93, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ffec2868d4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5714', 'Ana Anexo', 'concluido', 297.14, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6342', 'Bruno Anexo', 'concluido', 263.42, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9438', 'Carla Anexo', 'concluido', 404.38, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3189', 'Diego Anexo', 'pendente', 461.89, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2140', 'Elena Anexo', 'ativo', 141.4, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6761', 'Fábio Anexo', 'pendente', 257.61, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6178', 'Gisele Anexo', 'concluido', 241.78, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ffec2868d4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9588', 'Hugo Anexo', 'ativo', 375.88, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ffec2868d4');
