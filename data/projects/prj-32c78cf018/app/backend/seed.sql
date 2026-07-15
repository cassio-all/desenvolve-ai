-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-32c78cf018
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9490', 'Ana Colaborador', 'concluido', 344.9, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-32c78cf018', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3894', 'Bruno Colaborador', 'concluido', 458.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-32c78cf018', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3769', 'Carla Colaborador', 'pendente', 247.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-32c78cf018', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1812', 'Diego Colaborador', 'ativo', 378.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-32c78cf018', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6851', 'Elena Colaborador', 'cancelado', 108.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-32c78cf018', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9384', 'Fábio Colaborador', 'ativo', 503.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-32c78cf018', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4700', 'Gisele Colaborador', 'ativo', 337.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-32c78cf018', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4334', 'Hugo Colaborador', 'concluido', 483.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-32c78cf018', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6316', 'Ana Solicitacao', 'ativo', 343.16, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-33316', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9062', 'Bruno Solicitacao', 'concluido', 370.62, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-36062', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3740', 'Carla Solicitacao', 'ativo', 117.4, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-60740', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6088', 'Diego Solicitacao', 'ativo', 80.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-07088', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7691', 'Elena Solicitacao', 'cancelado', 286.91, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-27691', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2263', 'Fábio Solicitacao', 'cancelado', 322.63, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-31263', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3765', 'Gisele Solicitacao', 'pendente', 197.65, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-68765', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5544', 'Hugo Solicitacao', 'ativo', 415.44, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-32c78cf018', 'REF-40544', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3900', 'Ana Aprovacao', 'ativo', 509.0, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9569', 'Bruno Aprovacao', 'pendente', 465.69, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3514', 'Carla Aprovacao', 'concluido', 195.14, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7541', 'Diego Aprovacao', 'pendente', 325.41, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1141', 'Elena Aprovacao', 'pendente', 201.41, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8563', 'Fábio Aprovacao', 'cancelado', 365.63, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7674', 'Gisele Aprovacao', 'concluido', 486.74, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4999', 'Hugo Aprovacao', 'cancelado', 209.99, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-32c78cf018');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3537', 'Ana Anexo', 'pendente', 335.37, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9389', 'Bruno Anexo', 'pendente', 263.89, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4460', 'Carla Anexo', 'ativo', 124.6, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5504', 'Diego Anexo', 'ativo', 455.04, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5981', 'Elena Anexo', 'pendente', 299.81, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5212', 'Fábio Anexo', 'ativo', 182.12, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2762', 'Gisele Anexo', 'concluido', 467.62, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-32c78cf018');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2488', 'Hugo Anexo', 'ativo', 274.88, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-32c78cf018');
