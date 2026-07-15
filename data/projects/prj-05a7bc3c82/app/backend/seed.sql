-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-05a7bc3c82
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9025', 'Ana Colaborador', 'pendente', 170.25, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7803', 'Bruno Colaborador', 'cancelado', 398.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6390', 'Carla Colaborador', 'concluido', 113.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8176', 'Diego Colaborador', 'ativo', 291.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1313', 'Elena Colaborador', 'pendente', 163.13, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9728', 'Fábio Colaborador', 'ativo', 487.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3016', 'Gisele Colaborador', 'ativo', 230.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8455', 'Hugo Colaborador', 'cancelado', 384.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2195', 'Ana Solicitacao', 'cancelado', 431.95, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-92195', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4802', 'Bruno Solicitacao', 'concluido', 348.02, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-83802', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9620', 'Carla Solicitacao', 'ativo', 366.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-85620', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5189', 'Diego Solicitacao', 'pendente', 41.89, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-03189', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5301', 'Elena Solicitacao', 'pendente', 33.01, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-02301', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6181', 'Fábio Solicitacao', 'pendente', 41.81, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-53181', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3542', 'Gisele Solicitacao', 'concluido', 65.42, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-55542', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4859', 'Hugo Solicitacao', 'cancelado', 308.59, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-05a7bc3c82', 'REF-79859', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7221', 'Ana Aprovacao', 'pendente', 432.21, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7068', 'Bruno Aprovacao', 'ativo', 130.68, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7434', 'Carla Aprovacao', 'concluido', 234.34, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8801', 'Diego Aprovacao', 'pendente', 98.01, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5020', 'Elena Aprovacao', 'ativo', 250.2, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8589', 'Fábio Aprovacao', 'pendente', 395.89, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6025', 'Gisele Aprovacao', 'pendente', 170.25, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5736', 'Hugo Aprovacao', 'ativo', 237.36, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-05a7bc3c82');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7279', 'Ana Anexo', 'cancelado', 202.79, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3514', 'Bruno Anexo', 'concluido', 235.14, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4236', 'Carla Anexo', 'ativo', 142.36, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1441', 'Diego Anexo', 'pendente', 234.41, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1257', 'Elena Anexo', 'pendente', 112.57, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9307', 'Fábio Anexo', 'cancelado', 63.07, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6245', 'Gisele Anexo', 'pendente', 372.45, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1377', 'Hugo Anexo', 'pendente', 393.77, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-05a7bc3c82');
