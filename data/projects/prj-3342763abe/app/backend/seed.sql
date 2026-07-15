-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3342763abe
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6198', 'Ana Colaborador', 'concluido', 231.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3342763abe', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6266', 'Bruno Colaborador', 'concluido', 192.66, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3342763abe', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1081', 'Carla Colaborador', 'pendente', 100.81, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3342763abe', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3850', 'Diego Colaborador', 'concluido', 228.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3342763abe', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4482', 'Elena Colaborador', 'concluido', 84.82, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3342763abe', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2262', 'Fábio Colaborador', 'concluido', 422.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3342763abe', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4196', 'Gisele Colaborador', 'ativo', 191.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3342763abe', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4074', 'Hugo Colaborador', 'concluido', 310.74, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3342763abe', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3242', 'Ana Solicitacao', 'concluido', 222.42, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-71242', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7496', 'Bruno Solicitacao', 'ativo', 54.96, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-04496', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5954', 'Carla Solicitacao', 'concluido', 309.54, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-29954', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8388', 'Diego Solicitacao', 'ativo', 33.88, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-02388', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6385', 'Elena Solicitacao', 'pendente', 273.85, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-76385', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5921', 'Fábio Solicitacao', 'pendente', 229.21, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-21921', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3096', 'Gisele Solicitacao', 'ativo', 30.96, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-52096', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4493', 'Hugo Solicitacao', 'pendente', 124.93, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3342763abe', 'REF-61493', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5235', 'Ana Aprovacao', 'cancelado', 382.35, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8778', 'Bruno Aprovacao', 'concluido', 307.78, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2656', 'Carla Aprovacao', 'ativo', 36.56, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8345', 'Diego Aprovacao', 'pendente', 293.45, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2844', 'Elena Aprovacao', 'ativo', 148.44, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5746', 'Fábio Aprovacao', 'concluido', 177.46, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9389', 'Gisele Aprovacao', 'pendente', 153.89, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3218', 'Hugo Aprovacao', 'concluido', 322.18, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3342763abe');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8460', 'Ana Anexo', 'ativo', 114.6, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8767', 'Bruno Anexo', 'cancelado', 127.67, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4585', 'Carla Anexo', 'pendente', 35.85, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5653', 'Diego Anexo', 'pendente', 226.53, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3037', 'Elena Anexo', 'pendente', 40.37, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2826', 'Fábio Anexo', 'concluido', 158.26, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4890', 'Gisele Anexo', 'concluido', 358.9, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3342763abe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2275', 'Hugo Anexo', 'cancelado', 82.75, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3342763abe');
