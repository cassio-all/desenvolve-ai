-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2934336a6e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4841', 'Ana Colaborador', 'pendente', 288.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2934336a6e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2085', 'Bruno Colaborador', 'pendente', 450.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2934336a6e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6294', 'Carla Colaborador', 'concluido', 222.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2934336a6e', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4905', 'Diego Colaborador', 'pendente', 199.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2934336a6e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4566', 'Elena Colaborador', 'concluido', 245.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2934336a6e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6076', 'Fábio Colaborador', 'ativo', 320.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2934336a6e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2861', 'Gisele Colaborador', 'pendente', 88.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2934336a6e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9169', 'Hugo Colaborador', 'pendente', 281.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2934336a6e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3242', 'Ana Solicitacao', 'concluido', 82.42, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-07242', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6987', 'Bruno Solicitacao', 'cancelado', 399.87, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-88987', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3375', 'Carla Solicitacao', 'cancelado', 53.75, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-04375', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9860', 'Diego Solicitacao', 'ativo', 468.6, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-45860', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9326', 'Elena Solicitacao', 'concluido', 353.26, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-34326', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5775', 'Fábio Solicitacao', 'cancelado', 407.75, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-89775', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7870', 'Gisele Solicitacao', 'concluido', 408.7, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-89870', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9676', 'Hugo Solicitacao', 'ativo', 96.76, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-2934336a6e', 'REF-08676', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1691', 'Ana Aprovacao', 'cancelado', 196.91, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6246', 'Bruno Aprovacao', 'concluido', 312.46, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1204', 'Carla Aprovacao', 'ativo', 332.04, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1792', 'Diego Aprovacao', 'ativo', 377.92, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9701', 'Elena Aprovacao', 'pendente', 317.01, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3474', 'Fábio Aprovacao', 'concluido', 154.74, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6261', 'Gisele Aprovacao', 'pendente', 492.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7019', 'Hugo Aprovacao', 'cancelado', 400.19, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-2934336a6e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4474', 'Ana Anexo', 'concluido', 244.74, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6746', 'Bruno Anexo', 'concluido', 97.46, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6685', 'Carla Anexo', 'pendente', 356.85, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7260', 'Diego Anexo', 'ativo', 52.6, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1592', 'Elena Anexo', 'ativo', 205.92, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8941', 'Fábio Anexo', 'pendente', 479.41, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2677', 'Gisele Anexo', 'pendente', 456.77, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-2934336a6e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7610', 'Hugo Anexo', 'concluido', 416.1, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-2934336a6e');
