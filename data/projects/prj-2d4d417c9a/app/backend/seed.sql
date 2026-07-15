-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2d4d417c9a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4706', 'Ana Colaborador', 'concluido', 107.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2513', 'Bruno Colaborador', 'pendente', 165.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6076', 'Carla Colaborador', 'ativo', 490.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2263', 'Diego Colaborador', 'cancelado', 362.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3226', 'Elena Colaborador', 'concluido', 332.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2780', 'Fábio Colaborador', 'ativo', 307.8, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5410', 'Gisele Colaborador', 'concluido', 344.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3248', 'Hugo Colaborador', 'ativo', 172.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3321', 'Ana Solicitacao', 'pendente', 443.21, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-43321', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3636', 'Bruno Solicitacao', 'ativo', 226.36, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-21636', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8331', 'Carla Solicitacao', 'cancelado', 113.31, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-60331', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6315', 'Diego Solicitacao', 'cancelado', 213.15, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-70315', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3629', 'Elena Solicitacao', 'pendente', 206.29, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-69629', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1829', 'Fábio Solicitacao', 'pendente', 138.29, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-12829', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5519', 'Gisele Solicitacao', 'cancelado', 175.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-66519', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8633', 'Hugo Solicitacao', 'pendente', 246.33, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-2d4d417c9a', 'REF-73633', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1258', 'Ana Aprovacao', 'concluido', 242.58, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8013', 'Bruno Aprovacao', 'pendente', 220.13, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1873', 'Carla Aprovacao', 'pendente', 228.73, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8205', 'Diego Aprovacao', 'pendente', 172.05, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5630', 'Elena Aprovacao', 'concluido', 436.3, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7987', 'Fábio Aprovacao', 'cancelado', 309.87, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4744', 'Gisele Aprovacao', 'ativo', 417.44, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6165', 'Hugo Aprovacao', 'pendente', 171.65, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-2d4d417c9a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4099', 'Ana Anexo', 'cancelado', 190.99, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2185', 'Bruno Anexo', 'pendente', 131.85, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1582', 'Carla Anexo', 'concluido', 205.82, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1490', 'Diego Anexo', 'concluido', 184.9, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9938', 'Elena Anexo', 'concluido', 249.38, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1812', 'Fábio Anexo', 'ativo', 468.12, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2672', 'Gisele Anexo', 'ativo', 366.72, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5461', 'Hugo Anexo', 'pendente', 174.61, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-2d4d417c9a');
