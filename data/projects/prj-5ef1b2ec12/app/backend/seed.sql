-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5ef1b2ec12
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4739', 'Ana Colaborador', 'cancelado', 307.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5316', 'Bruno Colaborador', 'ativo', 83.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3081', 'Carla Colaborador', 'pendente', 210.81, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5260', 'Diego Colaborador', 'ativo', 312.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1648', 'Elena Colaborador', 'ativo', 46.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9787', 'Fábio Colaborador', 'cancelado', 87.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2797', 'Gisele Colaborador', 'pendente', 107.97, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5659', 'Hugo Colaborador', 'cancelado', 236.59, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5439', 'Ana Solicitacao', 'cancelado', 224.39, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-21439', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8787', 'Bruno Solicitacao', 'cancelado', 447.87, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-43787', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6105', 'Carla Solicitacao', 'pendente', 481.05, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-47105', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9046', 'Diego Solicitacao', 'concluido', 180.46, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-67046', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3611', 'Elena Solicitacao', 'cancelado', 16.11, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-50611', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3823', 'Fábio Solicitacao', 'cancelado', 368.23, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-35823', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5319', 'Gisele Solicitacao', 'cancelado', 483.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-47319', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4456', 'Hugo Solicitacao', 'ativo', 394.56, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-5ef1b2ec12', 'REF-88456', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6314', 'Ana Aprovacao', 'concluido', 333.14, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4158', 'Bruno Aprovacao', 'concluido', 241.58, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8038', 'Carla Aprovacao', 'concluido', 110.38, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1318', 'Diego Aprovacao', 'concluido', 503.18, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2827', 'Elena Aprovacao', 'cancelado', 478.27, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4991', 'Fábio Aprovacao', 'cancelado', 219.91, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8274', 'Gisele Aprovacao', 'concluido', 92.74, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4296', 'Hugo Aprovacao', 'ativo', 72.96, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6448', 'Ana Anexo', 'ativo', 414.48, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5360', 'Bruno Anexo', 'ativo', 203.6, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3242', 'Carla Anexo', 'concluido', 492.42, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3810', 'Diego Anexo', 'concluido', 118.1, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7829', 'Elena Anexo', 'pendente', 178.29, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2999', 'Fábio Anexo', 'cancelado', 399.99, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6446', 'Gisele Anexo', 'concluido', 84.46, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1138', 'Hugo Anexo', 'concluido', 71.38, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-5ef1b2ec12');
