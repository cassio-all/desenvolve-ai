-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4161da6fc4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9660', 'Ana Colaborador', 'ativo', 186.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5368', 'Bruno Colaborador', 'ativo', 113.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1802', 'Carla Colaborador', 'concluido', 308.02, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7487', 'Diego Colaborador', 'cancelado', 344.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9638', 'Elena Colaborador', 'concluido', 276.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5462', 'Fábio Colaborador', 'concluido', 84.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2996', 'Gisele Colaborador', 'ativo', 129.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7086', 'Hugo Colaborador', 'concluido', 380.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2240', 'Ana Solicitacao', 'ativo', 212.4, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-70240', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5582', 'Bruno Solicitacao', 'concluido', 145.82, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-63582', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2206', 'Carla Solicitacao', 'concluido', 212.06, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-20206', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5377', 'Diego Solicitacao', 'pendente', 163.77, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-15377', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3519', 'Elena Solicitacao', 'cancelado', 475.19, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-46519', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5790', 'Fábio Solicitacao', 'concluido', 137.9, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-62790', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8556', 'Gisele Solicitacao', 'ativo', 335.56, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-32556', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1758', 'Hugo Solicitacao', 'concluido', 157.58, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4161da6fc4', 'REF-64758', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2915', 'Ana Aprovacao', 'cancelado', 39.15, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8285', 'Bruno Aprovacao', 'pendente', 502.85, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3056', 'Carla Aprovacao', 'ativo', 20.56, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9024', 'Diego Aprovacao', 'ativo', 50.24, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1275', 'Elena Aprovacao', 'cancelado', 312.75, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7931', 'Fábio Aprovacao', 'cancelado', 369.31, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5071', 'Gisele Aprovacao', 'cancelado', 270.71, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4461', 'Hugo Aprovacao', 'pendente', 44.61, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4161da6fc4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7996', 'Ana Anexo', 'ativo', 79.96, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7150', 'Bruno Anexo', 'concluido', 171.5, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6116', 'Carla Anexo', 'ativo', 431.16, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8727', 'Diego Anexo', 'cancelado', 407.27, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4007', 'Elena Anexo', 'cancelado', 310.07, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9567', 'Fábio Anexo', 'cancelado', 165.67, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8621', 'Gisele Anexo', 'pendente', 46.21, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4161da6fc4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4965', 'Hugo Anexo', 'pendente', 319.65, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4161da6fc4');
