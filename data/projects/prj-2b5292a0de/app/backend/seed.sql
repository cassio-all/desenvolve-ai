-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2b5292a0de
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4471', 'Ana Colaborador', 'cancelado', 374.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9426', 'Bruno Colaborador', 'concluido', 404.26, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4881', 'Carla Colaborador', 'pendente', 268.81, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7206', 'Diego Colaborador', 'concluido', 72.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9613', 'Elena Colaborador', 'pendente', 426.13, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2821', 'Fábio Colaborador', 'pendente', 308.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5831', 'Gisele Colaborador', 'cancelado', 118.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5200', 'Hugo Colaborador', 'ativo', 182.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1978', 'Ana Solicitacao', 'concluido', 149.78, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-63978', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4705', 'Bruno Solicitacao', 'pendente', 117.05, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-10705', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3527', 'Carla Solicitacao', 'cancelado', 465.27, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-45527', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3096', 'Diego Solicitacao', 'ativo', 150.96, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-64096', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9275', 'Elena Solicitacao', 'cancelado', 482.75, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-97275', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5143', 'Fábio Solicitacao', 'cancelado', 241.43, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-23143', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4045', 'Gisele Solicitacao', 'pendente', 480.45, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-47045', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9329', 'Hugo Solicitacao', 'pendente', 223.29, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-2b5292a0de', 'REF-71329', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3006', 'Ana Aprovacao', 'concluido', 370.06, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9751', 'Bruno Aprovacao', 'cancelado', 317.51, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6586', 'Carla Aprovacao', 'concluido', 415.86, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7127', 'Diego Aprovacao', 'cancelado', 331.27, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1985', 'Elena Aprovacao', 'pendente', 409.85, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2574', 'Fábio Aprovacao', 'concluido', 205.74, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4765', 'Gisele Aprovacao', 'pendente', 357.65, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7342', 'Hugo Aprovacao', 'concluido', 73.42, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-2b5292a0de');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5748', 'Ana Anexo', 'ativo', 47.48, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6082', 'Bruno Anexo', 'concluido', 130.82, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7548', 'Carla Anexo', 'ativo', 85.48, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8789', 'Diego Anexo', 'pendente', 27.89, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9794', 'Elena Anexo', 'concluido', 147.94, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3697', 'Fábio Anexo', 'pendente', 36.97, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2705', 'Gisele Anexo', 'pendente', 307.05, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-2b5292a0de');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5169', 'Hugo Anexo', 'pendente', 361.69, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-2b5292a0de');
