-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-861f99dc9f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8382', 'Ana Colaborador', 'concluido', 133.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3414', 'Bruno Colaborador', 'concluido', 394.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2500', 'Carla Colaborador', 'ativo', 105.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3739', 'Diego Colaborador', 'cancelado', 27.39, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7800', 'Elena Colaborador', 'ativo', 388.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5901', 'Fábio Colaborador', 'pendente', 269.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3032', 'Gisele Colaborador', 'ativo', 220.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9049', 'Hugo Colaborador', 'pendente', 10.49, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1599', 'Ana Solicitacao', 'cancelado', 125.99, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-11599', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7950', 'Bruno Solicitacao', 'concluido', 489.5, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-97950', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8255', 'Carla Solicitacao', 'cancelado', 412.55, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-40255', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6338', 'Diego Solicitacao', 'concluido', 233.38, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-22338', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6683', 'Elena Solicitacao', 'cancelado', 406.83, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-39683', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3906', 'Fábio Solicitacao', 'concluido', 459.06, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-44906', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9058', 'Gisele Solicitacao', 'concluido', 10.58, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-00058', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8665', 'Hugo Solicitacao', 'pendente', 246.65, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-861f99dc9f', 'REF-73665', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9116', 'Ana Aprovacao', 'ativo', 151.16, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3281', 'Bruno Aprovacao', 'pendente', 72.81, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4284', 'Carla Aprovacao', 'ativo', 192.84, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2965', 'Diego Aprovacao', 'pendente', 179.65, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4595', 'Elena Aprovacao', 'cancelado', 435.95, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2514', 'Fábio Aprovacao', 'concluido', 305.14, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5658', 'Gisele Aprovacao', 'concluido', 356.58, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1346', 'Hugo Aprovacao', 'concluido', 413.46, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-861f99dc9f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4030', 'Ana Anexo', 'concluido', 10.3, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2556', 'Bruno Anexo', 'ativo', 15.56, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7273', 'Carla Anexo', 'pendente', 432.73, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1205', 'Diego Anexo', 'pendente', 32.05, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5929', 'Elena Anexo', 'pendente', 439.29, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8699', 'Fábio Anexo', 'cancelado', 156.99, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1266', 'Gisele Anexo', 'concluido', 302.66, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-861f99dc9f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2280', 'Hugo Anexo', 'ativo', 52.8, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-861f99dc9f');
