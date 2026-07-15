-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ce50b38d2a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4291', 'Ana Colaborador', 'cancelado', 452.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9264', 'Bruno Colaborador', 'ativo', 122.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8815', 'Carla Colaborador', 'cancelado', 338.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2781', 'Diego Colaborador', 'pendente', 287.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5798', 'Elena Colaborador', 'concluido', 247.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7359', 'Fábio Colaborador', 'cancelado', 73.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7223', 'Gisele Colaborador', 'cancelado', 192.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7174', 'Hugo Colaborador', 'concluido', 211.74, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7287', 'Ana Solicitacao', 'cancelado', 42.87, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-03287', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1160', 'Bruno Solicitacao', 'ativo', 131.6, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-62160', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3916', 'Carla Solicitacao', 'ativo', 199.16, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-68916', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6795', 'Diego Solicitacao', 'cancelado', 367.95, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-35795', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8910', 'Elena Solicitacao', 'concluido', 39.1, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-52910', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6898', 'Fábio Solicitacao', 'concluido', 88.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-07898', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9345', 'Gisele Solicitacao', 'pendente', 83.45, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-57345', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1454', 'Hugo Solicitacao', 'concluido', 504.54, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ce50b38d2a', 'REF-49454', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5207', 'Ana Aprovacao', 'cancelado', 222.07, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1005', 'Bruno Aprovacao', 'pendente', 340.05, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5129', 'Carla Aprovacao', 'pendente', 91.29, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8353', 'Diego Aprovacao', 'pendente', 153.53, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7987', 'Elena Aprovacao', 'cancelado', 289.87, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2171', 'Fábio Aprovacao', 'cancelado', 31.71, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8020', 'Gisele Aprovacao', 'ativo', 220.2, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6241', 'Hugo Aprovacao', 'pendente', 152.41, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ce50b38d2a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9915', 'Ana Anexo', 'cancelado', 269.15, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1357', 'Bruno Anexo', 'pendente', 113.57, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6651', 'Carla Anexo', 'cancelado', 296.51, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2582', 'Diego Anexo', 'concluido', 245.82, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8458', 'Elena Anexo', 'concluido', 384.58, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3894', 'Fábio Anexo', 'concluido', 498.94, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7288', 'Gisele Anexo', 'ativo', 12.88, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3455', 'Hugo Anexo', 'cancelado', 224.55, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ce50b38d2a');
