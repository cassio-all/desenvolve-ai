-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e77bd2cdef
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9373', 'Ana Colaborador', 'pendente', 383.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8891', 'Bruno Colaborador', 'cancelado', 218.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8578', 'Carla Colaborador', 'concluido', 45.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5459', 'Diego Colaborador', 'cancelado', 484.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8775', 'Elena Colaborador', 'cancelado', 147.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7439', 'Fábio Colaborador', 'cancelado', 394.39, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2062', 'Gisele Colaborador', 'concluido', 30.62, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5456', 'Hugo Colaborador', 'ativo', 154.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6177', 'Ana Solicitacao', 'pendente', 151.77, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-64177', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5599', 'Bruno Solicitacao', 'cancelado', 465.99, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-95599', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1951', 'Carla Solicitacao', 'cancelado', 309.51, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-79951', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8111', 'Diego Solicitacao', 'cancelado', 171.11, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-16111', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5369', 'Elena Solicitacao', 'pendente', 123.69, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-11369', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2076', 'Fábio Solicitacao', 'ativo', 190.76, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-18076', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6766', 'Gisele Solicitacao', 'concluido', 87.66, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-07766', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9157', 'Hugo Solicitacao', 'pendente', 151.57, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e77bd2cdef', 'REF-64157', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8523', 'Ana Aprovacao', 'cancelado', 435.23, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4533', 'Bruno Aprovacao', 'pendente', 215.33, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5441', 'Carla Aprovacao', 'pendente', 184.41, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2516', 'Diego Aprovacao', 'ativo', 55.16, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6317', 'Elena Aprovacao', 'pendente', 33.17, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8778', 'Fábio Aprovacao', 'concluido', 427.78, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3022', 'Gisele Aprovacao', 'concluido', 40.22, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5272', 'Hugo Aprovacao', 'ativo', 392.72, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e77bd2cdef');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2043', 'Ana Anexo', 'cancelado', 170.43, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1678', 'Bruno Anexo', 'concluido', 476.78, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2548', 'Carla Anexo', 'ativo', 405.48, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7408', 'Diego Anexo', 'ativo', 344.08, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9618', 'Elena Anexo', 'concluido', 396.18, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7382', 'Fábio Anexo', 'concluido', 133.82, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4681', 'Gisele Anexo', 'pendente', 486.81, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1378', 'Hugo Anexo', 'concluido', 73.78, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e77bd2cdef');
