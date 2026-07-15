-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bd79bc578c
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4466', 'Ana Colaborador', 'concluido', 174.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3965', 'Bruno Colaborador', 'pendente', 309.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9734', 'Carla Colaborador', 'concluido', 107.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7503', 'Diego Colaborador', 'cancelado', 225.03, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5623', 'Elena Colaborador', 'cancelado', 106.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3276', 'Fábio Colaborador', 'ativo', 262.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2116', 'Gisele Colaborador', 'ativo', 121.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3971', 'Hugo Colaborador', 'cancelado', 499.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4359', 'Ana Solicitacao', 'cancelado', 53.59, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-04359', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8018', 'Bruno Solicitacao', 'concluido', 110.18, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-60018', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1720', 'Carla Solicitacao', 'ativo', 57.2, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-54720', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1066', 'Diego Solicitacao', 'concluido', 80.66, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-57066', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3645', 'Elena Solicitacao', 'pendente', 506.45, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-49645', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9191', 'Fábio Solicitacao', 'cancelado', 241.91, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-23191', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1897', 'Gisele Solicitacao', 'pendente', 118.97, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-60897', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4119', 'Hugo Solicitacao', 'cancelado', 111.19, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-bd79bc578c', 'REF-10119', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9532', 'Ana Aprovacao', 'ativo', 325.32, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3750', 'Bruno Aprovacao', 'concluido', 187.5, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7923', 'Carla Aprovacao', 'cancelado', 299.23, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1634', 'Diego Aprovacao', 'concluido', 196.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5817', 'Elena Aprovacao', 'pendente', 458.17, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2290', 'Fábio Aprovacao', 'concluido', 22.9, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1887', 'Gisele Aprovacao', 'cancelado', 138.87, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3632', 'Hugo Aprovacao', 'ativo', 276.32, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-bd79bc578c');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2250', 'Ana Anexo', 'concluido', 292.5, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1760', 'Bruno Anexo', 'ativo', 197.6, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7591', 'Carla Anexo', 'cancelado', 375.91, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1933', 'Diego Anexo', 'pendente', 109.33, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9097', 'Elena Anexo', 'pendente', 160.97, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2118', 'Fábio Anexo', 'concluido', 161.18, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4522', 'Gisele Anexo', 'concluido', 355.22, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-bd79bc578c');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8934', 'Hugo Anexo', 'concluido', 39.34, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-bd79bc578c');
