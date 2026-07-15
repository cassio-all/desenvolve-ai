-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-85b62a1f30
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5828', 'Ana Colaborador', 'ativo', 388.28, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5929', 'Bruno Colaborador', 'pendente', 259.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5538', 'Carla Colaborador', 'concluido', 75.38, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9161', 'Diego Colaborador', 'pendente', 211.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1362', 'Elena Colaborador', 'concluido', 323.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3672', 'Fábio Colaborador', 'ativo', 136.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6235', 'Gisele Colaborador', 'cancelado', 312.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1343', 'Hugo Colaborador', 'cancelado', 323.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7731', 'Ana Solicitacao', 'cancelado', 457.31, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-44731', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5060', 'Bruno Solicitacao', 'ativo', 100.6, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-59060', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6938', 'Carla Solicitacao', 'concluido', 229.38, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-71938', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1363', 'Diego Solicitacao', 'cancelado', 293.63, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-78363', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7218', 'Elena Solicitacao', 'concluido', 392.18, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-88218', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7109', 'Fábio Solicitacao', 'pendente', 451.09, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-44109', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7861', 'Gisele Solicitacao', 'pendente', 108.61, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-59861', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8775', 'Hugo Solicitacao', 'cancelado', 447.75, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-85b62a1f30', 'REF-93775', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9895', 'Ana Aprovacao', 'cancelado', 158.95, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6321', 'Bruno Aprovacao', 'pendente', 43.21, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9624', 'Carla Aprovacao', 'ativo', 136.24, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3605', 'Diego Aprovacao', 'pendente', 446.05, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8067', 'Elena Aprovacao', 'cancelado', 310.67, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8785', 'Fábio Aprovacao', 'pendente', 467.85, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4120', 'Gisele Aprovacao', 'ativo', 371.2, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2644', 'Hugo Aprovacao', 'ativo', 406.44, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-85b62a1f30');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3004', 'Ana Anexo', 'ativo', 200.04, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8811', 'Bruno Anexo', 'cancelado', 298.11, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7259', 'Carla Anexo', 'cancelado', 92.59, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6119', 'Diego Anexo', 'cancelado', 181.19, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1201', 'Elena Anexo', 'pendente', 372.01, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2447', 'Fábio Anexo', 'cancelado', 274.47, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7141', 'Gisele Anexo', 'pendente', 361.41, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-85b62a1f30');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1177', 'Hugo Anexo', 'pendente', 71.77, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-85b62a1f30');
