-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fb9005e6d0
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5373', 'Ana Colaborador', 'pendente', 293.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4255', 'Bruno Colaborador', 'cancelado', 402.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4534', 'Carla Colaborador', 'concluido', 235.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8098', 'Diego Colaborador', 'concluido', 430.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2661', 'Elena Colaborador', 'pendente', 96.61, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6647', 'Fábio Colaborador', 'cancelado', 286.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1463', 'Gisele Colaborador', 'cancelado', 174.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9340', 'Hugo Colaborador', 'ativo', 163.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1570', 'Ana Solicitacao', 'concluido', 205.7, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-69570', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9118', 'Bruno Solicitacao', 'concluido', 411.18, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-90118', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9622', 'Carla Solicitacao', 'concluido', 46.22, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-03622', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3804', 'Diego Solicitacao', 'ativo', 118.04, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-10804', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2377', 'Elena Solicitacao', 'pendente', 343.77, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-33377', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9780', 'Fábio Solicitacao', 'ativo', 317.8, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-80780', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2411', 'Gisele Solicitacao', 'cancelado', 184.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-17411', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1823', 'Hugo Solicitacao', 'cancelado', 228.23, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-fb9005e6d0', 'REF-71823', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3586', 'Ana Aprovacao', 'concluido', 285.86, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1574', 'Bruno Aprovacao', 'concluido', 335.74, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1068', 'Carla Aprovacao', 'ativo', 330.68, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4878', 'Diego Aprovacao', 'concluido', 468.78, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9756', 'Elena Aprovacao', 'ativo', 497.56, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2503', 'Fábio Aprovacao', 'cancelado', 125.03, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7610', 'Gisele Aprovacao', 'concluido', 386.1, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3699', 'Hugo Aprovacao', 'cancelado', 146.99, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-fb9005e6d0');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2769', 'Ana Anexo', 'pendente', 167.69, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5235', 'Bruno Anexo', 'cancelado', 252.35, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1244', 'Carla Anexo', 'ativo', 422.44, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4480', 'Diego Anexo', 'ativo', 294.8, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3968', 'Elena Anexo', 'ativo', 429.68, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7201', 'Fábio Anexo', 'pendente', 422.01, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4226', 'Gisele Anexo', 'concluido', 362.26, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2700', 'Hugo Anexo', 'ativo', 37.0, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-fb9005e6d0');
