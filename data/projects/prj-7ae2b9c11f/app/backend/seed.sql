-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7ae2b9c11f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2648', 'Ana Colaborador', 'ativo', 116.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1452', 'Bruno Colaborador', 'ativo', 74.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8363', 'Carla Colaborador', 'cancelado', 163.63, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5216', 'Diego Colaborador', 'ativo', 142.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5009', 'Elena Colaborador', 'pendente', 350.09, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7098', 'Fábio Colaborador', 'concluido', 20.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6048', 'Gisele Colaborador', 'ativo', 180.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7048', 'Hugo Colaborador', 'ativo', 330.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8222', 'Ana Solicitacao', 'concluido', 482.22, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-97222', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8899', 'Bruno Solicitacao', 'cancelado', 488.99, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-47899', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6470', 'Carla Solicitacao', 'concluido', 444.7, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-93470', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1281', 'Diego Solicitacao', 'pendente', 112.81, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-60281', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1963', 'Elena Solicitacao', 'cancelado', 239.63, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-22963', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7722', 'Fábio Solicitacao', 'concluido', 97.22, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-58722', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9365', 'Gisele Solicitacao', 'pendente', 363.65, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-85365', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2927', 'Hugo Solicitacao', 'cancelado', 439.27, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7ae2b9c11f', 'REF-42927', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6235', 'Ana Aprovacao', 'cancelado', 112.35, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5946', 'Bruno Aprovacao', 'concluido', 39.46, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5766', 'Carla Aprovacao', 'concluido', 257.66, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8787', 'Diego Aprovacao', 'cancelado', 327.87, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5366', 'Elena Aprovacao', 'concluido', 243.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6936', 'Fábio Aprovacao', 'ativo', 239.36, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3481', 'Gisele Aprovacao', 'pendente', 244.81, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7111', 'Hugo Aprovacao', 'cancelado', 121.11, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4432', 'Ana Anexo', 'ativo', 94.32, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2306', 'Bruno Anexo', 'concluido', 403.06, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4429', 'Carla Anexo', 'pendente', 224.29, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7344', 'Diego Anexo', 'ativo', 453.44, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4388', 'Elena Anexo', 'ativo', 173.88, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4811', 'Fábio Anexo', 'cancelado', 68.11, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2741', 'Gisele Anexo', 'pendente', 357.41, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4807', 'Hugo Anexo', 'cancelado', 508.07, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7ae2b9c11f');
