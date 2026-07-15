-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ec2ccb3965
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9870', 'Ana Colaborador', 'concluido', 28.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7436', 'Bruno Colaborador', 'ativo', 134.36, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7378', 'Carla Colaborador', 'concluido', 183.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8915', 'Diego Colaborador', 'cancelado', 279.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6430', 'Elena Colaborador', 'concluido', 314.3, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2277', 'Fábio Colaborador', 'pendente', 212.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8301', 'Gisele Colaborador', 'pendente', 243.01, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7066', 'Hugo Colaborador', 'concluido', 20.66, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9248', 'Ana Solicitacao', 'ativo', 422.48, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-41248', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2260', 'Bruno Solicitacao', 'ativo', 452.6, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-44260', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1885', 'Carla Solicitacao', 'pendente', 398.85, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-38885', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1118', 'Diego Solicitacao', 'concluido', 501.18, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-99118', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4809', 'Elena Solicitacao', 'pendente', 248.09, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-73809', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7065', 'Fábio Solicitacao', 'pendente', 470.65, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-96065', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3963', 'Gisele Solicitacao', 'cancelado', 339.63, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-32963', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5328', 'Hugo Solicitacao', 'ativo', 453.28, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ec2ccb3965', 'REF-94328', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8759', 'Ana Aprovacao', 'cancelado', 407.59, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8737', 'Bruno Aprovacao', 'pendente', 407.37, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4592', 'Carla Aprovacao', 'ativo', 265.92, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8192', 'Diego Aprovacao', 'ativo', 491.92, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3740', 'Elena Aprovacao', 'ativo', 407.4, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8760', 'Fábio Aprovacao', 'ativo', 207.6, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1604', 'Gisele Aprovacao', 'ativo', 16.04, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8957', 'Hugo Aprovacao', 'pendente', 229.57, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ec2ccb3965');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5206', 'Ana Anexo', 'concluido', 342.06, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3154', 'Bruno Anexo', 'concluido', 191.54, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7302', 'Carla Anexo', 'concluido', 113.02, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1896', 'Diego Anexo', 'ativo', 138.96, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2109', 'Elena Anexo', 'pendente', 171.09, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9762', 'Fábio Anexo', 'concluido', 157.62, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8087', 'Gisele Anexo', 'cancelado', 280.87, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1008', 'Hugo Anexo', 'ativo', 150.08, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ec2ccb3965');
