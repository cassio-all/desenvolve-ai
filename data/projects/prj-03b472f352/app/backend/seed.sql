-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-03b472f352
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9215', 'Ana Colaborador', 'cancelado', 72.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-03b472f352', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3248', 'Bruno Colaborador', 'ativo', 432.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-03b472f352', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9203', 'Carla Colaborador', 'cancelado', 282.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-03b472f352', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9111', 'Diego Colaborador', 'cancelado', 51.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-03b472f352', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2851', 'Elena Colaborador', 'cancelado', 178.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-03b472f352', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4223', 'Fábio Colaborador', 'cancelado', 262.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-03b472f352', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7601', 'Gisele Colaborador', 'pendente', 316.01, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-03b472f352', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9470', 'Hugo Colaborador', 'concluido', 14.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-03b472f352', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3815', 'Ana Solicitacao', 'cancelado', 438.15, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-42815', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2972', 'Bruno Solicitacao', 'ativo', 279.72, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-76972', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2376', 'Carla Solicitacao', 'ativo', 303.76, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-79376', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1756', 'Diego Solicitacao', 'ativo', 387.56, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-37756', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6774', 'Elena Solicitacao', 'concluido', 87.74, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-57774', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5973', 'Fábio Solicitacao', 'pendente', 179.73, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-16973', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8913', 'Gisele Solicitacao', 'pendente', 279.13, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-26913', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1616', 'Hugo Solicitacao', 'ativo', 66.16, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-03b472f352', 'REF-55616', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2138', 'Ana Aprovacao', 'concluido', 321.38, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7933', 'Bruno Aprovacao', 'pendente', 219.33, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9265', 'Carla Aprovacao', 'pendente', 112.65, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6908', 'Diego Aprovacao', 'ativo', 319.08, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6892', 'Elena Aprovacao', 'ativo', 498.92, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8151', 'Fábio Aprovacao', 'cancelado', 371.51, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9564', 'Gisele Aprovacao', 'ativo', 85.64, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4221', 'Hugo Aprovacao', 'pendente', 322.21, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-03b472f352');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9797', 'Ana Anexo', 'pendente', 357.97, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7223', 'Bruno Anexo', 'cancelado', 152.23, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1744', 'Carla Anexo', 'ativo', 137.44, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4051', 'Diego Anexo', 'cancelado', 340.51, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3286', 'Elena Anexo', 'concluido', 52.86, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8736', 'Fábio Anexo', 'ativo', 317.36, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1070', 'Gisele Anexo', 'concluido', 30.7, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-03b472f352');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4505', 'Hugo Anexo', 'pendente', 75.05, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-03b472f352');
