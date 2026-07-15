-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-975f6d419b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2676', 'Ana Colaborador', 'ativo', 266.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-975f6d419b', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5671', 'Bruno Colaborador', 'cancelado', 476.71, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-975f6d419b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1991', 'Carla Colaborador', 'cancelado', 349.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-975f6d419b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6502', 'Diego Colaborador', 'concluido', 55.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-975f6d419b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1106', 'Elena Colaborador', 'concluido', 321.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-975f6d419b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2646', 'Fábio Colaborador', 'concluido', 436.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-975f6d419b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7782', 'Gisele Colaborador', 'concluido', 387.82, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-975f6d419b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7525', 'Hugo Colaborador', 'pendente', 435.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-975f6d419b', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6408', 'Ana Solicitacao', 'ativo', 124.08, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-11408', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7178', 'Bruno Solicitacao', 'concluido', 231.78, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-72178', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1880', 'Carla Solicitacao', 'ativo', 258.8, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-74880', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6990', 'Diego Solicitacao', 'concluido', 449.9, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-43990', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5820', 'Elena Solicitacao', 'ativo', 248.2, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-23820', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4512', 'Fábio Solicitacao', 'ativo', 35.12, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-52512', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5438', 'Gisele Solicitacao', 'concluido', 384.38, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-87438', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7681', 'Hugo Solicitacao', 'pendente', 116.81, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-975f6d419b', 'REF-10681', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8142', 'Ana Aprovacao', 'concluido', 311.42, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8771', 'Bruno Aprovacao', 'cancelado', 157.71, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9018', 'Carla Aprovacao', 'concluido', 60.18, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9207', 'Diego Aprovacao', 'cancelado', 432.07, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1717', 'Elena Aprovacao', 'pendente', 507.17, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1166', 'Fábio Aprovacao', 'concluido', 351.66, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8680', 'Gisele Aprovacao', 'ativo', 166.8, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4987', 'Hugo Aprovacao', 'cancelado', 249.87, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-975f6d419b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4568', 'Ana Anexo', 'ativo', 385.68, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8955', 'Bruno Anexo', 'cancelado', 249.55, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1186', 'Carla Anexo', 'concluido', 381.86, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2816', 'Diego Anexo', 'ativo', 378.16, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4035', 'Elena Anexo', 'cancelado', 320.35, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4857', 'Fábio Anexo', 'pendente', 318.57, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4248', 'Gisele Anexo', 'ativo', 282.48, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-975f6d419b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1061', 'Hugo Anexo', 'pendente', 430.61, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-975f6d419b');
