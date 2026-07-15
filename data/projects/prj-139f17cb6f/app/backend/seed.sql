-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-139f17cb6f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9372', 'Ana Colaborador', 'ativo', 343.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3402', 'Bruno Colaborador', 'concluido', 434.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9210', 'Carla Colaborador', 'concluido', 72.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4768', 'Diego Colaborador', 'ativo', 497.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1099', 'Elena Colaborador', 'cancelado', 410.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4681', 'Fábio Colaborador', 'pendente', 466.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3299', 'Gisele Colaborador', 'cancelado', 92.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9460', 'Hugo Colaborador', 'ativo', 124.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1006', 'Ana Solicitacao', 'concluido', 130.06, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-62006', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3844', 'Bruno Solicitacao', 'ativo', 368.44, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-35844', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2228', 'Carla Solicitacao', 'ativo', 162.28, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-15228', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4559', 'Diego Solicitacao', 'cancelado', 225.59, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-21559', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4610', 'Elena Solicitacao', 'concluido', 256.1, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-24610', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3633', 'Fábio Solicitacao', 'pendente', 406.33, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-39633', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5663', 'Gisele Solicitacao', 'cancelado', 216.63, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-70663', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1893', 'Hugo Solicitacao', 'pendente', 488.93, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-139f17cb6f', 'REF-97893', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5864', 'Ana Aprovacao', 'ativo', 408.64, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7861', 'Bruno Aprovacao', 'pendente', 368.61, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5717', 'Carla Aprovacao', 'pendente', 107.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7317', 'Diego Aprovacao', 'pendente', 413.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5083', 'Elena Aprovacao', 'cancelado', 40.83, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3609', 'Fábio Aprovacao', 'pendente', 66.09, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2407', 'Gisele Aprovacao', 'cancelado', 484.07, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1629', 'Hugo Aprovacao', 'pendente', 206.29, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-139f17cb6f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4682', 'Ana Anexo', 'concluido', 416.82, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7745', 'Bruno Anexo', 'pendente', 427.45, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1777', 'Carla Anexo', 'pendente', 157.77, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8025', 'Diego Anexo', 'pendente', 170.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4646', 'Elena Anexo', 'concluido', 136.46, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6787', 'Fábio Anexo', 'cancelado', 137.87, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6152', 'Gisele Anexo', 'ativo', 281.52, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-139f17cb6f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8270', 'Hugo Anexo', 'concluido', 82.7, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-139f17cb6f');
