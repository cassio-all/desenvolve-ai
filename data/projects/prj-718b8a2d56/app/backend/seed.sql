-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-718b8a2d56
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3186', 'Ana Colaborador', 'concluido', 321.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8574', 'Bruno Colaborador', 'concluido', 95.74, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5409', 'Carla Colaborador', 'pendente', 34.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2863', 'Diego Colaborador', 'cancelado', 498.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8890', 'Elena Colaborador', 'concluido', 268.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1423', 'Fábio Colaborador', 'cancelado', 404.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7156', 'Gisele Colaborador', 'ativo', 201.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1100', 'Hugo Colaborador', 'ativo', 271.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6175', 'Ana Solicitacao', 'cancelado', 351.75, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-34175', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5933', 'Bruno Solicitacao', 'pendente', 89.33, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-57933', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9399', 'Carla Solicitacao', 'cancelado', 243.99, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-73399', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9070', 'Diego Solicitacao', 'concluido', 180.7, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-67070', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3299', 'Elena Solicitacao', 'cancelado', 312.99, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-30299', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4027', 'Fábio Solicitacao', 'cancelado', 240.27, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-23027', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9437', 'Gisele Solicitacao', 'pendente', 254.37, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-74437', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6089', 'Hugo Solicitacao', 'pendente', 380.89, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-718b8a2d56', 'REF-87089', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2880', 'Ana Aprovacao', 'ativo', 228.8, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6857', 'Bruno Aprovacao', 'pendente', 398.57, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8757', 'Carla Aprovacao', 'pendente', 47.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4079', 'Diego Aprovacao', 'cancelado', 280.79, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8765', 'Elena Aprovacao', 'pendente', 17.65, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1089', 'Fábio Aprovacao', 'pendente', 220.89, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8360', 'Gisele Aprovacao', 'ativo', 343.6, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1323', 'Hugo Aprovacao', 'cancelado', 223.23, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-718b8a2d56');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5408', 'Ana Anexo', 'ativo', 264.08, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1469', 'Bruno Anexo', 'pendente', 234.69, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9979', 'Carla Anexo', 'cancelado', 69.79, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1065', 'Diego Anexo', 'pendente', 390.65, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8714', 'Elena Anexo', 'concluido', 187.14, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4386', 'Fábio Anexo', 'concluido', 213.86, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5717', 'Gisele Anexo', 'pendente', 337.17, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-718b8a2d56');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9674', 'Hugo Anexo', 'concluido', 326.74, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-718b8a2d56');
