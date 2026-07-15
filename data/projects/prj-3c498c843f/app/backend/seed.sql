-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3c498c843f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5781', 'Ana Colaborador', 'pendente', 57.81, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3c498c843f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9958', 'Bruno Colaborador', 'concluido', 39.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3c498c843f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5289', 'Carla Colaborador', 'pendente', 212.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3c498c843f', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7126', 'Diego Colaborador', 'concluido', 301.26, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3c498c843f', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5379', 'Elena Colaborador', 'cancelado', 293.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3c498c843f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8621', 'Fábio Colaborador', 'pendente', 36.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3c498c843f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5434', 'Gisele Colaborador', 'concluido', 264.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3c498c843f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2925', 'Hugo Colaborador', 'pendente', 229.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3c498c843f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7797', 'Ana Solicitacao', 'pendente', 57.97, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-04797', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6542', 'Bruno Solicitacao', 'concluido', 25.42, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-01542', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1264', 'Carla Solicitacao', 'ativo', 102.64, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-59264', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2368', 'Diego Solicitacao', 'ativo', 463.68, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-95368', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6543', 'Elena Solicitacao', 'cancelado', 175.43, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-16543', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9467', 'Fábio Solicitacao', 'cancelado', 34.67, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-52467', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3370', 'Gisele Solicitacao', 'concluido', 113.7, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-60370', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5364', 'Hugo Solicitacao', 'ativo', 273.64, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3c498c843f', 'REF-76364', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5755', 'Ana Aprovacao', 'cancelado', 287.55, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6165', 'Bruno Aprovacao', 'pendente', 481.65, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9357', 'Carla Aprovacao', 'pendente', 73.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8079', 'Diego Aprovacao', 'cancelado', 230.79, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9309', 'Elena Aprovacao', 'pendente', 373.09, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8729', 'Fábio Aprovacao', 'pendente', 267.29, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6698', 'Gisele Aprovacao', 'concluido', 26.98, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8115', 'Hugo Aprovacao', 'cancelado', 61.15, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3c498c843f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1946', 'Ana Anexo', 'concluido', 229.46, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8815', 'Bruno Anexo', 'cancelado', 88.15, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9013', 'Carla Anexo', 'pendente', 10.13, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5585', 'Diego Anexo', 'pendente', 475.85, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1919', 'Elena Anexo', 'cancelado', 379.19, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2405', 'Fábio Anexo', 'pendente', 234.05, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4381', 'Gisele Anexo', 'pendente', 113.81, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3c498c843f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4984', 'Hugo Anexo', 'ativo', 229.84, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3c498c843f');
