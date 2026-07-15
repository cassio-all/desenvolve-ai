-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c043b885df
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3695', 'Ana Colaborador', 'cancelado', 116.95, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c043b885df', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6348', 'Bruno Colaborador', 'ativo', 273.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c043b885df', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1844', 'Carla Colaborador', 'ativo', 218.44, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c043b885df', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1233', 'Diego Colaborador', 'pendente', 62.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c043b885df', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5428', 'Elena Colaborador', 'ativo', 54.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c043b885df', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7505', 'Fábio Colaborador', 'pendente', 25.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c043b885df', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1549', 'Gisele Colaborador', 'pendente', 165.49, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c043b885df', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3845', 'Hugo Colaborador', 'pendente', 508.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c043b885df', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6190', 'Ana Solicitacao', 'concluido', 111.9, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-10190', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9934', 'Bruno Solicitacao', 'concluido', 299.34, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-78934', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3424', 'Carla Solicitacao', 'ativo', 224.24, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-71424', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7586', 'Diego Solicitacao', 'concluido', 215.86, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-70586', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5441', 'Elena Solicitacao', 'pendente', 34.41, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-02441', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1793', 'Fábio Solicitacao', 'pendente', 157.93, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-64793', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5911', 'Gisele Solicitacao', 'cancelado', 99.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-08911', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2108', 'Hugo Solicitacao', 'ativo', 211.08, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-c043b885df', 'REF-20108', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3709', 'Ana Aprovacao', 'pendente', 377.09, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7030', 'Bruno Aprovacao', 'concluido', 180.3, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2883', 'Carla Aprovacao', 'cancelado', 478.83, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6874', 'Diego Aprovacao', 'concluido', 338.74, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6543', 'Elena Aprovacao', 'cancelado', 115.43, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2764', 'Fábio Aprovacao', 'ativo', 427.64, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3874', 'Gisele Aprovacao', 'concluido', 138.74, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6460', 'Hugo Aprovacao', 'ativo', 104.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-c043b885df');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5556', 'Ana Anexo', 'ativo', 165.56, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7264', 'Bruno Anexo', 'ativo', 462.64, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1148', 'Carla Anexo', 'ativo', 321.48, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4250', 'Diego Anexo', 'concluido', 92.5, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2872', 'Elena Anexo', 'ativo', 418.72, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5299', 'Fábio Anexo', 'cancelado', 482.99, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6079', 'Gisele Anexo', 'cancelado', 240.79, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-c043b885df');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2738', 'Hugo Anexo', 'concluido', 57.38, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-c043b885df');
