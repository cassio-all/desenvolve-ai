-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-72f5345dce
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4383', 'Ana Colaborador', 'cancelado', 413.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-72f5345dce', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7655', 'Bruno Colaborador', 'cancelado', 176.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-72f5345dce', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3891', 'Carla Colaborador', 'cancelado', 168.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-72f5345dce', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6263', 'Diego Colaborador', 'cancelado', 492.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-72f5345dce', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7436', 'Elena Colaborador', 'ativo', 394.36, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-72f5345dce', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5099', 'Fábio Colaborador', 'cancelado', 60.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-72f5345dce', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4982', 'Gisele Colaborador', 'concluido', 319.82, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-72f5345dce', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9470', 'Hugo Colaborador', 'concluido', 154.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-72f5345dce', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3176', 'Ana Solicitacao', 'ativo', 501.76, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-49176', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1094', 'Bruno Solicitacao', 'concluido', 190.94, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-18094', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4067', 'Carla Solicitacao', 'cancelado', 250.67, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-74067', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4300', 'Diego Solicitacao', 'ativo', 393.0, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-38300', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9282', 'Elena Solicitacao', 'concluido', 182.82, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-67282', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2098', 'Fábio Solicitacao', 'concluido', 490.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-48098', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1414', 'Gisele Solicitacao', 'concluido', 464.14, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-95414', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1746', 'Hugo Solicitacao', 'concluido', 377.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-72f5345dce', 'REF-86746', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2521', 'Ana Aprovacao', 'pendente', 455.21, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6284', 'Bruno Aprovacao', 'ativo', 82.84, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6236', 'Carla Aprovacao', 'ativo', 402.36, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7069', 'Diego Aprovacao', 'pendente', 340.69, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4813', 'Elena Aprovacao', 'pendente', 428.13, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5989', 'Fábio Aprovacao', 'pendente', 79.89, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8758', 'Gisele Aprovacao', 'concluido', 77.58, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1427', 'Hugo Aprovacao', 'cancelado', 54.27, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-72f5345dce');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4737', 'Ana Anexo', 'pendente', 167.37, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9391', 'Bruno Anexo', 'cancelado', 453.91, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4904', 'Carla Anexo', 'ativo', 449.04, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2968', 'Diego Anexo', 'ativo', 509.68, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8056', 'Elena Anexo', 'ativo', 370.56, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1428', 'Fábio Anexo', 'ativo', 144.28, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5594', 'Gisele Anexo', 'concluido', 485.94, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-72f5345dce');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9945', 'Hugo Anexo', 'pendente', 379.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-72f5345dce');
