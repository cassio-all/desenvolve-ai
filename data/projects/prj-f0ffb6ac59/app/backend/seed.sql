-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f0ffb6ac59
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1406', 'Ana Colaborador', 'concluido', 394.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3288', 'Bruno Colaborador', 'ativo', 372.88, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5545', 'Carla Colaborador', 'pendente', 405.45, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7512', 'Diego Colaborador', 'ativo', 445.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9248', 'Elena Colaborador', 'ativo', 152.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4770', 'Fábio Colaborador', 'concluido', 477.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1877', 'Gisele Colaborador', 'pendente', 488.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9830', 'Hugo Colaborador', 'concluido', 58.3, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5170', 'Ana Solicitacao', 'concluido', 131.7, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-12170', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6301', 'Bruno Solicitacao', 'pendente', 253.01, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-24301', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1131', 'Carla Solicitacao', 'cancelado', 281.31, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-27131', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7978', 'Diego Solicitacao', 'concluido', 189.78, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-17978', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4524', 'Elena Solicitacao', 'ativo', 245.24, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-23524', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5898', 'Fábio Solicitacao', 'concluido', 198.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-68898', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5472', 'Gisele Solicitacao', 'ativo', 234.72, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-72472', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9609', 'Hugo Solicitacao', 'pendente', 246.09, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-f0ffb6ac59', 'REF-73609', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7224', 'Ana Aprovacao', 'ativo', 312.24, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2418', 'Bruno Aprovacao', 'concluido', 264.18, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5558', 'Carla Aprovacao', 'concluido', 125.58, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3105', 'Diego Aprovacao', 'pendente', 241.05, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7063', 'Elena Aprovacao', 'cancelado', 270.63, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5428', 'Fábio Aprovacao', 'ativo', 334.28, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5971', 'Gisele Aprovacao', 'cancelado', 299.71, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4109', 'Hugo Aprovacao', 'pendente', 311.09, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8098', 'Ana Anexo', 'concluido', 300.98, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3121', 'Bruno Anexo', 'pendente', 151.21, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4017', 'Carla Anexo', 'pendente', 200.17, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9639', 'Diego Anexo', 'cancelado', 326.39, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3364', 'Elena Anexo', 'ativo', 483.64, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6384', 'Fábio Anexo', 'ativo', 83.84, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2705', 'Gisele Anexo', 'pendente', 347.05, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8353', 'Hugo Anexo', 'pendente', 73.53, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-f0ffb6ac59');
