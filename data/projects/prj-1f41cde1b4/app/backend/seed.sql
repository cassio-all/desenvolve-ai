-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1f41cde1b4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1876', 'Ana Colaborador', 'ativo', 478.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7606', 'Bruno Colaborador', 'concluido', 206.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4354', 'Carla Colaborador', 'concluido', 433.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3592', 'Diego Colaborador', 'ativo', 435.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5186', 'Elena Colaborador', 'concluido', 371.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1298', 'Fábio Colaborador', 'concluido', 22.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8583', 'Gisele Colaborador', 'cancelado', 405.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7363', 'Hugo Colaborador', 'cancelado', 473.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7115', 'Ana Solicitacao', 'cancelado', 221.15, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-71115', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2381', 'Bruno Solicitacao', 'pendente', 463.81, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-45381', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5437', 'Carla Solicitacao', 'pendente', 494.37, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-98437', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6140', 'Diego Solicitacao', 'ativo', 401.4, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-89140', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9456', 'Elena Solicitacao', 'ativo', 214.56, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-70456', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3700', 'Fábio Solicitacao', 'ativo', 337.0, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-32700', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3539', 'Gisele Solicitacao', 'cancelado', 265.39, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-75539', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6822', 'Hugo Solicitacao', 'concluido', 508.22, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-1f41cde1b4', 'REF-49822', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8868', 'Ana Aprovacao', 'ativo', 218.68, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8986', 'Bruno Aprovacao', 'concluido', 249.86, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1832', 'Carla Aprovacao', 'ativo', 98.32, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6031', 'Diego Aprovacao', 'cancelado', 450.31, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7065', 'Elena Aprovacao', 'pendente', 340.65, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3945', 'Fábio Aprovacao', 'pendente', 39.45, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6369', 'Gisele Aprovacao', 'pendente', 93.69, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3626', 'Hugo Aprovacao', 'concluido', 16.26, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-1f41cde1b4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6763', 'Ana Anexo', 'cancelado', 417.63, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5555', 'Bruno Anexo', 'cancelado', 275.55, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3747', 'Carla Anexo', 'cancelado', 157.47, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3352', 'Diego Anexo', 'ativo', 153.52, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9933', 'Elena Anexo', 'pendente', 169.33, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2180', 'Fábio Anexo', 'ativo', 211.8, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1757', 'Gisele Anexo', 'pendente', 147.57, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6502', 'Hugo Anexo', 'concluido', 135.02, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-1f41cde1b4');
