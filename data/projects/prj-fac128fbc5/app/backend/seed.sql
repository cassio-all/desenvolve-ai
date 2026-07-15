-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fac128fbc5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1189', 'Ana Colaborador', 'pendente', 121.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1029', 'Bruno Colaborador', 'pendente', 280.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7059', 'Carla Colaborador', 'cancelado', 500.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2827', 'Diego Colaborador', 'cancelado', 58.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6959', 'Elena Colaborador', 'cancelado', 239.59, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2219', 'Fábio Colaborador', 'cancelado', 212.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1001', 'Gisele Colaborador', 'pendente', 220.01, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3275', 'Hugo Colaborador', 'cancelado', 322.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7640', 'Ana Solicitacao', 'ativo', 326.4, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-81640', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5055', 'Bruno Solicitacao', 'cancelado', 20.55, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-51055', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9989', 'Carla Solicitacao', 'pendente', 89.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-07989', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2352', 'Diego Solicitacao', 'ativo', 13.52, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-50352', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3554', 'Elena Solicitacao', 'concluido', 265.54, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-25554', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8048', 'Fábio Solicitacao', 'ativo', 330.48, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-82048', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3340', 'Gisele Solicitacao', 'ativo', 283.4, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-27340', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7830', 'Hugo Solicitacao', 'concluido', 58.3, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-fac128fbc5', 'REF-54830', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4581', 'Ana Aprovacao', 'pendente', 325.81, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4950', 'Bruno Aprovacao', 'concluido', 169.5, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6403', 'Carla Aprovacao', 'cancelado', 64.03, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3773', 'Diego Aprovacao', 'pendente', 347.73, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4080', 'Elena Aprovacao', 'ativo', 220.8, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6466', 'Fábio Aprovacao', 'concluido', 144.66, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1949', 'Gisele Aprovacao', 'pendente', 309.49, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5781', 'Hugo Aprovacao', 'pendente', 57.81, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-fac128fbc5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3079', 'Ana Anexo', 'cancelado', 490.79, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8648', 'Bruno Anexo', 'ativo', 56.48, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5638', 'Carla Anexo', 'concluido', 366.38, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8038', 'Diego Anexo', 'concluido', 440.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8185', 'Elena Anexo', 'pendente', 241.85, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7690', 'Fábio Anexo', 'concluido', 266.9, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8538', 'Gisele Anexo', 'concluido', 405.38, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-fac128fbc5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8258', 'Hugo Anexo', 'concluido', 102.58, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-fac128fbc5');
