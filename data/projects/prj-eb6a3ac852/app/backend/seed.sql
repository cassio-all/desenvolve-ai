-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-eb6a3ac852
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3362', 'Ana Colaborador', 'concluido', 73.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1444', 'Bruno Colaborador', 'ativo', 354.44, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3217', 'Carla Colaborador', 'pendente', 362.17, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1290', 'Diego Colaborador', 'concluido', 352.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1003', 'Elena Colaborador', 'cancelado', 360.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3228', 'Fábio Colaborador', 'ativo', 222.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3585', 'Gisele Colaborador', 'pendente', 405.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2053', 'Hugo Colaborador', 'pendente', 80.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4766', 'Ana Solicitacao', 'concluido', 377.66, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-36766', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3896', 'Bruno Solicitacao', 'ativo', 448.96, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-43896', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7750', 'Carla Solicitacao', 'concluido', 497.5, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-48750', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7229', 'Diego Solicitacao', 'pendente', 272.29, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-76229', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7323', 'Elena Solicitacao', 'cancelado', 173.23, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-16323', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6510', 'Fábio Solicitacao', 'concluido', 165.1, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-65510', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6927', 'Gisele Solicitacao', 'cancelado', 39.27, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-52927', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4759', 'Hugo Solicitacao', 'cancelado', 157.59, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-eb6a3ac852', 'REF-64759', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8891', 'Ana Aprovacao', 'cancelado', 148.91, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9279', 'Bruno Aprovacao', 'cancelado', 362.79, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9753', 'Carla Aprovacao', 'pendente', 287.53, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6193', 'Diego Aprovacao', 'pendente', 21.93, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6864', 'Elena Aprovacao', 'ativo', 338.64, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9630', 'Fábio Aprovacao', 'concluido', 166.3, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5234', 'Gisele Aprovacao', 'concluido', 482.34, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1776', 'Hugo Aprovacao', 'ativo', 467.76, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-eb6a3ac852');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3317', 'Ana Anexo', 'pendente', 153.17, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7499', 'Bruno Anexo', 'cancelado', 454.99, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1155', 'Carla Anexo', 'cancelado', 171.55, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7885', 'Diego Anexo', 'pendente', 88.85, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4037', 'Elena Anexo', 'pendente', 480.37, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7962', 'Fábio Anexo', 'concluido', 409.62, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4518', 'Gisele Anexo', 'concluido', 75.18, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4892', 'Hugo Anexo', 'ativo', 398.92, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-eb6a3ac852');
