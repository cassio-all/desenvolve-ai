-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b25ae5e50b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2085', 'Ana Colaborador', 'pendente', 390.85, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5029', 'Bruno Colaborador', 'pendente', 300.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1121', 'Carla Colaborador', 'pendente', 151.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3238', 'Diego Colaborador', 'concluido', 352.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1690', 'Elena Colaborador', 'concluido', 476.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3853', 'Fábio Colaborador', 'pendente', 208.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5659', 'Gisele Colaborador', 'cancelado', 446.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9308', 'Hugo Colaborador', 'ativo', 373.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1719', 'Ana Solicitacao', 'cancelado', 447.19, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-43719', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1850', 'Bruno Solicitacao', 'concluido', 338.5, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-32850', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1256', 'Carla Solicitacao', 'ativo', 502.56, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-49256', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1317', 'Diego Solicitacao', 'pendente', 253.17, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-24317', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4189', 'Elena Solicitacao', 'pendente', 441.89, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-93189', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3519', 'Fábio Solicitacao', 'cancelado', 125.19, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-11519', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4181', 'Gisele Solicitacao', 'pendente', 131.81, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-12181', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4051', 'Hugo Solicitacao', 'cancelado', 140.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b25ae5e50b', 'REF-13051', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1038', 'Ana Aprovacao', 'concluido', 400.38, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9744', 'Bruno Aprovacao', 'ativo', 457.44, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3832', 'Carla Aprovacao', 'ativo', 338.32, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7969', 'Diego Aprovacao', 'pendente', 439.69, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9557', 'Elena Aprovacao', 'pendente', 435.57, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9123', 'Fábio Aprovacao', 'cancelado', 71.23, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9800', 'Gisele Aprovacao', 'ativo', 458.0, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5419', 'Hugo Aprovacao', 'cancelado', 494.19, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b25ae5e50b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9201', 'Ana Anexo', 'pendente', 392.01, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3011', 'Bruno Anexo', 'cancelado', 440.11, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2592', 'Carla Anexo', 'ativo', 455.92, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8347', 'Diego Anexo', 'cancelado', 163.47, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6429', 'Elena Anexo', 'pendente', 324.29, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1077', 'Fábio Anexo', 'pendente', 370.77, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6510', 'Gisele Anexo', 'concluido', 95.1, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3661', 'Hugo Anexo', 'pendente', 296.61, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b25ae5e50b');
