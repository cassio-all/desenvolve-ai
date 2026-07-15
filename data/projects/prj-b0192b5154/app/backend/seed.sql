-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b0192b5154
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2359', 'Ana Colaborador', 'cancelado', 63.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b0192b5154', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5612', 'Bruno Colaborador', 'ativo', 426.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b0192b5154', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7820', 'Carla Colaborador', 'ativo', 248.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b0192b5154', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3766', 'Diego Colaborador', 'concluido', 207.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b0192b5154', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5191', 'Elena Colaborador', 'cancelado', 371.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b0192b5154', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2509', 'Fábio Colaborador', 'pendente', 95.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b0192b5154', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1795', 'Gisele Colaborador', 'cancelado', 487.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b0192b5154', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1875', 'Hugo Colaborador', 'cancelado', 178.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b0192b5154', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4244', 'Ana Solicitacao', 'ativo', 472.44, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-96244', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1245', 'Bruno Solicitacao', 'pendente', 332.45, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-32245', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1025', 'Carla Solicitacao', 'pendente', 280.25, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-27025', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8914', 'Diego Solicitacao', 'concluido', 389.14, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-37914', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6410', 'Elena Solicitacao', 'concluido', 474.1, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-46410', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5371', 'Fábio Solicitacao', 'cancelado', 103.71, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-59371', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4016', 'Gisele Solicitacao', 'ativo', 70.16, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-06016', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6022', 'Hugo Solicitacao', 'concluido', 380.22, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b0192b5154', 'REF-37022', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1899', 'Ana Aprovacao', 'cancelado', 138.99, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9232', 'Bruno Aprovacao', 'ativo', 82.32, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5900', 'Carla Aprovacao', 'ativo', 149.0, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9882', 'Diego Aprovacao', 'concluido', 438.82, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5752', 'Elena Aprovacao', 'ativo', 307.52, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1573', 'Fábio Aprovacao', 'pendente', 355.73, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7948', 'Gisele Aprovacao', 'ativo', 339.48, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6784', 'Hugo Aprovacao', 'ativo', 307.84, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b0192b5154');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9716', 'Ana Anexo', 'ativo', 37.16, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7790', 'Bruno Anexo', 'concluido', 507.9, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6090', 'Carla Anexo', 'concluido', 350.9, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9658', 'Diego Anexo', 'concluido', 496.58, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5918', 'Elena Anexo', 'concluido', 509.18, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3466', 'Fábio Anexo', 'concluido', 344.66, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5735', 'Gisele Anexo', 'cancelado', 157.35, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b0192b5154');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6204', 'Hugo Anexo', 'ativo', 62.04, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b0192b5154');
