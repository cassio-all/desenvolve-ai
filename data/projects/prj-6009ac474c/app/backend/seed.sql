-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6009ac474c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4750', 'Ana Colaborador', 'concluido', 67.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6009ac474c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8922', 'Bruno Colaborador', 'concluido', 329.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6009ac474c', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8248', 'Carla Colaborador', 'ativo', 412.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6009ac474c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8939', 'Diego Colaborador', 'cancelado', 199.39, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6009ac474c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1496', 'Elena Colaborador', 'ativo', 424.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6009ac474c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7819', 'Fábio Colaborador', 'cancelado', 478.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6009ac474c', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8386', 'Gisele Colaborador', 'concluido', 33.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6009ac474c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9926', 'Hugo Colaborador', 'concluido', 89.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6009ac474c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9432', 'Ana Solicitacao', 'ativo', 504.32, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-99432', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6308', 'Bruno Solicitacao', 'ativo', 453.08, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-94308', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1733', 'Carla Solicitacao', 'pendente', 77.33, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-06733', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1481', 'Diego Solicitacao', 'pendente', 104.81, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-59481', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4691', 'Elena Solicitacao', 'cancelado', 286.91, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-27691', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1594', 'Fábio Solicitacao', 'concluido', 25.94, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-51594', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3373', 'Gisele Solicitacao', 'pendente', 113.73, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-60373', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3875', 'Hugo Solicitacao', 'cancelado', 298.75, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6009ac474c', 'REF-28875', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8092', 'Ana Aprovacao', 'ativo', 270.92, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8572', 'Bruno Aprovacao', 'ativo', 355.72, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1154', 'Carla Aprovacao', 'concluido', 431.54, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2157', 'Diego Aprovacao', 'pendente', 101.57, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6023', 'Elena Aprovacao', 'cancelado', 380.23, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8213', 'Fábio Aprovacao', 'pendente', 22.13, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4070', 'Gisele Aprovacao', 'concluido', 430.7, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5661', 'Hugo Aprovacao', 'pendente', 216.61, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6009ac474c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7902', 'Ana Anexo', 'concluido', 339.02, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3205', 'Bruno Anexo', 'pendente', 362.05, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5797', 'Carla Anexo', 'pendente', 67.97, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5889', 'Diego Anexo', 'pendente', 468.89, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9741', 'Elena Anexo', 'pendente', 167.41, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4246', 'Fábio Anexo', 'concluido', 112.46, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6545', 'Gisele Anexo', 'pendente', 455.45, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6009ac474c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7569', 'Hugo Anexo', 'pendente', 75.69, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6009ac474c');
