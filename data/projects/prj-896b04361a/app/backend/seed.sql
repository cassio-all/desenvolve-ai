-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-896b04361a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1350', 'Ana Colaborador', 'concluido', 73.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-896b04361a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5854', 'Bruno Colaborador', 'concluido', 408.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-896b04361a', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4796', 'Carla Colaborador', 'ativo', 157.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-896b04361a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3850', 'Diego Colaborador', 'concluido', 318.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-896b04361a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9540', 'Elena Colaborador', 'ativo', 365.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-896b04361a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8994', 'Fábio Colaborador', 'concluido', 449.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-896b04361a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5106', 'Gisele Colaborador', 'concluido', 51.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-896b04361a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3722', 'Hugo Colaborador', 'concluido', 307.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-896b04361a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8112', 'Ana Solicitacao', 'ativo', 151.12, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-14112', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1882', 'Bruno Solicitacao', 'concluido', 198.82, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-68882', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8662', 'Carla Solicitacao', 'concluido', 66.62, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-55662', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3010', 'Diego Solicitacao', 'concluido', 240.1, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-23010', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9106', 'Elena Solicitacao', 'concluido', 191.06, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-18106', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6923', 'Fábio Solicitacao', 'cancelado', 189.23, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-67923', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2732', 'Gisele Solicitacao', 'ativo', 497.32, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-98732', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9664', 'Hugo Solicitacao', 'ativo', 126.64, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-896b04361a', 'REF-11664', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4823', 'Ana Aprovacao', 'cancelado', 188.23, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2452', 'Bruno Aprovacao', 'ativo', 174.52, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2932', 'Carla Aprovacao', 'ativo', 489.32, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1260', 'Diego Aprovacao', 'ativo', 152.6, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5671', 'Elena Aprovacao', 'cancelado', 116.71, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8531', 'Fábio Aprovacao', 'cancelado', 335.31, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9232', 'Gisele Aprovacao', 'ativo', 12.32, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6474', 'Hugo Aprovacao', 'concluido', 474.74, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-896b04361a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6283', 'Ana Anexo', 'cancelado', 162.83, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3305', 'Bruno Anexo', 'pendente', 183.05, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6777', 'Carla Anexo', 'pendente', 77.77, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4873', 'Diego Anexo', 'pendente', 458.73, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3188', 'Elena Anexo', 'ativo', 11.88, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7696', 'Fábio Anexo', 'ativo', 226.96, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8223', 'Gisele Anexo', 'cancelado', 482.23, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-896b04361a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8883', 'Hugo Anexo', 'cancelado', 438.83, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-896b04361a');
