-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4fe83d92df
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1315', 'Ana Colaborador', 'cancelado', 333.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7360', 'Bruno Colaborador', 'ativo', 223.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8511', 'Carla Colaborador', 'cancelado', 465.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2089', 'Diego Colaborador', 'pendente', 30.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3480', 'Elena Colaborador', 'ativo', 294.8, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2291', 'Fábio Colaborador', 'cancelado', 442.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8078', 'Gisele Colaborador', 'concluido', 500.78, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9415', 'Hugo Colaborador', 'cancelado', 294.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2090', 'Ana Solicitacao', 'concluido', 50.9, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-04090', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4231', 'Bruno Solicitacao', 'cancelado', 292.31, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-28231', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2394', 'Carla Solicitacao', 'concluido', 493.94, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-98394', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2273', 'Diego Solicitacao', 'pendente', 402.73, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-39273', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5939', 'Elena Solicitacao', 'cancelado', 19.39, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-00939', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7084', 'Fábio Solicitacao', 'ativo', 330.84, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-32084', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1948', 'Gisele Solicitacao', 'ativo', 159.48, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-64948', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2179', 'Hugo Solicitacao', 'cancelado', 61.79, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4fe83d92df', 'REF-05179', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9196', 'Ana Aprovacao', 'ativo', 471.96, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3397', 'Bruno Aprovacao', 'pendente', 263.97, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7880', 'Carla Aprovacao', 'ativo', 178.8, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5553', 'Diego Aprovacao', 'pendente', 65.53, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5733', 'Elena Aprovacao', 'pendente', 187.33, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6278', 'Fábio Aprovacao', 'concluido', 122.78, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9230', 'Gisele Aprovacao', 'concluido', 302.3, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9809', 'Hugo Aprovacao', 'pendente', 138.09, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4fe83d92df');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4038', 'Ana Anexo', 'concluido', 10.38, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6080', 'Bruno Anexo', 'ativo', 110.8, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2124', 'Carla Anexo', 'ativo', 341.24, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8959', 'Diego Anexo', 'cancelado', 89.59, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5792', 'Elena Anexo', 'ativo', 367.92, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1472', 'Fábio Anexo', 'ativo', 274.72, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3074', 'Gisele Anexo', 'concluido', 290.74, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4fe83d92df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9346', 'Hugo Anexo', 'concluido', 453.46, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4fe83d92df');
