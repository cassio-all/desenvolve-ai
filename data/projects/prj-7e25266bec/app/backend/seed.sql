-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7e25266bec
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2278', 'Ana Colaborador', 'concluido', 132.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7e25266bec', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6972', 'Bruno Colaborador', 'ativo', 319.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7e25266bec', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8706', 'Carla Colaborador', 'concluido', 67.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7e25266bec', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7056', 'Diego Colaborador', 'ativo', 450.56, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7e25266bec', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8933', 'Elena Colaborador', 'pendente', 379.33, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7e25266bec', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2401', 'Fábio Colaborador', 'pendente', 54.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7e25266bec', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4360', 'Gisele Colaborador', 'ativo', 373.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7e25266bec', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2567', 'Hugo Colaborador', 'cancelado', 215.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7e25266bec', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5971', 'Ana Solicitacao', 'cancelado', 189.71, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-17971', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5120', 'Bruno Solicitacao', 'ativo', 431.2, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-42120', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1055', 'Carla Solicitacao', 'cancelado', 330.55, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-82055', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6716', 'Diego Solicitacao', 'ativo', 157.16, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-64716', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4359', 'Elena Solicitacao', 'cancelado', 323.59, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-31359', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6585', 'Fábio Solicitacao', 'pendente', 235.85, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-72585', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1277', 'Gisele Solicitacao', 'pendente', 432.77, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-92277', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8163', 'Hugo Solicitacao', 'cancelado', 471.63, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7e25266bec', 'REF-46163', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1754', 'Ana Aprovacao', 'concluido', 237.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3995', 'Bruno Aprovacao', 'cancelado', 19.95, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8736', 'Carla Aprovacao', 'ativo', 267.36, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7811', 'Diego Aprovacao', 'cancelado', 488.11, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2637', 'Elena Aprovacao', 'pendente', 46.37, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5630', 'Fábio Aprovacao', 'concluido', 136.3, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8906', 'Gisele Aprovacao', 'concluido', 89.06, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5501', 'Hugo Aprovacao', 'pendente', 355.01, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7e25266bec');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9749', 'Ana Anexo', 'pendente', 367.49, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8282', 'Bruno Anexo', 'concluido', 262.82, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9002', 'Carla Anexo', 'concluido', 110.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8839', 'Diego Anexo', 'cancelado', 148.39, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1678', 'Elena Anexo', 'concluido', 346.78, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5717', 'Fábio Anexo', 'pendente', 277.17, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8385', 'Gisele Anexo', 'pendente', 503.85, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7e25266bec');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8605', 'Hugo Anexo', 'pendente', 426.05, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7e25266bec');
