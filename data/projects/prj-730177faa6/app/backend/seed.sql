-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-730177faa6
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9478', 'Ana Colaborador', 'concluido', 424.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-730177faa6', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2321', 'Bruno Colaborador', 'pendente', 163.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-730177faa6', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5794', 'Carla Colaborador', 'concluido', 387.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-730177faa6', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7566', 'Diego Colaborador', 'concluido', 165.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-730177faa6', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1740', 'Elena Colaborador', 'ativo', 37.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-730177faa6', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3823', 'Fábio Colaborador', 'cancelado', 288.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-730177faa6', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1984', 'Gisele Colaborador', 'ativo', 239.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-730177faa6', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8806', 'Hugo Colaborador', 'concluido', 188.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-730177faa6', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6275', 'Ana Solicitacao', 'cancelado', 152.75, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-64275', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1786', 'Bruno Solicitacao', 'concluido', 327.86, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-81786', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6489', 'Carla Solicitacao', 'pendente', 474.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-46489', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7027', 'Diego Solicitacao', 'cancelado', 340.27, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-33027', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9390', 'Elena Solicitacao', 'concluido', 503.9, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-99390', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9649', 'Fábio Solicitacao', 'pendente', 276.49, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-76649', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7285', 'Gisele Solicitacao', 'pendente', 482.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-47285', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1904', 'Hugo Solicitacao', 'ativo', 219.04, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-730177faa6', 'REF-20904', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9557', 'Ana Aprovacao', 'pendente', 365.57, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3458', 'Bruno Aprovacao', 'concluido', 474.58, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4156', 'Carla Aprovacao', 'ativo', 151.56, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5998', 'Diego Aprovacao', 'concluido', 329.98, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6903', 'Elena Aprovacao', 'cancelado', 189.03, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9430', 'Fábio Aprovacao', 'concluido', 244.3, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5423', 'Gisele Aprovacao', 'cancelado', 164.23, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6358', 'Hugo Aprovacao', 'concluido', 343.58, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-730177faa6');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6167', 'Ana Anexo', 'cancelado', 101.67, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6575', 'Bruno Anexo', 'cancelado', 105.75, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5764', 'Carla Anexo', 'ativo', 397.64, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6494', 'Diego Anexo', 'concluido', 114.94, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7514', 'Elena Anexo', 'concluido', 435.14, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4300', 'Fábio Anexo', 'ativo', 163.0, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3072', 'Gisele Anexo', 'ativo', 10.72, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-730177faa6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4143', 'Hugo Anexo', 'cancelado', 301.43, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-730177faa6');
