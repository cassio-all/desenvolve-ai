-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a703553886
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5866', 'Ana Colaborador', 'concluido', 488.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a703553886', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4569', 'Bruno Colaborador', 'pendente', 125.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a703553886', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1879', 'Carla Colaborador', 'cancelado', 78.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a703553886', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8472', 'Diego Colaborador', 'ativo', 94.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a703553886', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8426', 'Elena Colaborador', 'concluido', 344.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a703553886', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2607', 'Fábio Colaborador', 'cancelado', 316.07, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a703553886', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6285', 'Gisele Colaborador', 'pendente', 102.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a703553886', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5655', 'Hugo Colaborador', 'cancelado', 456.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a703553886', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9321', 'Ana Solicitacao', 'pendente', 163.21, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-65321', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6694', 'Bruno Solicitacao', 'concluido', 66.94, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-05694', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3958', 'Carla Solicitacao', 'concluido', 19.58, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-00958', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1666', 'Diego Solicitacao', 'concluido', 456.66, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-94666', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4558', 'Elena Solicitacao', 'concluido', 305.58, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-79558', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5490', 'Fábio Solicitacao', 'concluido', 14.9, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-00490', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7781', 'Gisele Solicitacao', 'pendente', 297.81, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-28781', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4190', 'Hugo Solicitacao', 'concluido', 281.9, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a703553886', 'REF-77190', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1554', 'Ana Aprovacao', 'concluido', 265.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5831', 'Bruno Aprovacao', 'cancelado', 478.31, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5247', 'Carla Aprovacao', 'cancelado', 472.47, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6793', 'Diego Aprovacao', 'pendente', 507.93, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5760', 'Elena Aprovacao', 'ativo', 267.6, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4522', 'Fábio Aprovacao', 'concluido', 85.22, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8051', 'Gisele Aprovacao', 'cancelado', 110.51, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8202', 'Hugo Aprovacao', 'concluido', 182.02, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a703553886');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6423', 'Ana Anexo', 'cancelado', 224.23, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6935', 'Bruno Anexo', 'cancelado', 479.35, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4732', 'Carla Anexo', 'ativo', 137.32, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4120', 'Diego Anexo', 'ativo', 251.2, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9080', 'Elena Anexo', 'ativo', 490.8, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9010', 'Fábio Anexo', 'concluido', 210.1, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4340', 'Gisele Anexo', 'ativo', 253.4, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a703553886');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8150', 'Hugo Anexo', 'concluido', 381.5, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a703553886');
