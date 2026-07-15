-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e5e74e9fd7
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6815', 'Ana Colaborador', 'cancelado', 248.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2022', 'Bruno Colaborador', 'concluido', 40.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4374', 'Carla Colaborador', 'concluido', 13.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2957', 'Diego Colaborador', 'pendente', 19.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9894', 'Elena Colaborador', 'concluido', 78.94, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5458', 'Fábio Colaborador', 'concluido', 274.58, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4273', 'Gisele Colaborador', 'pendente', 122.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2152', 'Hugo Colaborador', 'ativo', 361.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3785', 'Ana Solicitacao', 'pendente', 267.85, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-25785', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1840', 'Bruno Solicitacao', 'ativo', 348.4, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-83840', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4501', 'Carla Solicitacao', 'pendente', 105.01, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-59501', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5230', 'Diego Solicitacao', 'concluido', 442.3, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-43230', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9097', 'Elena Solicitacao', 'pendente', 270.97, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-26097', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1763', 'Fábio Solicitacao', 'cancelado', 217.63, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-20763', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2898', 'Gisele Solicitacao', 'concluido', 78.98, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-06898', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8967', 'Hugo Solicitacao', 'cancelado', 439.67, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e5e74e9fd7', 'REF-42967', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6912', 'Ana Aprovacao', 'ativo', 439.12, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2524', 'Bruno Aprovacao', 'ativo', 375.24, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2857', 'Carla Aprovacao', 'pendente', 468.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5068', 'Diego Aprovacao', 'ativo', 10.68, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3972', 'Elena Aprovacao', 'ativo', 19.72, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1383', 'Fábio Aprovacao', 'cancelado', 183.83, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9062', 'Gisele Aprovacao', 'concluido', 20.62, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3170', 'Hugo Aprovacao', 'concluido', 191.7, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1673', 'Ana Anexo', 'pendente', 96.73, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4440', 'Bruno Anexo', 'ativo', 24.4, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4822', 'Carla Anexo', 'concluido', 408.22, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2408', 'Diego Anexo', 'ativo', 284.08, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3720', 'Elena Anexo', 'ativo', 107.2, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5368', 'Fábio Anexo', 'ativo', 303.68, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1687', 'Gisele Anexo', 'cancelado', 76.87, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8572', 'Hugo Anexo', 'ativo', 455.72, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e5e74e9fd7');
