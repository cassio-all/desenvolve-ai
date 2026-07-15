-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f2a126af14
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9317', 'Ana Colaborador', 'pendente', 23.17, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f2a126af14', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9909', 'Bruno Colaborador', 'pendente', 149.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f2a126af14', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9073', 'Carla Colaborador', 'pendente', 60.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f2a126af14', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7051', 'Diego Colaborador', 'cancelado', 100.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f2a126af14', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3964', 'Elena Colaborador', 'ativo', 139.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f2a126af14', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6535', 'Fábio Colaborador', 'cancelado', 25.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f2a126af14', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5772', 'Gisele Colaborador', 'ativo', 227.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f2a126af14', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1123', 'Hugo Colaborador', 'cancelado', 381.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f2a126af14', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8591', 'Ana Solicitacao', 'cancelado', 325.91, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-31591', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7210', 'Bruno Solicitacao', 'concluido', 272.1, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-26210', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1497', 'Carla Solicitacao', 'pendente', 164.97, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-15497', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6011', 'Diego Solicitacao', 'cancelado', 130.11, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-12011', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8236', 'Elena Solicitacao', 'ativo', 432.36, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-42236', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3727', 'Fábio Solicitacao', 'cancelado', 367.27, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-35727', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5305', 'Gisele Solicitacao', 'pendente', 153.05, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-14305', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4646', 'Hugo Solicitacao', 'concluido', 36.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-f2a126af14', 'REF-02646', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9981', 'Ana Aprovacao', 'pendente', 89.81, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9918', 'Bruno Aprovacao', 'concluido', 69.18, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6364', 'Carla Aprovacao', 'ativo', 483.64, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7934', 'Diego Aprovacao', 'concluido', 279.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9632', 'Elena Aprovacao', 'ativo', 56.32, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7587', 'Fábio Aprovacao', 'cancelado', 375.87, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9361', 'Gisele Aprovacao', 'pendente', 83.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4673', 'Hugo Aprovacao', 'pendente', 356.73, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-f2a126af14');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8360', 'Ana Anexo', 'ativo', 23.6, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2435', 'Bruno Anexo', 'cancelado', 294.35, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6671', 'Carla Anexo', 'cancelado', 386.71, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3500', 'Diego Anexo', 'ativo', 345.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3616', 'Elena Anexo', 'ativo', 426.16, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8778', 'Fábio Anexo', 'concluido', 397.78, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3327', 'Gisele Anexo', 'cancelado', 463.27, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-f2a126af14');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7779', 'Hugo Anexo', 'cancelado', 57.79, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-f2a126af14');
