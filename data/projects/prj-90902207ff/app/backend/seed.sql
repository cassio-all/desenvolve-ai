-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-90902207ff
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7365', 'Ana Colaborador', 'pendente', 233.65, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-90902207ff', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4878', 'Bruno Colaborador', 'concluido', 438.78, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-90902207ff', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6969', 'Carla Colaborador', 'pendente', 169.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-90902207ff', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5278', 'Diego Colaborador', 'concluido', 42.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-90902207ff', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6646', 'Elena Colaborador', 'concluido', 16.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-90902207ff', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1675', 'Fábio Colaborador', 'cancelado', 76.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-90902207ff', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1743', 'Gisele Colaborador', 'cancelado', 137.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-90902207ff', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5245', 'Hugo Colaborador', 'pendente', 382.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-90902207ff', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5077', 'Ana Solicitacao', 'pendente', 260.77, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-25077', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2263', 'Bruno Solicitacao', 'cancelado', 342.63, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-33263', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1902', 'Carla Solicitacao', 'concluido', 119.02, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-10902', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9882', 'Diego Solicitacao', 'concluido', 68.82, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-05882', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8228', 'Elena Solicitacao', 'ativo', 12.28, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-50228', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8581', 'Fábio Solicitacao', 'pendente', 35.81, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-52581', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2082', 'Gisele Solicitacao', 'concluido', 100.82, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-59082', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8609', 'Hugo Solicitacao', 'pendente', 416.09, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-90902207ff', 'REF-40609', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8847', 'Ana Aprovacao', 'cancelado', 418.47, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6109', 'Bruno Aprovacao', 'pendente', 381.09, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5352', 'Carla Aprovacao', 'ativo', 423.52, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9351', 'Diego Aprovacao', 'cancelado', 233.51, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2686', 'Elena Aprovacao', 'concluido', 496.86, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2714', 'Fábio Aprovacao', 'concluido', 87.14, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3997', 'Gisele Aprovacao', 'pendente', 479.97, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5637', 'Hugo Aprovacao', 'pendente', 396.37, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-90902207ff');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5447', 'Ana Anexo', 'cancelado', 174.47, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8145', 'Bruno Anexo', 'pendente', 71.45, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6206', 'Carla Anexo', 'concluido', 412.06, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6309', 'Diego Anexo', 'pendente', 433.09, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6995', 'Elena Anexo', 'cancelado', 499.95, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4777', 'Fábio Anexo', 'pendente', 397.77, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4072', 'Gisele Anexo', 'ativo', 360.72, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-90902207ff');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3813', 'Hugo Anexo', 'pendente', 308.13, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-90902207ff');
