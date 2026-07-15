-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-795bc8e359
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2927', 'Ana Colaborador', 'cancelado', 219.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-795bc8e359', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8212', 'Bruno Colaborador', 'ativo', 482.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-795bc8e359', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1010', 'Carla Colaborador', 'concluido', 500.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-795bc8e359', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6147', 'Diego Colaborador', 'cancelado', 241.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-795bc8e359', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9577', 'Elena Colaborador', 'pendente', 55.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-795bc8e359', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3509', 'Fábio Colaborador', 'pendente', 305.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-795bc8e359', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1459', 'Gisele Colaborador', 'cancelado', 434.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-795bc8e359', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9891', 'Hugo Colaborador', 'cancelado', 78.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-795bc8e359', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8183', 'Ana Solicitacao', 'cancelado', 181.83, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-67183', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8951', 'Bruno Solicitacao', 'cancelado', 179.51, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-66951', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5909', 'Carla Solicitacao', 'pendente', 119.09, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-10909', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7002', 'Diego Solicitacao', 'concluido', 330.02, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-82002', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8001', 'Elena Solicitacao', 'pendente', 280.01, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-77001', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5864', 'Fábio Solicitacao', 'ativo', 138.64, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-62864', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5639', 'Gisele Solicitacao', 'cancelado', 226.39, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-71639', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7242', 'Hugo Solicitacao', 'concluido', 292.42, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-795bc8e359', 'REF-28242', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6965', 'Ana Aprovacao', 'pendente', 429.65, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7412', 'Bruno Aprovacao', 'ativo', 214.12, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2075', 'Carla Aprovacao', 'cancelado', 370.75, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9785', 'Diego Aprovacao', 'pendente', 247.85, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7550', 'Elena Aprovacao', 'concluido', 445.5, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7665', 'Fábio Aprovacao', 'pendente', 306.65, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3032', 'Gisele Aprovacao', 'ativo', 210.32, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1798', 'Hugo Aprovacao', 'concluido', 377.98, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-795bc8e359');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9005', 'Ana Anexo', 'pendente', 420.05, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7106', 'Bruno Anexo', 'concluido', 421.06, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1363', 'Carla Anexo', 'cancelado', 293.63, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4025', 'Diego Anexo', 'pendente', 190.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8058', 'Elena Anexo', 'concluido', 50.58, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5221', 'Fábio Anexo', 'pendente', 202.21, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1162', 'Gisele Anexo', 'concluido', 401.62, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-795bc8e359');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8821', 'Hugo Anexo', 'pendente', 78.21, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-795bc8e359');
