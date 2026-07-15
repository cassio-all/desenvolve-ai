-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b6b8080edc
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6708', 'Ana Colaborador', 'ativo', 47.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9199', 'Bruno Colaborador', 'cancelado', 431.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8360', 'Carla Colaborador', 'ativo', 493.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1537', 'Diego Colaborador', 'pendente', 365.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5807', 'Elena Colaborador', 'cancelado', 98.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3541', 'Fábio Colaborador', 'pendente', 355.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6138', 'Gisele Colaborador', 'concluido', 281.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2764', 'Hugo Colaborador', 'ativo', 437.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8613', 'Ana Solicitacao', 'pendente', 446.13, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-43613', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9609', 'Bruno Solicitacao', 'pendente', 36.09, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-52609', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7728', 'Carla Solicitacao', 'ativo', 497.28, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-98728', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6639', 'Diego Solicitacao', 'cancelado', 96.39, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-08639', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6652', 'Elena Solicitacao', 'ativo', 326.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-81652', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5886', 'Fábio Solicitacao', 'concluido', 438.86, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-42886', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3840', 'Gisele Solicitacao', 'ativo', 38.4, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-52840', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1706', 'Hugo Solicitacao', 'concluido', 197.06, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b6b8080edc', 'REF-68706', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5107', 'Ana Aprovacao', 'cancelado', 341.07, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8252', 'Bruno Aprovacao', 'ativo', 442.52, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5077', 'Carla Aprovacao', 'pendente', 210.77, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3944', 'Diego Aprovacao', 'ativo', 239.44, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4873', 'Elena Aprovacao', 'pendente', 148.73, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3862', 'Fábio Aprovacao', 'concluido', 398.62, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4305', 'Gisele Aprovacao', 'pendente', 353.05, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5881', 'Hugo Aprovacao', 'pendente', 268.81, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b6b8080edc');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7250', 'Ana Anexo', 'concluido', 422.5, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5359', 'Bruno Anexo', 'cancelado', 473.59, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1248', 'Carla Anexo', 'ativo', 242.48, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9724', 'Diego Anexo', 'ativo', 497.24, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9122', 'Elena Anexo', 'concluido', 141.22, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4184', 'Fábio Anexo', 'ativo', 501.84, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9190', 'Gisele Anexo', 'concluido', 81.9, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b6b8080edc');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5408', 'Hugo Anexo', 'ativo', 294.08, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b6b8080edc');
