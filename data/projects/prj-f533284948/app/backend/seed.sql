-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f533284948
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2311', 'Ana Colaborador', 'cancelado', 383.11, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f533284948', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4492', 'Bruno Colaborador', 'ativo', 404.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f533284948', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3285', 'Carla Colaborador', 'pendente', 32.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f533284948', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4353', 'Diego Colaborador', 'pendente', 23.53, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f533284948', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3743', 'Elena Colaborador', 'cancelado', 187.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f533284948', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5849', 'Fábio Colaborador', 'pendente', 398.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f533284948', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2546', 'Gisele Colaborador', 'concluido', 305.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f533284948', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3167', 'Hugo Colaborador', 'cancelado', 401.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f533284948', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3387', 'Ana Solicitacao', 'cancelado', 283.87, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-77387', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5456', 'Bruno Solicitacao', 'ativo', 164.56, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-15456', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5622', 'Carla Solicitacao', 'concluido', 256.22, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-24622', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9888', 'Diego Solicitacao', 'ativo', 418.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-90888', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7872', 'Elena Solicitacao', 'ativo', 158.72, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-64872', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6767', 'Fábio Solicitacao', 'cancelado', 367.67, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-35767', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4899', 'Gisele Solicitacao', 'cancelado', 318.99, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-30899', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5886', 'Hugo Solicitacao', 'concluido', 338.86, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-f533284948', 'REF-32886', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2588', 'Ana Aprovacao', 'ativo', 365.88, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7138', 'Bruno Aprovacao', 'concluido', 421.38, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5070', 'Carla Aprovacao', 'concluido', 80.7, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3419', 'Diego Aprovacao', 'cancelado', 204.19, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5142', 'Elena Aprovacao', 'concluido', 71.42, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4160', 'Fábio Aprovacao', 'ativo', 151.6, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2845', 'Gisele Aprovacao', 'pendente', 68.45, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3662', 'Hugo Aprovacao', 'concluido', 56.62, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-f533284948');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3093', 'Ana Anexo', 'pendente', 190.93, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5163', 'Bruno Anexo', 'cancelado', 181.63, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8985', 'Carla Anexo', 'pendente', 349.85, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7637', 'Diego Anexo', 'pendente', 436.37, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1803', 'Elena Anexo', 'cancelado', 238.03, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6938', 'Fábio Anexo', 'concluido', 19.38, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6228', 'Gisele Anexo', 'ativo', 272.28, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-f533284948');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9212', 'Hugo Anexo', 'ativo', 42.12, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-f533284948');
