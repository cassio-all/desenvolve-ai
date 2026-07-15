-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e11e6b3ed2
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2486', 'Ana Colaborador', 'concluido', 274.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8707', 'Bruno Colaborador', 'cancelado', 17.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4816', 'Carla Colaborador', 'ativo', 498.16, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3614', 'Diego Colaborador', 'concluido', 356.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8398', 'Elena Colaborador', 'concluido', 293.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3137', 'Fábio Colaborador', 'pendente', 321.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6795', 'Gisele Colaborador', 'cancelado', 277.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7096', 'Hugo Colaborador', 'ativo', 390.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6006', 'Ana Solicitacao', 'concluido', 320.06, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-81006', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4104', 'Bruno Solicitacao', 'ativo', 431.04, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-42104', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4342', 'Carla Solicitacao', 'concluido', 263.42, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-75342', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2244', 'Diego Solicitacao', 'ativo', 212.44, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-20244', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1961', 'Elena Solicitacao', 'pendente', 499.61, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-48961', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9356', 'Fábio Solicitacao', 'ativo', 253.56, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-24356', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4308', 'Gisele Solicitacao', 'ativo', 163.08, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-65308', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9648', 'Hugo Solicitacao', 'ativo', 276.48, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e11e6b3ed2', 'REF-26648', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5574', 'Ana Aprovacao', 'concluido', 55.74, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2638', 'Bruno Aprovacao', 'concluido', 416.38, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5616', 'Carla Aprovacao', 'ativo', 206.16, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5234', 'Diego Aprovacao', 'concluido', 122.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8678', 'Elena Aprovacao', 'concluido', 196.78, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2233', 'Fábio Aprovacao', 'pendente', 42.33, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3600', 'Gisele Aprovacao', 'ativo', 176.0, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1231', 'Hugo Aprovacao', 'cancelado', 92.31, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7802', 'Ana Anexo', 'concluido', 78.02, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4551', 'Bruno Anexo', 'cancelado', 55.51, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1499', 'Carla Anexo', 'cancelado', 294.99, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1835', 'Diego Anexo', 'cancelado', 358.35, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1361', 'Elena Anexo', 'pendente', 383.61, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8950', 'Fábio Anexo', 'concluido', 389.5, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2604', 'Gisele Anexo', 'ativo', 316.04, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3267', 'Hugo Anexo', 'cancelado', 222.67, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e11e6b3ed2');
