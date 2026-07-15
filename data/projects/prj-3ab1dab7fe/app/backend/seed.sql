-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3ab1dab7fe
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3471', 'Ana Colaborador', 'cancelado', 504.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5065', 'Bruno Colaborador', 'pendente', 80.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6547', 'Carla Colaborador', 'cancelado', 365.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9403', 'Diego Colaborador', 'cancelado', 254.03, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8122', 'Elena Colaborador', 'concluido', 91.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3335', 'Fábio Colaborador', 'cancelado', 483.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3545', 'Gisele Colaborador', 'pendente', 305.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4886', 'Hugo Colaborador', 'concluido', 248.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8532', 'Ana Solicitacao', 'ativo', 235.32, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-22532', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2557', 'Bruno Solicitacao', 'pendente', 335.57, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-82557', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3315', 'Carla Solicitacao', 'cancelado', 53.15, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-54315', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4671', 'Diego Solicitacao', 'cancelado', 366.71, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-35671', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5361', 'Elena Solicitacao', 'pendente', 283.61, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-77361', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6993', 'Fábio Solicitacao', 'pendente', 439.93, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-92993', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8255', 'Gisele Solicitacao', 'cancelado', 362.55, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-85255', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7725', 'Hugo Solicitacao', 'pendente', 47.25, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3ab1dab7fe', 'REF-53725', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9083', 'Ana Aprovacao', 'cancelado', 120.83, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1011', 'Bruno Aprovacao', 'cancelado', 500.11, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3105', 'Carla Aprovacao', 'pendente', 111.05, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1806', 'Diego Aprovacao', 'concluido', 468.06, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8880', 'Elena Aprovacao', 'ativo', 128.8, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4914', 'Fábio Aprovacao', 'concluido', 419.14, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5145', 'Gisele Aprovacao', 'pendente', 71.45, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4594', 'Hugo Aprovacao', 'concluido', 65.94, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8632', 'Ana Anexo', 'ativo', 96.32, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4770', 'Bruno Anexo', 'concluido', 17.7, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5602', 'Carla Anexo', 'concluido', 46.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4512', 'Diego Anexo', 'ativo', 345.12, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4151', 'Elena Anexo', 'cancelado', 461.51, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7604', 'Fábio Anexo', 'ativo', 496.04, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7555', 'Gisele Anexo', 'cancelado', 205.55, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2365', 'Hugo Anexo', 'pendente', 113.65, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3ab1dab7fe');
