-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6df228b97d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3983', 'Ana Colaborador', 'cancelado', 119.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6df228b97d', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3049', 'Bruno Colaborador', 'pendente', 70.49, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6df228b97d', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8493', 'Carla Colaborador', 'pendente', 354.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6df228b97d', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9125', 'Diego Colaborador', 'pendente', 271.25, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6df228b97d', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8235', 'Elena Colaborador', 'cancelado', 502.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6df228b97d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6188', 'Fábio Colaborador', 'ativo', 141.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6df228b97d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2946', 'Gisele Colaborador', 'concluido', 79.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6df228b97d', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9395', 'Hugo Colaborador', 'cancelado', 473.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6df228b97d', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5280', 'Ana Solicitacao', 'ativo', 212.8, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-70280', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1914', 'Bruno Solicitacao', 'concluido', 449.14, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-43914', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8592', 'Carla Solicitacao', 'ativo', 295.92, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-28592', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1019', 'Diego Solicitacao', 'cancelado', 140.19, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-13019', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5539', 'Elena Solicitacao', 'cancelado', 425.39, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-91539', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9415', 'Fábio Solicitacao', 'cancelado', 114.15, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-60415', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1608', 'Gisele Solicitacao', 'ativo', 226.08, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-71608', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8121', 'Hugo Solicitacao', 'pendente', 411.21, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6df228b97d', 'REF-90121', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6393', 'Ana Aprovacao', 'pendente', 223.93, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4743', 'Bruno Aprovacao', 'cancelado', 377.43, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3439', 'Carla Aprovacao', 'cancelado', 504.39, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4221', 'Diego Aprovacao', 'pendente', 502.21, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8716', 'Elena Aprovacao', 'ativo', 357.16, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3024', 'Fábio Aprovacao', 'ativo', 270.24, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6253', 'Gisele Aprovacao', 'pendente', 282.53, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2312', 'Hugo Aprovacao', 'ativo', 443.12, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6df228b97d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2570', 'Ana Anexo', 'concluido', 385.7, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6477', 'Bruno Anexo', 'pendente', 284.77, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1589', 'Carla Anexo', 'pendente', 335.89, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6916', 'Diego Anexo', 'ativo', 99.16, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8734', 'Elena Anexo', 'concluido', 17.34, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3827', 'Fábio Anexo', 'cancelado', 198.27, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3761', 'Gisele Anexo', 'pendente', 27.61, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6df228b97d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8229', 'Hugo Anexo', 'pendente', 332.29, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6df228b97d');
