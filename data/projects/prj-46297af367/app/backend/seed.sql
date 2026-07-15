-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-46297af367
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7306', 'Ana Colaborador', 'concluido', 483.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-46297af367', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5760', 'Bruno Colaborador', 'ativo', 427.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-46297af367', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3489', 'Carla Colaborador', 'pendente', 234.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-46297af367', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2395', 'Diego Colaborador', 'cancelado', 63.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-46297af367', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1751', 'Elena Colaborador', 'cancelado', 357.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-46297af367', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5540', 'Fábio Colaborador', 'ativo', 55.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-46297af367', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1051', 'Gisele Colaborador', 'cancelado', 330.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-46297af367', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7264', 'Hugo Colaborador', 'ativo', 462.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-46297af367', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6298', 'Ana Solicitacao', 'concluido', 332.98, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-82298', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9350', 'Bruno Solicitacao', 'concluido', 113.5, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-60350', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1698', 'Carla Solicitacao', 'concluido', 86.98, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-07698', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4360', 'Diego Solicitacao', 'ativo', 493.6, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-48360', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5245', 'Elena Solicitacao', 'pendente', 382.45, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-37245', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4570', 'Fábio Solicitacao', 'concluido', 65.7, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-55570', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4763', 'Gisele Solicitacao', 'cancelado', 327.63, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-31763', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9416', 'Hugo Solicitacao', 'ativo', 64.16, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-46297af367', 'REF-05416', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3023', 'Ana Aprovacao', 'cancelado', 390.23, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7669', 'Bruno Aprovacao', 'pendente', 486.69, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9598', 'Carla Aprovacao', 'concluido', 95.98, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2529', 'Diego Aprovacao', 'pendente', 35.29, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6051', 'Elena Aprovacao', 'cancelado', 490.51, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3995', 'Fábio Aprovacao', 'cancelado', 199.95, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3307', 'Gisele Aprovacao', 'cancelado', 83.07, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7092', 'Hugo Aprovacao', 'ativo', 50.92, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-46297af367');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6561', 'Ana Anexo', 'pendente', 245.61, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1368', 'Bruno Anexo', 'ativo', 203.68, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2813', 'Carla Anexo', 'pendente', 458.13, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6549', 'Diego Anexo', 'pendente', 185.49, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7613', 'Elena Anexo', 'pendente', 86.13, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5219', 'Fábio Anexo', 'cancelado', 212.19, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1835', 'Gisele Anexo', 'cancelado', 448.35, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-46297af367');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4393', 'Hugo Anexo', 'pendente', 23.93, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-46297af367');
