-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bfad485ead
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5523', 'Ana Colaborador', 'cancelado', 365.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bfad485ead', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1207', 'Bruno Colaborador', 'cancelado', 282.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bfad485ead', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8539', 'Carla Colaborador', 'cancelado', 445.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bfad485ead', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5673', 'Diego Colaborador', 'pendente', 386.73, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bfad485ead', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4109', 'Elena Colaborador', 'pendente', 131.09, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bfad485ead', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1506', 'Fábio Colaborador', 'concluido', 505.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bfad485ead', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2183', 'Gisele Colaborador', 'cancelado', 81.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bfad485ead', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5912', 'Hugo Colaborador', 'ativo', 319.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bfad485ead', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5889', 'Ana Solicitacao', 'pendente', 218.89, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-70889', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3283', 'Bruno Solicitacao', 'cancelado', 342.83, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-83283', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7292', 'Carla Solicitacao', 'ativo', 202.92, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-69292', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1884', 'Diego Solicitacao', 'ativo', 458.84, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-44884', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6475', 'Elena Solicitacao', 'cancelado', 394.75, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-38475', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6342', 'Fábio Solicitacao', 'concluido', 303.42, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-79342', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9879', 'Gisele Solicitacao', 'cancelado', 468.79, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-95879', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4768', 'Hugo Solicitacao', 'ativo', 247.68, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-bfad485ead', 'REF-23768', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8401', 'Ana Aprovacao', 'pendente', 14.01, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7633', 'Bruno Aprovacao', 'pendente', 376.33, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3745', 'Carla Aprovacao', 'pendente', 187.45, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9935', 'Diego Aprovacao', 'cancelado', 259.35, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7920', 'Elena Aprovacao', 'ativo', 379.2, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4773', 'Fábio Aprovacao', 'pendente', 187.73, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8364', 'Gisele Aprovacao', 'ativo', 293.64, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8235', 'Hugo Aprovacao', 'cancelado', 312.35, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-bfad485ead');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3628', 'Ana Anexo', 'ativo', 486.28, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8422', 'Bruno Anexo', 'concluido', 194.22, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5347', 'Carla Anexo', 'cancelado', 33.47, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6498', 'Diego Anexo', 'concluido', 114.98, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3015', 'Elena Anexo', 'cancelado', 360.15, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3946', 'Fábio Anexo', 'concluido', 69.46, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8274', 'Gisele Anexo', 'concluido', 242.74, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-bfad485ead');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3474', 'Hugo Anexo', 'concluido', 304.74, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-bfad485ead');
