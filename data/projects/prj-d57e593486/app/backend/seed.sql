-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d57e593486
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5444', 'Ana Colaborador', 'ativo', 354.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d57e593486', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8881', 'Bruno Colaborador', 'pendente', 208.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d57e593486', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7594', 'Carla Colaborador', 'concluido', 95.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d57e593486', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9076', 'Diego Colaborador', 'ativo', 310.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d57e593486', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1963', 'Elena Colaborador', 'cancelado', 379.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d57e593486', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7400', 'Fábio Colaborador', 'ativo', 354.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d57e593486', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8022', 'Gisele Colaborador', 'concluido', 270.22, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d57e593486', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1350', 'Hugo Colaborador', 'concluido', 13.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d57e593486', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8296', 'Ana Solicitacao', 'ativo', 282.96, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-27296', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5438', 'Bruno Solicitacao', 'concluido', 144.38, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-63438', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9567', 'Carla Solicitacao', 'cancelado', 115.67, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-60567', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6888', 'Diego Solicitacao', 'ativo', 198.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-68888', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1705', 'Elena Solicitacao', 'pendente', 267.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-75705', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7234', 'Fábio Solicitacao', 'concluido', 102.34, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-59234', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1536', 'Gisele Solicitacao', 'ativo', 355.36, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-84536', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6869', 'Hugo Solicitacao', 'pendente', 508.69, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d57e593486', 'REF-49869', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3203', 'Ana Aprovacao', 'cancelado', 172.03, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3908', 'Bruno Aprovacao', 'ativo', 439.08, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1106', 'Carla Aprovacao', 'concluido', 171.06, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4867', 'Diego Aprovacao', 'cancelado', 28.67, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1381', 'Elena Aprovacao', 'pendente', 343.81, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4788', 'Fábio Aprovacao', 'ativo', 417.88, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3449', 'Gisele Aprovacao', 'pendente', 424.49, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5548', 'Hugo Aprovacao', 'ativo', 155.48, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d57e593486');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8593', 'Ana Anexo', 'pendente', 365.93, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8005', 'Bruno Anexo', 'pendente', 420.05, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4498', 'Carla Anexo', 'concluido', 64.98, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5269', 'Diego Anexo', 'pendente', 162.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1605', 'Elena Anexo', 'pendente', 26.05, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9191', 'Fábio Anexo', 'cancelado', 21.91, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9249', 'Gisele Anexo', 'pendente', 72.49, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d57e593486');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3534', 'Hugo Anexo', 'concluido', 125.34, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d57e593486');
