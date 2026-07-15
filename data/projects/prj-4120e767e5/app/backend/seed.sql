-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4120e767e5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4229', 'Ana Colaborador', 'pendente', 462.29, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4120e767e5', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1580', 'Bruno Colaborador', 'ativo', 125.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4120e767e5', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8592', 'Carla Colaborador', 'ativo', 485.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4120e767e5', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7253', 'Diego Colaborador', 'pendente', 322.53, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4120e767e5', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8349', 'Elena Colaborador', 'pendente', 473.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4120e767e5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4790', 'Fábio Colaborador', 'concluido', 17.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4120e767e5', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7034', 'Gisele Colaborador', 'concluido', 330.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4120e767e5', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4092', 'Hugo Colaborador', 'ativo', 80.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4120e767e5', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9943', 'Ana Solicitacao', 'cancelado', 449.43, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-43943', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7456', 'Bruno Solicitacao', 'ativo', 194.56, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-68456', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3006', 'Carla Solicitacao', 'concluido', 120.06, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-61006', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3393', 'Diego Solicitacao', 'pendente', 13.93, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-50393', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3129', 'Elena Solicitacao', 'pendente', 61.29, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-05129', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2018', 'Fábio Solicitacao', 'concluido', 300.18, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-29018', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9406', 'Gisele Solicitacao', 'concluido', 414.06, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-90406', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7835', 'Hugo Solicitacao', 'cancelado', 358.35, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4120e767e5', 'REF-34835', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7262', 'Ana Aprovacao', 'concluido', 232.62, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4873', 'Bruno Aprovacao', 'pendente', 98.73, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6293', 'Carla Aprovacao', 'pendente', 162.93, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3237', 'Diego Aprovacao', 'pendente', 72.37, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9345', 'Elena Aprovacao', 'pendente', 243.45, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8337', 'Fábio Aprovacao', 'pendente', 273.37, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9078', 'Gisele Aprovacao', 'concluido', 170.78, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5708', 'Hugo Aprovacao', 'ativo', 377.08, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4120e767e5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3792', 'Ana Anexo', 'ativo', 307.92, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1652', 'Bruno Anexo', 'ativo', 16.52, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1162', 'Carla Anexo', 'concluido', 481.62, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2808', 'Diego Anexo', 'ativo', 188.08, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9247', 'Elena Anexo', 'cancelado', 132.47, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1351', 'Fábio Anexo', 'cancelado', 433.51, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6415', 'Gisele Anexo', 'cancelado', 84.15, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4120e767e5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2733', 'Hugo Anexo', 'pendente', 77.33, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4120e767e5');
