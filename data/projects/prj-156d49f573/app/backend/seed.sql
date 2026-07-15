-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-156d49f573
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8025', 'Ana Colaborador', 'pendente', 290.25, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-156d49f573', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3757', 'Bruno Colaborador', 'pendente', 447.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-156d49f573', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3311', 'Carla Colaborador', 'cancelado', 413.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-156d49f573', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6178', 'Diego Colaborador', 'concluido', 21.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-156d49f573', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3294', 'Elena Colaborador', 'concluido', 192.94, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-156d49f573', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2421', 'Fábio Colaborador', 'pendente', 224.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-156d49f573', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4388', 'Gisele Colaborador', 'ativo', 63.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-156d49f573', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8190', 'Hugo Colaborador', 'concluido', 341.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-156d49f573', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4879', 'Ana Solicitacao', 'cancelado', 488.79, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-97879', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9135', 'Bruno Solicitacao', 'cancelado', 381.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-87135', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2893', 'Carla Solicitacao', 'pendente', 28.93, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-51893', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7411', 'Diego Solicitacao', 'cancelado', 424.11, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-91411', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9607', 'Elena Solicitacao', 'cancelado', 226.07, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-71607', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5520', 'Fábio Solicitacao', 'ativo', 35.2, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-52520', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6960', 'Gisele Solicitacao', 'ativo', 489.6, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-97960', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5344', 'Hugo Solicitacao', 'ativo', 143.44, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-156d49f573', 'REF-63344', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9994', 'Ana Aprovacao', 'concluido', 509.94, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9939', 'Bruno Aprovacao', 'cancelado', 289.39, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3965', 'Carla Aprovacao', 'pendente', 49.65, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8829', 'Diego Aprovacao', 'pendente', 198.29, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2533', 'Elena Aprovacao', 'pendente', 95.33, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7514', 'Fábio Aprovacao', 'concluido', 335.14, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7361', 'Gisele Aprovacao', 'pendente', 283.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9583', 'Hugo Aprovacao', 'cancelado', 45.83, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-156d49f573');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9382', 'Ana Anexo', 'concluido', 293.82, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9832', 'Bruno Anexo', 'ativo', 48.32, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5436', 'Carla Anexo', 'ativo', 254.36, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1659', 'Diego Anexo', 'cancelado', 106.59, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9134', 'Elena Anexo', 'concluido', 381.34, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2558', 'Fábio Anexo', 'concluido', 35.58, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8690', 'Gisele Anexo', 'concluido', 56.9, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-156d49f573');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5053', 'Hugo Anexo', 'pendente', 450.53, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-156d49f573');
