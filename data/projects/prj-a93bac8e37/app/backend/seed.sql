-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a93bac8e37
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3144', 'Ana Colaborador', 'ativo', 121.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4904', 'Bruno Colaborador', 'ativo', 219.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3435', 'Carla Colaborador', 'cancelado', 54.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3127', 'Diego Colaborador', 'cancelado', 491.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5109', 'Elena Colaborador', 'pendente', 181.09, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1773', 'Fábio Colaborador', 'pendente', 137.73, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9534', 'Gisele Colaborador', 'concluido', 215.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9812', 'Hugo Colaborador', 'ativo', 218.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2298', 'Ana Solicitacao', 'concluido', 192.98, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-18298', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4455', 'Bruno Solicitacao', 'cancelado', 134.55, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-12455', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7928', 'Carla Solicitacao', 'ativo', 119.28, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-60928', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4488', 'Diego Solicitacao', 'ativo', 384.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-37488', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3225', 'Elena Solicitacao', 'pendente', 472.25, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-96225', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2384', 'Fábio Solicitacao', 'ativo', 153.84, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-14384', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2123', 'Gisele Solicitacao', 'cancelado', 131.23, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-62123', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1985', 'Hugo Solicitacao', 'pendente', 269.85, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a93bac8e37', 'REF-25985', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4485', 'Ana Aprovacao', 'pendente', 284.85, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8184', 'Bruno Aprovacao', 'ativo', 461.84, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5161', 'Carla Aprovacao', 'pendente', 271.61, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7105', 'Diego Aprovacao', 'pendente', 211.05, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6212', 'Elena Aprovacao', 'ativo', 362.12, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9661', 'Fábio Aprovacao', 'pendente', 446.61, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2159', 'Gisele Aprovacao', 'cancelado', 61.59, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3791', 'Hugo Aprovacao', 'cancelado', 497.91, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a93bac8e37');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9889', 'Ana Anexo', 'pendente', 28.89, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6011', 'Bruno Anexo', 'cancelado', 40.11, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3551', 'Carla Anexo', 'cancelado', 105.51, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3522', 'Diego Anexo', 'concluido', 205.22, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1448', 'Elena Anexo', 'ativo', 394.48, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7150', 'Fábio Anexo', 'concluido', 321.5, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7495', 'Gisele Anexo', 'cancelado', 54.95, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a93bac8e37');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4037', 'Hugo Anexo', 'pendente', 470.37, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a93bac8e37');
