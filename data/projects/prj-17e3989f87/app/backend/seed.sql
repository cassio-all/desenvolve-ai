-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-17e3989f87
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2300', 'Ana Colaborador', 'ativo', 33.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-17e3989f87', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8316', 'Bruno Colaborador', 'ativo', 313.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-17e3989f87', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6652', 'Carla Colaborador', 'ativo', 76.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-17e3989f87', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5824', 'Diego Colaborador', 'ativo', 168.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-17e3989f87', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1293', 'Elena Colaborador', 'pendente', 202.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-17e3989f87', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9272', 'Fábio Colaborador', 'ativo', 312.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-17e3989f87', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1617', 'Gisele Colaborador', 'pendente', 406.17, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-17e3989f87', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5266', 'Hugo Colaborador', 'concluido', 102.66, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-17e3989f87', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2880', 'Ana Solicitacao', 'ativo', 118.8, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-10880', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5569', 'Bruno Solicitacao', 'pendente', 45.69, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-03569', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3334', 'Carla Solicitacao', 'concluido', 143.34, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-63334', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1843', 'Diego Solicitacao', 'cancelado', 198.43, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-68843', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4016', 'Elena Solicitacao', 'ativo', 420.16, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-91016', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2698', 'Fábio Solicitacao', 'concluido', 236.98, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-22698', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3594', 'Gisele Solicitacao', 'concluido', 145.94, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-13594', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2795', 'Hugo Solicitacao', 'cancelado', 197.95, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-17e3989f87', 'REF-68795', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1699', 'Ana Aprovacao', 'cancelado', 186.99, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4921', 'Bruno Aprovacao', 'pendente', 159.21, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8111', 'Carla Aprovacao', 'cancelado', 11.11, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9006', 'Diego Aprovacao', 'concluido', 30.06, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2437', 'Elena Aprovacao', 'pendente', 184.37, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5325', 'Fábio Aprovacao', 'pendente', 263.25, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9341', 'Gisele Aprovacao', 'pendente', 233.41, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8104', 'Hugo Aprovacao', 'ativo', 51.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-17e3989f87');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5950', 'Ana Anexo', 'concluido', 399.5, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6164', 'Bruno Anexo', 'ativo', 71.64, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1724', 'Carla Anexo', 'ativo', 47.24, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2341', 'Diego Anexo', 'pendente', 263.41, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8945', 'Elena Anexo', 'pendente', 499.45, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3899', 'Fábio Anexo', 'cancelado', 78.99, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7334', 'Gisele Anexo', 'concluido', 303.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-17e3989f87');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9821', 'Hugo Anexo', 'pendente', 38.21, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-17e3989f87');
