-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6bbaecda59
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7671', 'Ana Colaborador', 'cancelado', 356.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4364', 'Bruno Colaborador', 'ativo', 433.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9138', 'Carla Colaborador', 'concluido', 71.38, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7698', 'Diego Colaborador', 'concluido', 186.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7263', 'Elena Colaborador', 'cancelado', 322.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3110', 'Fábio Colaborador', 'concluido', 431.1, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7009', 'Gisele Colaborador', 'pendente', 10.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7449', 'Hugo Colaborador', 'pendente', 354.49, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8236', 'Ana Solicitacao', 'ativo', 122.36, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-11236', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2706', 'Bruno Solicitacao', 'concluido', 127.06, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-11706', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5217', 'Carla Solicitacao', 'pendente', 12.17, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-50217', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1384', 'Diego Solicitacao', 'ativo', 163.84, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-65384', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7918', 'Elena Solicitacao', 'concluido', 309.18, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-79918', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3845', 'Fábio Solicitacao', 'pendente', 338.45, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-32845', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9977', 'Gisele Solicitacao', 'pendente', 389.77, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-87977', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1693', 'Hugo Solicitacao', 'pendente', 336.93, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6bbaecda59', 'REF-82693', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2610', 'Ana Aprovacao', 'concluido', 196.1, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9211', 'Bruno Aprovacao', 'cancelado', 52.11, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8421', 'Carla Aprovacao', 'pendente', 314.21, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8609', 'Diego Aprovacao', 'pendente', 456.09, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9234', 'Elena Aprovacao', 'concluido', 52.34, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2490', 'Fábio Aprovacao', 'concluido', 254.9, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9197', 'Gisele Aprovacao', 'pendente', 331.97, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1969', 'Hugo Aprovacao', 'pendente', 289.69, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6bbaecda59');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5355', 'Ana Anexo', 'cancelado', 83.55, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9129', 'Bruno Anexo', 'pendente', 51.29, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5972', 'Carla Anexo', 'ativo', 139.72, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3060', 'Diego Anexo', 'ativo', 80.6, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5651', 'Elena Anexo', 'cancelado', 86.51, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9042', 'Fábio Anexo', 'concluido', 130.42, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8214', 'Gisele Anexo', 'concluido', 472.14, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6bbaecda59');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8565', 'Hugo Anexo', 'pendente', 195.65, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6bbaecda59');
