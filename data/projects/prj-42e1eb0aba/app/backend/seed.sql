-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-42e1eb0aba
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8846', 'Ana Colaborador', 'concluido', 398.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5706', 'Bruno Colaborador', 'concluido', 417.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6912', 'Carla Colaborador', 'ativo', 379.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3767', 'Diego Colaborador', 'cancelado', 507.67, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7954', 'Elena Colaborador', 'concluido', 69.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7487', 'Fábio Colaborador', 'cancelado', 34.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1191', 'Gisele Colaborador', 'cancelado', 141.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3053', 'Hugo Colaborador', 'pendente', 390.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4056', 'Ana Solicitacao', 'ativo', 450.56, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-94056', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3362', 'Bruno Solicitacao', 'concluido', 273.62, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-26362', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2125', 'Carla Solicitacao', 'pendente', 211.25, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-70125', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6027', 'Diego Solicitacao', 'cancelado', 300.27, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-79027', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9552', 'Elena Solicitacao', 'ativo', 295.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-28552', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3959', 'Fábio Solicitacao', 'cancelado', 79.59, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-06959', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1539', 'Gisele Solicitacao', 'cancelado', 15.39, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-00539', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8796', 'Hugo Solicitacao', 'ativo', 507.96, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-42e1eb0aba', 'REF-99796', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2677', 'Ana Aprovacao', 'pendente', 306.77, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2633', 'Bruno Aprovacao', 'pendente', 116.33, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8573', 'Carla Aprovacao', 'pendente', 235.73, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4034', 'Diego Aprovacao', 'concluido', 490.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8429', 'Elena Aprovacao', 'pendente', 334.29, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7993', 'Fábio Aprovacao', 'pendente', 469.93, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9161', 'Gisele Aprovacao', 'pendente', 131.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3736', 'Hugo Aprovacao', 'ativo', 477.36, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-42e1eb0aba');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5188', 'Ana Anexo', 'ativo', 241.88, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3493', 'Bruno Anexo', 'pendente', 414.93, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1583', 'Carla Anexo', 'cancelado', 455.83, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3199', 'Diego Anexo', 'cancelado', 421.99, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8801', 'Elena Anexo', 'pendente', 38.01, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2771', 'Fábio Anexo', 'cancelado', 277.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8962', 'Gisele Anexo', 'concluido', 99.62, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7444', 'Hugo Anexo', 'ativo', 294.44, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-42e1eb0aba');
