-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2e7f6b96ae
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2562', 'Ana Colaborador', 'concluido', 25.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9804', 'Bruno Colaborador', 'ativo', 268.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5584', 'Carla Colaborador', 'ativo', 425.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1764', 'Diego Colaborador', 'ativo', 377.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3866', 'Elena Colaborador', 'concluido', 228.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3919', 'Fábio Colaborador', 'cancelado', 389.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5954', 'Gisele Colaborador', 'concluido', 359.54, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5992', 'Hugo Colaborador', 'ativo', 419.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1970', 'Ana Solicitacao', 'concluido', 19.7, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-00970', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8855', 'Bruno Solicitacao', 'cancelado', 98.55, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-08855', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3360', 'Carla Solicitacao', 'ativo', 113.6, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-10360', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9783', 'Diego Solicitacao', 'cancelado', 347.83, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-83783', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1935', 'Elena Solicitacao', 'cancelado', 279.35, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-26935', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9310', 'Fábio Solicitacao', 'concluido', 353.1, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-84310', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9985', 'Gisele Solicitacao', 'pendente', 169.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-65985', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3666', 'Hugo Solicitacao', 'concluido', 286.66, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-2e7f6b96ae', 'REF-77666', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5706', 'Ana Aprovacao', 'concluido', 397.06, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6216', 'Bruno Aprovacao', 'ativo', 462.16, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2487', 'Carla Aprovacao', 'cancelado', 104.87, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9364', 'Diego Aprovacao', 'ativo', 83.64, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1717', 'Elena Aprovacao', 'pendente', 137.17, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9231', 'Fábio Aprovacao', 'cancelado', 452.31, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4151', 'Gisele Aprovacao', 'cancelado', 191.51, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2292', 'Hugo Aprovacao', 'ativo', 222.92, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6813', 'Ana Anexo', 'pendente', 448.13, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3068', 'Bruno Anexo', 'ativo', 310.68, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6375', 'Carla Anexo', 'cancelado', 443.75, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2002', 'Diego Anexo', 'concluido', 120.02, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8264', 'Elena Anexo', 'ativo', 502.64, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4228', 'Fábio Anexo', 'ativo', 402.28, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2787', 'Gisele Anexo', 'cancelado', 277.87, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8716', 'Hugo Anexo', 'ativo', 97.16, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-2e7f6b96ae');
