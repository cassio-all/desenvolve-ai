-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-43122f293f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8769', 'Ana Colaborador', 'pendente', 117.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-43122f293f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2701', 'Bruno Colaborador', 'pendente', 267.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-43122f293f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1141', 'Carla Colaborador', 'pendente', 121.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-43122f293f', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8163', 'Diego Colaborador', 'cancelado', 481.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-43122f293f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8744', 'Elena Colaborador', 'ativo', 137.44, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-43122f293f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3153', 'Fábio Colaborador', 'pendente', 21.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-43122f293f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8926', 'Gisele Colaborador', 'concluido', 149.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-43122f293f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8633', 'Hugo Colaborador', 'pendente', 66.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-43122f293f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2633', 'Ana Solicitacao', 'pendente', 316.33, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-80633', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8878', 'Bruno Solicitacao', 'concluido', 98.78, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-58878', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3349', 'Carla Solicitacao', 'pendente', 433.49, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-92349', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9857', 'Diego Solicitacao', 'pendente', 218.57, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-70857', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7316', 'Elena Solicitacao', 'ativo', 433.16, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-42316', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1160', 'Fábio Solicitacao', 'ativo', 91.6, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-08160', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8324', 'Gisele Solicitacao', 'ativo', 73.24, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-56324', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9342', 'Hugo Solicitacao', 'concluido', 353.42, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-43122f293f', 'REF-34342', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9393', 'Ana Aprovacao', 'pendente', 323.93, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6707', 'Bruno Aprovacao', 'cancelado', 77.07, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4974', 'Carla Aprovacao', 'concluido', 49.74, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7663', 'Diego Aprovacao', 'cancelado', 356.63, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8394', 'Elena Aprovacao', 'concluido', 133.94, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4451', 'Fábio Aprovacao', 'cancelado', 464.51, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3696', 'Gisele Aprovacao', 'ativo', 286.96, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4580', 'Hugo Aprovacao', 'ativo', 505.8, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-43122f293f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4071', 'Ana Anexo', 'cancelado', 330.71, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1017', 'Bruno Anexo', 'pendente', 410.17, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1426', 'Carla Anexo', 'concluido', 394.26, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8611', 'Diego Anexo', 'cancelado', 386.11, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4817', 'Elena Anexo', 'pendente', 238.17, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7751', 'Fábio Anexo', 'cancelado', 357.51, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2016', 'Gisele Anexo', 'ativo', 330.16, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-43122f293f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5265', 'Hugo Anexo', 'pendente', 202.65, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-43122f293f');
