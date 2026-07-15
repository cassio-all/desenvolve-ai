-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-07e1253b01
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6376', 'Ana Colaborador', 'ativo', 473.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-07e1253b01', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6416', 'Bruno Colaborador', 'ativo', 454.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-07e1253b01', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2251', 'Carla Colaborador', 'cancelado', 12.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-07e1253b01', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5500', 'Diego Colaborador', 'ativo', 105.0, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-07e1253b01', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8288', 'Elena Colaborador', 'ativo', 142.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-07e1253b01', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9216', 'Fábio Colaborador', 'ativo', 132.16, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-07e1253b01', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4621', 'Gisele Colaborador', 'pendente', 406.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-07e1253b01', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1030', 'Hugo Colaborador', 'concluido', 210.3, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-07e1253b01', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2695', 'Ana Solicitacao', 'cancelado', 446.95, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-93695', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1164', 'Bruno Solicitacao', 'ativo', 311.64, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-30164', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1583', 'Carla Solicitacao', 'cancelado', 155.83, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-14583', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9558', 'Diego Solicitacao', 'concluido', 505.58, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-99558', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3782', 'Elena Solicitacao', 'concluido', 107.82, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-59782', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7631', 'Fábio Solicitacao', 'cancelado', 426.31, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-91631', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2785', 'Gisele Solicitacao', 'pendente', 267.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-75785', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5769', 'Hugo Solicitacao', 'pendente', 327.69, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-07e1253b01', 'REF-81769', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6882', 'Ana Aprovacao', 'concluido', 328.82, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8408', 'Bruno Aprovacao', 'ativo', 84.08, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3056', 'Carla Aprovacao', 'ativo', 480.56, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7813', 'Diego Aprovacao', 'pendente', 68.13, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3563', 'Elena Aprovacao', 'cancelado', 445.63, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8673', 'Fábio Aprovacao', 'pendente', 296.73, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6332', 'Gisele Aprovacao', 'ativo', 123.32, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7994', 'Hugo Aprovacao', 'concluido', 379.94, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-07e1253b01');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8740', 'Ana Anexo', 'ativo', 97.4, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7199', 'Bruno Anexo', 'cancelado', 441.99, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4191', 'Carla Anexo', 'cancelado', 71.91, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2942', 'Diego Anexo', 'concluido', 329.42, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4018', 'Elena Anexo', 'concluido', 230.18, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7662', 'Fábio Anexo', 'concluido', 66.62, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8884', 'Gisele Anexo', 'ativo', 138.84, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-07e1253b01');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6164', 'Hugo Anexo', 'ativo', 461.64, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-07e1253b01');
