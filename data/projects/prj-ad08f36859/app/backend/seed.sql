-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ad08f36859
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9266', 'Ana Colaborador', 'concluido', 252.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ad08f36859', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4456', 'Bruno Colaborador', 'ativo', 114.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ad08f36859', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5558', 'Carla Colaborador', 'concluido', 485.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ad08f36859', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3272', 'Diego Colaborador', 'ativo', 72.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ad08f36859', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4296', 'Elena Colaborador', 'ativo', 252.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ad08f36859', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2225', 'Fábio Colaborador', 'pendente', 362.25, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ad08f36859', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2640', 'Gisele Colaborador', 'ativo', 76.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ad08f36859', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3283', 'Hugo Colaborador', 'cancelado', 92.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ad08f36859', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1793', 'Ana Solicitacao', 'pendente', 507.93, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-99793', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3484', 'Bruno Solicitacao', 'ativo', 14.84, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-50484', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6980', 'Carla Solicitacao', 'ativo', 309.8, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-29980', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1675', 'Diego Solicitacao', 'cancelado', 116.75, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-60675', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1283', 'Elena Solicitacao', 'cancelado', 502.83, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-49283', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9902', 'Fábio Solicitacao', 'concluido', 379.02, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-36902', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9934', 'Gisele Solicitacao', 'concluido', 369.34, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-35934', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6234', 'Hugo Solicitacao', 'concluido', 362.34, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ad08f36859', 'REF-85234', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9812', 'Ana Aprovacao', 'ativo', 498.12, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2019', 'Bruno Aprovacao', 'cancelado', 260.19, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3004', 'Carla Aprovacao', 'ativo', 70.04, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3000', 'Diego Aprovacao', 'ativo', 400.0, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5668', 'Elena Aprovacao', 'ativo', 396.68, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6102', 'Fábio Aprovacao', 'concluido', 351.02, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8703', 'Gisele Aprovacao', 'cancelado', 267.03, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7220', 'Hugo Aprovacao', 'ativo', 82.2, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ad08f36859');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6176', 'Ana Anexo', 'ativo', 351.76, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7690', 'Bruno Anexo', 'concluido', 166.9, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1802', 'Carla Anexo', 'concluido', 178.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1500', 'Diego Anexo', 'ativo', 305.0, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7151', 'Elena Anexo', 'cancelado', 181.51, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7751', 'Fábio Anexo', 'cancelado', 187.51, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6352', 'Gisele Anexo', 'ativo', 493.52, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ad08f36859');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8456', 'Hugo Anexo', 'ativo', 434.56, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ad08f36859');
