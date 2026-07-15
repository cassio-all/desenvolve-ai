-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cf72e881c4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1089', 'Ana Colaborador', 'pendente', 430.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4473', 'Bruno Colaborador', 'pendente', 344.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9296', 'Carla Colaborador', 'ativo', 442.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5340', 'Diego Colaborador', 'ativo', 33.4, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6908', 'Elena Colaborador', 'ativo', 449.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6698', 'Fábio Colaborador', 'concluido', 206.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9892', 'Gisele Colaborador', 'ativo', 208.92, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5790', 'Hugo Colaborador', 'concluido', 497.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6891', 'Ana Solicitacao', 'cancelado', 238.91, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-22891', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9276', 'Bruno Solicitacao', 'ativo', 492.76, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-98276', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2104', 'Carla Solicitacao', 'ativo', 231.04, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-22104', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5932', 'Diego Solicitacao', 'ativo', 439.32, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-42932', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1927', 'Elena Solicitacao', 'cancelado', 509.27, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-49927', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9292', 'Fábio Solicitacao', 'ativo', 252.92, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-24292', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6462', 'Gisele Solicitacao', 'concluido', 74.62, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-56462', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4836', 'Hugo Solicitacao', 'ativo', 168.36, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-cf72e881c4', 'REF-65836', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5380', 'Ana Aprovacao', 'ativo', 43.8, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6863', 'Bruno Aprovacao', 'cancelado', 328.63, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7363', 'Carla Aprovacao', 'cancelado', 493.63, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5323', 'Diego Aprovacao', 'cancelado', 383.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3101', 'Elena Aprovacao', 'pendente', 351.01, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3759', 'Fábio Aprovacao', 'cancelado', 287.59, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3675', 'Gisele Aprovacao', 'cancelado', 276.75, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1279', 'Hugo Aprovacao', 'cancelado', 122.79, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-cf72e881c4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7028', 'Ana Anexo', 'ativo', 170.28, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9443', 'Bruno Anexo', 'cancelado', 394.43, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7967', 'Carla Anexo', 'cancelado', 459.67, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8071', 'Diego Anexo', 'cancelado', 220.71, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3273', 'Elena Anexo', 'pendente', 162.73, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2894', 'Fábio Anexo', 'concluido', 428.94, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9917', 'Gisele Anexo', 'pendente', 239.17, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-cf72e881c4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3483', 'Hugo Anexo', 'cancelado', 154.83, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-cf72e881c4');
