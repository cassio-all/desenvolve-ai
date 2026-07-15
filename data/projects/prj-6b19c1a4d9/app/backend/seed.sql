-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6b19c1a4d9
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2088', 'Ana Colaborador', 'ativo', 310.88, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7428', 'Bruno Colaborador', 'ativo', 234.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5797', 'Carla Colaborador', 'pendente', 237.97, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4687', 'Diego Colaborador', 'cancelado', 36.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2841', 'Elena Colaborador', 'pendente', 338.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2625', 'Fábio Colaborador', 'pendente', 276.25, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8642', 'Gisele Colaborador', 'concluido', 386.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1783', 'Hugo Colaborador', 'cancelado', 477.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6862', 'Ana Solicitacao', 'concluido', 458.62, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-44862', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4308', 'Bruno Solicitacao', 'ativo', 343.08, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-83308', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2553', 'Carla Solicitacao', 'pendente', 475.53, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-96553', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2270', 'Diego Solicitacao', 'concluido', 332.7, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-32270', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1905', 'Elena Solicitacao', 'pendente', 429.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-41905', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9918', 'Fábio Solicitacao', 'concluido', 349.18, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-83918', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9833', 'Gisele Solicitacao', 'pendente', 178.33, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-16833', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7033', 'Hugo Solicitacao', 'pendente', 140.33, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6b19c1a4d9', 'REF-63033', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6582', 'Ana Aprovacao', 'concluido', 435.82, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7190', 'Bruno Aprovacao', 'concluido', 221.9, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5244', 'Carla Aprovacao', 'ativo', 282.44, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3199', 'Diego Aprovacao', 'cancelado', 251.99, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3626', 'Elena Aprovacao', 'concluido', 276.26, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3841', 'Fábio Aprovacao', 'pendente', 398.41, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5729', 'Gisele Aprovacao', 'pendente', 67.29, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8624', 'Hugo Aprovacao', 'ativo', 336.24, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4063', 'Ana Anexo', 'cancelado', 210.63, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4259', 'Bruno Anexo', 'cancelado', 492.59, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5895', 'Carla Anexo', 'cancelado', 208.95, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7282', 'Diego Anexo', 'concluido', 72.82, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3681', 'Elena Anexo', 'pendente', 196.81, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2609', 'Fábio Anexo', 'pendente', 446.09, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5776', 'Gisele Anexo', 'ativo', 327.76, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5355', 'Hugo Anexo', 'cancelado', 433.55, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6b19c1a4d9');
