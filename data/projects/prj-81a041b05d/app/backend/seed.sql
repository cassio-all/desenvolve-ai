-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-81a041b05d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4600', 'Ana Colaborador', 'ativo', 286.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-81a041b05d', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1596', 'Bruno Colaborador', 'ativo', 245.96, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-81a041b05d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9630', 'Carla Colaborador', 'concluido', 386.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-81a041b05d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8017', 'Diego Colaborador', 'pendente', 140.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-81a041b05d', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9157', 'Elena Colaborador', 'pendente', 261.57, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-81a041b05d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7318', 'Fábio Colaborador', 'concluido', 183.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-81a041b05d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1255', 'Gisele Colaborador', 'cancelado', 12.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-81a041b05d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5381', 'Hugo Colaborador', 'pendente', 403.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-81a041b05d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1986', 'Ana Solicitacao', 'concluido', 269.86, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-75986', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8629', 'Bruno Solicitacao', 'pendente', 306.29, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-29629', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6397', 'Carla Solicitacao', 'pendente', 83.97, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-57397', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9556', 'Diego Solicitacao', 'ativo', 55.56, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-54556', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1342', 'Elena Solicitacao', 'concluido', 13.42, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-50342', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1710', 'Fábio Solicitacao', 'concluido', 507.1, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-49710', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8389', 'Gisele Solicitacao', 'pendente', 433.89, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-92389', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3863', 'Hugo Solicitacao', 'cancelado', 328.63, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-81a041b05d', 'REF-81863', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9946', 'Ana Aprovacao', 'concluido', 319.46, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4992', 'Bruno Aprovacao', 'ativo', 319.92, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1451', 'Carla Aprovacao', 'cancelado', 34.51, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4474', 'Diego Aprovacao', 'concluido', 434.74, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8261', 'Elena Aprovacao', 'pendente', 472.61, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9219', 'Fábio Aprovacao', 'cancelado', 352.19, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5836', 'Gisele Aprovacao', 'ativo', 438.36, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2780', 'Hugo Aprovacao', 'ativo', 337.8, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-81a041b05d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2099', 'Ana Anexo', 'cancelado', 200.99, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9483', 'Bruno Anexo', 'cancelado', 134.83, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1177', 'Carla Anexo', 'pendente', 81.77, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9943', 'Diego Anexo', 'cancelado', 229.43, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4608', 'Elena Anexo', 'ativo', 46.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4055', 'Fábio Anexo', 'cancelado', 390.55, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1508', 'Gisele Anexo', 'ativo', 345.08, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-81a041b05d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1776', 'Hugo Anexo', 'ativo', 317.76, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-81a041b05d');
