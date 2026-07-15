-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bfe78ef0fb
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1180', 'Ana Colaborador', 'ativo', 91.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4082', 'Bruno Colaborador', 'concluido', 140.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8992', 'Carla Colaborador', 'ativo', 19.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6414', 'Diego Colaborador', 'concluido', 284.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6651', 'Elena Colaborador', 'cancelado', 306.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1242', 'Fábio Colaborador', 'concluido', 282.42, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9352', 'Gisele Colaborador', 'ativo', 183.52, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8836', 'Hugo Colaborador', 'ativo', 458.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7649', 'Ana Solicitacao', 'pendente', 136.49, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-12649', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6951', 'Bruno Solicitacao', 'cancelado', 469.51, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-45951', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2518', 'Carla Solicitacao', 'concluido', 385.18, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-87518', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5290', 'Diego Solicitacao', 'concluido', 202.9, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-19290', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4898', 'Elena Solicitacao', 'concluido', 408.98, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-39898', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9913', 'Fábio Solicitacao', 'pendente', 179.13, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-66913', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9411', 'Gisele Solicitacao', 'cancelado', 164.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-65411', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5219', 'Hugo Solicitacao', 'cancelado', 402.19, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-bfe78ef0fb', 'REF-39219', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8437', 'Ana Aprovacao', 'pendente', 444.37, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7106', 'Bruno Aprovacao', 'concluido', 131.06, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2954', 'Carla Aprovacao', 'concluido', 489.54, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6306', 'Diego Aprovacao', 'concluido', 223.06, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3134', 'Elena Aprovacao', 'concluido', 411.34, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3944', 'Fábio Aprovacao', 'ativo', 99.44, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9449', 'Gisele Aprovacao', 'pendente', 174.49, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5997', 'Hugo Aprovacao', 'pendente', 119.97, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2058', 'Ana Anexo', 'concluido', 360.58, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2370', 'Bruno Anexo', 'concluido', 133.7, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2632', 'Carla Anexo', 'ativo', 336.32, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1865', 'Diego Anexo', 'pendente', 338.65, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6801', 'Elena Anexo', 'pendente', 338.01, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7115', 'Fábio Anexo', 'cancelado', 311.15, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6306', 'Gisele Anexo', 'concluido', 443.06, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5022', 'Hugo Anexo', 'concluido', 210.22, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-bfe78ef0fb');
