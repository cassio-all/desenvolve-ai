-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8d29c50f27
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9857', 'Ana Colaborador', 'pendente', 188.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3874', 'Bruno Colaborador', 'concluido', 178.74, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9880', 'Carla Colaborador', 'ativo', 88.8, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7869', 'Diego Colaborador', 'pendente', 88.69, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6643', 'Elena Colaborador', 'cancelado', 136.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9074', 'Fábio Colaborador', 'concluido', 70.74, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8979', 'Gisele Colaborador', 'cancelado', 269.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3563', 'Hugo Colaborador', 'cancelado', 435.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3711', 'Ana Solicitacao', 'cancelado', 167.11, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-15711', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5216', 'Bruno Solicitacao', 'ativo', 142.16, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-13216', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2275', 'Carla Solicitacao', 'cancelado', 172.75, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-66275', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3604', 'Diego Solicitacao', 'ativo', 66.04, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-05604', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4433', 'Elena Solicitacao', 'pendente', 254.33, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-24433', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8844', 'Fábio Solicitacao', 'ativo', 418.44, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-90844', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8191', 'Gisele Solicitacao', 'cancelado', 201.91, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-19191', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1711', 'Hugo Solicitacao', 'cancelado', 107.11, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-8d29c50f27', 'REF-59711', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7181', 'Ana Aprovacao', 'pendente', 161.81, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8588', 'Bruno Aprovacao', 'ativo', 195.88, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7017', 'Carla Aprovacao', 'pendente', 50.17, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6406', 'Diego Aprovacao', 'concluido', 384.06, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1766', 'Elena Aprovacao', 'concluido', 327.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4537', 'Fábio Aprovacao', 'pendente', 315.37, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7166', 'Gisele Aprovacao', 'concluido', 361.66, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2763', 'Hugo Aprovacao', 'cancelado', 457.63, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-8d29c50f27');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5973', 'Ana Anexo', 'pendente', 129.73, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7183', 'Bruno Anexo', 'cancelado', 461.83, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6089', 'Carla Anexo', 'pendente', 10.89, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9381', 'Diego Anexo', 'pendente', 403.81, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3431', 'Elena Anexo', 'cancelado', 484.31, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3361', 'Fábio Anexo', 'pendente', 273.61, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9109', 'Gisele Anexo', 'pendente', 461.09, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-8d29c50f27');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1414', 'Hugo Anexo', 'concluido', 494.14, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-8d29c50f27');
