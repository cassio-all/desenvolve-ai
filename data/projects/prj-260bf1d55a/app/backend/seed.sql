-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-260bf1d55a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1210', 'Ana Colaborador', 'concluido', 352.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3911', 'Bruno Colaborador', 'cancelado', 89.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4904', 'Carla Colaborador', 'ativo', 499.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9132', 'Diego Colaborador', 'ativo', 161.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3489', 'Elena Colaborador', 'pendente', 294.89, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9936', 'Fábio Colaborador', 'ativo', 119.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8939', 'Gisele Colaborador', 'cancelado', 249.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6831', 'Hugo Colaborador', 'cancelado', 398.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7836', 'Ana Solicitacao', 'ativo', 318.36, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-80836', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1223', 'Bruno Solicitacao', 'cancelado', 262.23, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-75223', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6585', 'Carla Solicitacao', 'pendente', 55.85, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-04585', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9837', 'Diego Solicitacao', 'pendente', 278.37, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-26837', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4192', 'Elena Solicitacao', 'ativo', 31.92, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-02192', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6594', 'Fábio Solicitacao', 'concluido', 505.94, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-49594', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2813', 'Gisele Solicitacao', 'pendente', 58.13, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-04813', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5872', 'Hugo Solicitacao', 'ativo', 368.72, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-260bf1d55a', 'REF-35872', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9982', 'Ana Aprovacao', 'concluido', 59.82, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5356', 'Bruno Aprovacao', 'ativo', 263.56, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5239', 'Carla Aprovacao', 'cancelado', 412.39, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1061', 'Diego Aprovacao', 'pendente', 190.61, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2663', 'Elena Aprovacao', 'cancelado', 146.63, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2318', 'Fábio Aprovacao', 'concluido', 253.18, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9246', 'Gisele Aprovacao', 'concluido', 402.46, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1686', 'Hugo Aprovacao', 'concluido', 46.86, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-260bf1d55a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9703', 'Ana Anexo', 'cancelado', 157.03, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9213', 'Bruno Anexo', 'pendente', 142.13, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4615', 'Carla Anexo', 'cancelado', 436.15, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2045', 'Diego Anexo', 'pendente', 490.45, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8869', 'Elena Anexo', 'pendente', 108.69, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2696', 'Fábio Anexo', 'ativo', 56.96, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3642', 'Gisele Anexo', 'concluido', 456.42, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-260bf1d55a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6475', 'Hugo Anexo', 'cancelado', 44.75, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-260bf1d55a');
