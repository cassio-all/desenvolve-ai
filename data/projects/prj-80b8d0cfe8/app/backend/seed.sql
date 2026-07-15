-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-80b8d0cfe8
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2866', 'Ana Colaborador', 'concluido', 398.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8110', 'Bruno Colaborador', 'concluido', 411.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8387', 'Carla Colaborador', 'cancelado', 173.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5770', 'Diego Colaborador', 'concluido', 327.7, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9869', 'Elena Colaborador', 'pendente', 398.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2854', 'Fábio Colaborador', 'concluido', 78.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9366', 'Gisele Colaborador', 'concluido', 303.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3652', 'Hugo Colaborador', 'ativo', 196.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7818', 'Ana Solicitacao', 'concluido', 78.18, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-56818', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1013', 'Bruno Solicitacao', 'pendente', 270.13, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-76013', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8679', 'Carla Solicitacao', 'cancelado', 146.79, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-13679', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8203', 'Diego Solicitacao', 'cancelado', 112.03, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-60203', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6674', 'Elena Solicitacao', 'concluido', 296.74, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-78674', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1357', 'Fábio Solicitacao', 'pendente', 473.57, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-46357', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1103', 'Gisele Solicitacao', 'cancelado', 221.03, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-71103', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7437', 'Hugo Solicitacao', 'pendente', 134.37, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-80b8d0cfe8', 'REF-12437', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1574', 'Ana Aprovacao', 'concluido', 465.74, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4138', 'Bruno Aprovacao', 'concluido', 431.38, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4419', 'Carla Aprovacao', 'cancelado', 314.19, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9830', 'Diego Aprovacao', 'concluido', 378.3, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8274', 'Elena Aprovacao', 'concluido', 52.74, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9950', 'Fábio Aprovacao', 'concluido', 349.5, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2077', 'Gisele Aprovacao', 'pendente', 130.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7078', 'Hugo Aprovacao', 'concluido', 320.78, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3901', 'Ana Anexo', 'pendente', 379.01, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8159', 'Bruno Anexo', 'cancelado', 271.59, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2946', 'Carla Anexo', 'concluido', 19.46, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8477', 'Diego Anexo', 'pendente', 484.77, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5055', 'Elena Anexo', 'cancelado', 440.55, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5914', 'Fábio Anexo', 'concluido', 129.14, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9740', 'Gisele Anexo', 'ativo', 117.4, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3828', 'Hugo Anexo', 'ativo', 298.28, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-80b8d0cfe8');
