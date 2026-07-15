-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-75352d54dd
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5598', 'Ana Colaborador', 'concluido', 415.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-75352d54dd', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5484', 'Bruno Colaborador', 'ativo', 404.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-75352d54dd', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6325', 'Carla Colaborador', 'pendente', 133.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-75352d54dd', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4825', 'Diego Colaborador', 'pendente', 258.25, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-75352d54dd', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5255', 'Elena Colaborador', 'cancelado', 452.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-75352d54dd', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9995', 'Fábio Colaborador', 'cancelado', 99.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-75352d54dd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1773', 'Gisele Colaborador', 'pendente', 137.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-75352d54dd', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8317', 'Hugo Colaborador', 'pendente', 193.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-75352d54dd', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5919', 'Ana Solicitacao', 'cancelado', 99.19, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-08919', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2390', 'Bruno Solicitacao', 'concluido', 113.9, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-60390', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6454', 'Carla Solicitacao', 'concluido', 384.54, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-37454', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5084', 'Diego Solicitacao', 'ativo', 240.84, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-23084', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7138', 'Elena Solicitacao', 'concluido', 231.38, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-72138', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4873', 'Fábio Solicitacao', 'pendente', 258.73, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-74873', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5672', 'Gisele Solicitacao', 'ativo', 116.72, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-10672', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3551', 'Hugo Solicitacao', 'cancelado', 175.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-75352d54dd', 'REF-16551', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8953', 'Ana Aprovacao', 'pendente', 389.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2728', 'Bruno Aprovacao', 'ativo', 437.28, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5781', 'Carla Aprovacao', 'pendente', 507.81, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9779', 'Diego Aprovacao', 'cancelado', 487.79, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2445', 'Elena Aprovacao', 'pendente', 314.45, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1403', 'Fábio Aprovacao', 'cancelado', 464.03, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6394', 'Gisele Aprovacao', 'concluido', 443.94, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1045', 'Hugo Aprovacao', 'pendente', 360.45, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-75352d54dd');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1490', 'Ana Anexo', 'concluido', 454.9, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5662', 'Bruno Anexo', 'concluido', 36.62, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6003', 'Carla Anexo', 'cancelado', 160.03, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6282', 'Diego Anexo', 'concluido', 252.82, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6565', 'Elena Anexo', 'pendente', 405.65, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3261', 'Fábio Anexo', 'pendente', 322.61, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3527', 'Gisele Anexo', 'cancelado', 75.27, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-75352d54dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9602', 'Hugo Anexo', 'concluido', 286.02, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-75352d54dd');
