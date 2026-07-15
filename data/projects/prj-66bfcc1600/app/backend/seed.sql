-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-66bfcc1600
-- synthetic=false

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8668', 'Ana Colaborador', 'ativo', 416.68, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1213', 'Bruno Colaborador', 'pendente', 262.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7541', 'Carla Colaborador', 'pendente', 205.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9964', 'Diego Colaborador', 'ativo', 399.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5241', 'Elena Colaborador', 'pendente', 102.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4107', 'Fábio Colaborador', 'cancelado', 431.07, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7141', 'Gisele Colaborador', 'pendente', 121.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7875', 'Hugo Colaborador', 'cancelado', 108.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4443', 'Ana Solicitacao', 'cancelado', 354.43, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-34443', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3985', 'Bruno Solicitacao', 'pendente', 319.85, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-30985', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8905', 'Carla Solicitacao', 'pendente', 359.05, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-84905', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5876', 'Diego Solicitacao', 'ativo', 28.76, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-01876', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9732', 'Elena Solicitacao', 'ativo', 507.32, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-49732', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9596', 'Fábio Solicitacao', 'ativo', 245.96, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-23596', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8559', 'Gisele Solicitacao', 'cancelado', 155.59, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-64559', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5301', 'Hugo Solicitacao', 'pendente', 313.01, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-66bfcc1600', 'REF-80301', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7160', 'Ana Aprovacao', 'ativo', 101.6, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9978', 'Bruno Aprovacao', 'concluido', 49.78, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2213', 'Carla Aprovacao', 'pendente', 32.13, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8345', 'Diego Aprovacao', 'pendente', 473.45, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9926', 'Elena Aprovacao', 'concluido', 459.26, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9090', 'Fábio Aprovacao', 'concluido', 230.9, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7895', 'Gisele Aprovacao', 'cancelado', 38.95, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4926', 'Hugo Aprovacao', 'concluido', 259.26, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-66bfcc1600');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2347', 'Ana Anexo', 'cancelado', 193.47, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2407', 'Bruno Anexo', 'cancelado', 314.07, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2057', 'Carla Anexo', 'pendente', 120.57, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4852', 'Diego Anexo', 'ativo', 58.52, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2461', 'Elena Anexo', 'pendente', 274.61, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1317', 'Fábio Anexo', 'pendente', 63.17, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3424', 'Gisele Anexo', 'ativo', 124.24, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-66bfcc1600');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7980', 'Hugo Anexo', 'ativo', 449.8, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-66bfcc1600');
