-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b35f35ff4f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3461', 'Ana Colaborador', 'pendente', 304.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8693', 'Bruno Colaborador', 'pendente', 186.93, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3647', 'Carla Colaborador', 'cancelado', 226.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4051', 'Diego Colaborador', 'cancelado', 140.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7569', 'Elena Colaborador', 'pendente', 355.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3522', 'Fábio Colaborador', 'concluido', 465.22, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6529', 'Gisele Colaborador', 'pendente', 385.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6267', 'Hugo Colaborador', 'cancelado', 262.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9329', 'Ana Solicitacao', 'pendente', 483.29, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-47329', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5430', 'Bruno Solicitacao', 'concluido', 494.3, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-98430', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5286', 'Carla Solicitacao', 'concluido', 372.86, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-86286', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7138', 'Diego Solicitacao', 'concluido', 271.38, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-76138', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2048', 'Elena Solicitacao', 'ativo', 320.48, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-31048', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9484', 'Fábio Solicitacao', 'ativo', 314.84, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-30484', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5659', 'Gisele Solicitacao', 'cancelado', 336.59, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-32659', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8362', 'Hugo Solicitacao', 'concluido', 203.62, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b35f35ff4f', 'REF-69362', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4015', 'Ana Aprovacao', 'cancelado', 430.15, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8815', 'Bruno Aprovacao', 'cancelado', 178.15, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1810', 'Carla Aprovacao', 'concluido', 478.1, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1945', 'Diego Aprovacao', 'pendente', 19.45, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9808', 'Elena Aprovacao', 'ativo', 238.08, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9230', 'Fábio Aprovacao', 'concluido', 312.3, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1761', 'Gisele Aprovacao', 'pendente', 347.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9159', 'Hugo Aprovacao', 'cancelado', 271.59, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b35f35ff4f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3878', 'Ana Anexo', 'concluido', 148.78, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6497', 'Bruno Anexo', 'pendente', 414.97, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1667', 'Carla Anexo', 'cancelado', 296.67, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6991', 'Diego Anexo', 'cancelado', 169.91, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6305', 'Elena Anexo', 'pendente', 83.05, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8299', 'Fábio Anexo', 'cancelado', 112.99, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6486', 'Gisele Anexo', 'concluido', 334.86, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9711', 'Hugo Anexo', 'cancelado', 497.11, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b35f35ff4f');
