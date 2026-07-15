-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-34fa201056
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5338', 'Ana Colaborador', 'concluido', 233.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-34fa201056', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3617', 'Bruno Colaborador', 'pendente', 256.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-34fa201056', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1774', 'Carla Colaborador', 'concluido', 297.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-34fa201056', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1335', 'Diego Colaborador', 'cancelado', 53.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-34fa201056', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2060', 'Elena Colaborador', 'ativo', 40.6, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-34fa201056', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4587', 'Fábio Colaborador', 'cancelado', 55.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-34fa201056', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8324', 'Gisele Colaborador', 'ativo', 363.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-34fa201056', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1290', 'Hugo Colaborador', 'concluido', 402.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-34fa201056', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5117', 'Ana Solicitacao', 'pendente', 421.17, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-41117', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9705', 'Bruno Solicitacao', 'pendente', 387.05, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-37705', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7847', 'Carla Solicitacao', 'cancelado', 78.47, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-56847', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6325', 'Diego Solicitacao', 'pendente', 223.25, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-21325', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4615', 'Elena Solicitacao', 'cancelado', 16.15, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-50615', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4016', 'Fábio Solicitacao', 'ativo', 250.16, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-74016', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4781', 'Gisele Solicitacao', 'pendente', 457.81, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-44781', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6912', 'Hugo Solicitacao', 'ativo', 359.12, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-34fa201056', 'REF-34912', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6302', 'Ana Aprovacao', 'concluido', 133.02, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6039', 'Bruno Aprovacao', 'cancelado', 220.39, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9814', 'Carla Aprovacao', 'concluido', 508.14, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8348', 'Diego Aprovacao', 'ativo', 363.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1443', 'Elena Aprovacao', 'cancelado', 414.43, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8034', 'Fábio Aprovacao', 'concluido', 410.34, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2376', 'Gisele Aprovacao', 'ativo', 243.76, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7291', 'Hugo Aprovacao', 'cancelado', 72.91, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-34fa201056');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7920', 'Ana Anexo', 'ativo', 99.2, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2932', 'Bruno Anexo', 'ativo', 449.32, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4977', 'Carla Anexo', 'pendente', 279.77, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8356', 'Diego Anexo', 'ativo', 303.56, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2098', 'Elena Anexo', 'concluido', 170.98, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8909', 'Fábio Anexo', 'pendente', 139.09, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2657', 'Gisele Anexo', 'pendente', 256.57, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-34fa201056');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8345', 'Hugo Anexo', 'pendente', 253.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-34fa201056');
