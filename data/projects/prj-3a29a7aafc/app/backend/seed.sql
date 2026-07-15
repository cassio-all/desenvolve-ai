-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3a29a7aafc
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3304', 'Ana Colaborador', 'ativo', 73.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8161', 'Bruno Colaborador', 'pendente', 331.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3807', 'Carla Colaborador', 'cancelado', 208.07, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4703', 'Diego Colaborador', 'cancelado', 177.03, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9460', 'Elena Colaborador', 'ativo', 404.6, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3350', 'Fábio Colaborador', 'concluido', 293.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3828', 'Gisele Colaborador', 'ativo', 238.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1302', 'Hugo Colaborador', 'concluido', 103.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9634', 'Ana Solicitacao', 'concluido', 176.34, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-66634', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4391', 'Bruno Solicitacao', 'cancelado', 233.91, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-72391', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6750', 'Carla Solicitacao', 'concluido', 367.5, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-85750', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4191', 'Diego Solicitacao', 'cancelado', 61.91, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-05191', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3109', 'Elena Solicitacao', 'pendente', 181.09, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-17109', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8951', 'Fábio Solicitacao', 'cancelado', 149.51, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-13951', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2953', 'Gisele Solicitacao', 'pendente', 69.53, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-05953', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7070', 'Hugo Solicitacao', 'concluido', 210.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3a29a7aafc', 'REF-70070', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2633', 'Ana Aprovacao', 'pendente', 456.33, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3063', 'Bruno Aprovacao', 'cancelado', 400.63, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6463', 'Carla Aprovacao', 'cancelado', 414.63, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3417', 'Diego Aprovacao', 'pendente', 334.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5535', 'Elena Aprovacao', 'cancelado', 225.35, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8189', 'Fábio Aprovacao', 'pendente', 451.89, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9458', 'Gisele Aprovacao', 'concluido', 174.58, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5260', 'Hugo Aprovacao', 'ativo', 142.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3a29a7aafc');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3045', 'Ana Anexo', 'pendente', 420.45, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4808', 'Bruno Anexo', 'ativo', 458.08, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8223', 'Carla Anexo', 'cancelado', 352.23, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8347', 'Diego Anexo', 'cancelado', 93.47, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8057', 'Elena Anexo', 'pendente', 300.57, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3102', 'Fábio Anexo', 'concluido', 61.02, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3312', 'Gisele Anexo', 'ativo', 343.12, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3848', 'Hugo Anexo', 'ativo', 358.48, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3a29a7aafc');
