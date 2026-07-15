-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9d72a3fee9
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2123', 'Ana Colaborador', 'cancelado', 301.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6029', 'Bruno Colaborador', 'pendente', 220.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5747', 'Carla Colaborador', 'cancelado', 237.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5605', 'Diego Colaborador', 'pendente', 96.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6910', 'Elena Colaborador', 'concluido', 349.1, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7279', 'Fábio Colaborador', 'cancelado', 42.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1971', 'Gisele Colaborador', 'cancelado', 249.71, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6657', 'Hugo Colaborador', 'pendente', 166.57, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8728', 'Ana Solicitacao', 'ativo', 347.28, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-83728', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5817', 'Bruno Solicitacao', 'pendente', 228.17, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-21817', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3483', 'Carla Solicitacao', 'cancelado', 124.83, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-61483', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6535', 'Diego Solicitacao', 'cancelado', 135.35, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-62535', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4194', 'Elena Solicitacao', 'concluido', 11.94, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-00194', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8332', 'Fábio Solicitacao', 'ativo', 23.32, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-01332', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1727', 'Gisele Solicitacao', 'cancelado', 97.27, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-08727', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3557', 'Hugo Solicitacao', 'pendente', 85.57, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9d72a3fee9', 'REF-57557', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9713', 'Ana Aprovacao', 'pendente', 487.13, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7343', 'Bruno Aprovacao', 'cancelado', 433.43, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8358', 'Carla Aprovacao', 'concluido', 163.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6274', 'Diego Aprovacao', 'concluido', 332.74, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7303', 'Elena Aprovacao', 'cancelado', 293.03, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2659', 'Fábio Aprovacao', 'cancelado', 326.59, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3111', 'Gisele Aprovacao', 'cancelado', 501.11, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1243', 'Hugo Aprovacao', 'cancelado', 212.43, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9d72a3fee9');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6911', 'Ana Anexo', 'cancelado', 119.11, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8479', 'Bruno Anexo', 'cancelado', 474.79, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7428', 'Carla Anexo', 'ativo', 184.28, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9637', 'Diego Anexo', 'pendente', 56.37, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1123', 'Elena Anexo', 'cancelado', 171.23, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2920', 'Fábio Anexo', 'ativo', 129.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8960', 'Gisele Anexo', 'ativo', 239.6, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3602', 'Hugo Anexo', 'concluido', 466.02, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9d72a3fee9');
