-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ded7da0a81
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1922', 'Ana Colaborador', 'concluido', 489.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9733', 'Bruno Colaborador', 'pendente', 227.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6326', 'Carla Colaborador', 'concluido', 263.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3050', 'Diego Colaborador', 'concluido', 130.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7281', 'Elena Colaborador', 'pendente', 292.81, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8437', 'Fábio Colaborador', 'pendente', 194.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2413', 'Gisele Colaborador', 'pendente', 64.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7231', 'Hugo Colaborador', 'cancelado', 102.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7155', 'Ana Solicitacao', 'cancelado', 51.55, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-54155', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1396', 'Bruno Solicitacao', 'ativo', 453.96, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-44396', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8378', 'Carla Solicitacao', 'concluido', 433.78, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-42378', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7746', 'Diego Solicitacao', 'concluido', 297.46, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-28746', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2342', 'Elena Solicitacao', 'concluido', 13.42, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-50342', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1816', 'Fábio Solicitacao', 'ativo', 328.16, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-31816', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3696', 'Gisele Solicitacao', 'ativo', 326.96, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-31696', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5270', 'Hugo Solicitacao', 'concluido', 32.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ded7da0a81', 'REF-02270', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6490', 'Ana Aprovacao', 'concluido', 314.9, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7564', 'Bruno Aprovacao', 'ativo', 415.64, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5168', 'Carla Aprovacao', 'ativo', 491.68, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3573', 'Diego Aprovacao', 'pendente', 355.73, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4884', 'Elena Aprovacao', 'ativo', 88.84, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5174', 'Fábio Aprovacao', 'concluido', 201.74, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7301', 'Gisele Aprovacao', 'pendente', 123.01, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8471', 'Hugo Aprovacao', 'cancelado', 184.71, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ded7da0a81');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7395', 'Ana Anexo', 'cancelado', 103.95, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6351', 'Bruno Anexo', 'cancelado', 433.51, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7832', 'Carla Anexo', 'ativo', 18.32, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9872', 'Diego Anexo', 'ativo', 148.72, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5070', 'Elena Anexo', 'concluido', 170.7, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7643', 'Fábio Anexo', 'cancelado', 256.43, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5380', 'Gisele Anexo', 'ativo', 263.8, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ded7da0a81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6309', 'Hugo Anexo', 'pendente', 133.09, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ded7da0a81');
