-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ca221cd7b8
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6812', 'Ana Colaborador', 'ativo', 488.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8782', 'Bruno Colaborador', 'concluido', 177.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7724', 'Carla Colaborador', 'ativo', 257.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3407', 'Diego Colaborador', 'cancelado', 444.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2170', 'Elena Colaborador', 'concluido', 171.7, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1857', 'Fábio Colaborador', 'pendente', 498.57, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7250', 'Gisele Colaborador', 'concluido', 272.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1679', 'Hugo Colaborador', 'cancelado', 446.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7944', 'Ana Solicitacao', 'ativo', 259.44, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-24944', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1100', 'Bruno Solicitacao', 'ativo', 481.0, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-97100', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3815', 'Carla Solicitacao', 'cancelado', 418.15, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-40815', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1628', 'Diego Solicitacao', 'ativo', 186.28, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-67628', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8439', 'Elena Solicitacao', 'cancelado', 164.39, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-65439', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2653', 'Fábio Solicitacao', 'pendente', 486.53, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-47653', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6193', 'Gisele Solicitacao', 'pendente', 301.93, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-29193', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3008', 'Hugo Solicitacao', 'ativo', 500.08, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ca221cd7b8', 'REF-99008', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8718', 'Ana Aprovacao', 'concluido', 177.18, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7311', 'Bruno Aprovacao', 'cancelado', 453.11, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7117', 'Carla Aprovacao', 'pendente', 471.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7656', 'Diego Aprovacao', 'ativo', 136.56, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8499', 'Elena Aprovacao', 'cancelado', 424.99, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5240', 'Fábio Aprovacao', 'ativo', 42.4, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7669', 'Gisele Aprovacao', 'pendente', 466.69, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7464', 'Hugo Aprovacao', 'ativo', 244.64, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ca221cd7b8');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1536', 'Ana Anexo', 'ativo', 425.36, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6453', 'Bruno Anexo', 'pendente', 434.53, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8946', 'Carla Anexo', 'concluido', 449.46, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9175', 'Diego Anexo', 'cancelado', 431.75, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6832', 'Elena Anexo', 'ativo', 478.32, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2069', 'Fábio Anexo', 'pendente', 260.69, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7971', 'Gisele Anexo', 'cancelado', 449.71, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3664', 'Hugo Anexo', 'ativo', 196.64, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ca221cd7b8');
