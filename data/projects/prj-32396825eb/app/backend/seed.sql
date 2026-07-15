-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-32396825eb
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9995', 'Ana Colaborador', 'cancelado', 189.95, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-32396825eb', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9897', 'Bruno Colaborador', 'pendente', 98.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-32396825eb', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4269', 'Carla Colaborador', 'pendente', 462.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-32396825eb', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6292', 'Diego Colaborador', 'ativo', 152.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-32396825eb', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5700', 'Elena Colaborador', 'ativo', 417.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-32396825eb', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3649', 'Fábio Colaborador', 'pendente', 506.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-32396825eb', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1540', 'Gisele Colaborador', 'ativo', 25.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-32396825eb', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3514', 'Hugo Colaborador', 'concluido', 345.14, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-32396825eb', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9075', 'Ana Solicitacao', 'cancelado', 190.75, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-68075', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3310', 'Bruno Solicitacao', 'concluido', 313.1, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-30310', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3637', 'Carla Solicitacao', 'pendente', 446.37, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-93637', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9724', 'Diego Solicitacao', 'ativo', 397.24, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-88724', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4255', 'Elena Solicitacao', 'cancelado', 252.55, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-74255', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2362', 'Fábio Solicitacao', 'concluido', 353.62, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-34362', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9812', 'Gisele Solicitacao', 'ativo', 28.12, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-51812', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5728', 'Hugo Solicitacao', 'ativo', 187.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-32396825eb', 'REF-17728', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7570', 'Ana Aprovacao', 'concluido', 295.7, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5456', 'Bruno Aprovacao', 'ativo', 314.56, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9357', 'Carla Aprovacao', 'pendente', 33.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6716', 'Diego Aprovacao', 'ativo', 297.16, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5666', 'Elena Aprovacao', 'concluido', 216.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6275', 'Fábio Aprovacao', 'cancelado', 32.75, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3130', 'Gisele Aprovacao', 'concluido', 431.3, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3598', 'Hugo Aprovacao', 'concluido', 175.98, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-32396825eb');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6261', 'Ana Anexo', 'pendente', 232.61, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2341', 'Bruno Anexo', 'pendente', 133.41, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8602', 'Carla Anexo', 'concluido', 96.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3491', 'Diego Anexo', 'cancelado', 114.91, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1543', 'Elena Anexo', 'cancelado', 295.43, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7339', 'Fábio Anexo', 'cancelado', 173.39, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8834', 'Gisele Anexo', 'concluido', 508.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-32396825eb');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7615', 'Hugo Anexo', 'cancelado', 66.15, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-32396825eb');
