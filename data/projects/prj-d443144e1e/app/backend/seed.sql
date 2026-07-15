-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d443144e1e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9912', 'Ana Colaborador', 'ativo', 509.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d443144e1e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5000', 'Bruno Colaborador', 'ativo', 210.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d443144e1e', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7841', 'Carla Colaborador', 'pendente', 198.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d443144e1e', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1636', 'Diego Colaborador', 'ativo', 176.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d443144e1e', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4322', 'Elena Colaborador', 'concluido', 293.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d443144e1e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6828', 'Fábio Colaborador', 'ativo', 118.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d443144e1e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7094', 'Gisele Colaborador', 'concluido', 10.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d443144e1e', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3594', 'Hugo Colaborador', 'concluido', 315.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d443144e1e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9939', 'Ana Solicitacao', 'cancelado', 249.39, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-23939', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6050', 'Bruno Solicitacao', 'concluido', 440.5, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-93050', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4016', 'Carla Solicitacao', 'ativo', 240.16, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-23016', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2387', 'Diego Solicitacao', 'cancelado', 473.87, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-46387', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9738', 'Elena Solicitacao', 'concluido', 297.38, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-28738', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9078', 'Fábio Solicitacao', 'concluido', 100.78, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-59078', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6855', 'Gisele Solicitacao', 'cancelado', 348.55, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-33855', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7296', 'Hugo Solicitacao', 'ativo', 92.96, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d443144e1e', 'REF-58296', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3659', 'Ana Aprovacao', 'cancelado', 436.59, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2949', 'Bruno Aprovacao', 'pendente', 239.49, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6682', 'Carla Aprovacao', 'concluido', 236.82, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1992', 'Diego Aprovacao', 'ativo', 499.92, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2903', 'Elena Aprovacao', 'cancelado', 159.03, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4324', 'Fábio Aprovacao', 'ativo', 203.24, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9763', 'Gisele Aprovacao', 'cancelado', 427.63, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2446', 'Hugo Aprovacao', 'concluido', 224.46, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d443144e1e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4379', 'Ana Anexo', 'cancelado', 153.79, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4179', 'Bruno Anexo', 'cancelado', 371.79, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6623', 'Carla Anexo', 'cancelado', 96.23, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6393', 'Diego Anexo', 'pendente', 183.93, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7832', 'Elena Anexo', 'ativo', 408.32, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5417', 'Fábio Anexo', 'pendente', 374.17, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4296', 'Gisele Anexo', 'ativo', 102.96, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d443144e1e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3585', 'Hugo Anexo', 'pendente', 135.85, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d443144e1e');
