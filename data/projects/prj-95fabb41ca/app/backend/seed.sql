-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-95fabb41ca
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4036', 'Ana Colaborador', 'ativo', 110.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6576', 'Bruno Colaborador', 'ativo', 285.76, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6830', 'Carla Colaborador', 'concluido', 308.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4064', 'Diego Colaborador', 'ativo', 190.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1813', 'Elena Colaborador', 'pendente', 508.13, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4961', 'Fábio Colaborador', 'pendente', 309.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1089', 'Gisele Colaborador', 'pendente', 320.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8306', 'Hugo Colaborador', 'concluido', 53.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3086', 'Ana Solicitacao', 'concluido', 80.86, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-07086', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6212', 'Bruno Solicitacao', 'ativo', 432.12, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-92212', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9689', 'Carla Solicitacao', 'pendente', 396.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-38689', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1652', 'Diego Solicitacao', 'ativo', 496.52, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-48652', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7121', 'Elena Solicitacao', 'pendente', 431.21, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-42121', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7567', 'Fábio Solicitacao', 'cancelado', 85.67, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-57567', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1056', 'Gisele Solicitacao', 'ativo', 240.56, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-73056', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5963', 'Hugo Solicitacao', 'cancelado', 99.63, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-95fabb41ca', 'REF-08963', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7024', 'Ana Aprovacao', 'ativo', 40.24, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5591', 'Bruno Aprovacao', 'cancelado', 475.91, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3676', 'Carla Aprovacao', 'ativo', 166.76, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7508', 'Diego Aprovacao', 'ativo', 95.08, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4968', 'Elena Aprovacao', 'ativo', 199.68, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2828', 'Fábio Aprovacao', 'ativo', 438.28, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1364', 'Gisele Aprovacao', 'ativo', 453.64, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1423', 'Hugo Aprovacao', 'cancelado', 474.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-95fabb41ca');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6973', 'Ana Anexo', 'pendente', 59.73, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3541', 'Bruno Anexo', 'pendente', 195.41, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3297', 'Carla Anexo', 'pendente', 282.97, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5544', 'Diego Anexo', 'ativo', 295.44, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6600', 'Elena Anexo', 'ativo', 386.0, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1534', 'Fábio Anexo', 'concluido', 335.34, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1146', 'Gisele Anexo', 'concluido', 201.46, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-95fabb41ca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1176', 'Hugo Anexo', 'ativo', 321.76, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-95fabb41ca');
