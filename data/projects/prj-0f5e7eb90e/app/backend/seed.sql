-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0f5e7eb90e
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8993', 'Ana Reembolso', 'pendente', 239.93, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1331', 'Bruno Reembolso', 'cancelado', 213.31, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8842', 'Carla Reembolso', 'concluido', 228.42, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7268', 'Diego Reembolso', 'ativo', 332.68, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9298', 'Elena Reembolso', 'concluido', 382.98, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6530', 'Fábio Reembolso', 'concluido', 75.3, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7689', 'Gisele Reembolso', 'pendente', 396.89, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5096', 'Hugo Reembolso', 'ativo', 300.96, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4030', 'Ana Despesa', 'concluido', 80.3, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7492', 'Bruno Despesa', 'ativo', 204.92, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1981', 'Carla Despesa', 'pendente', 509.81, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3320', 'Diego Despesa', 'ativo', 243.2, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5567', 'Elena Despesa', 'cancelado', 235.67, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8563', 'Fábio Despesa', 'cancelado', 45.63, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2748', 'Gisele Despesa', 'ativo', 447.48, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8648', 'Hugo Despesa', 'ativo', 396.48, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-0f5e7eb90e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9582', 'Ana Colaborador', 'concluido', 85.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4806', 'Bruno Colaborador', 'concluido', 468.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2508', 'Carla Colaborador', 'ativo', 385.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1625', 'Diego Colaborador', 'pendente', 86.25, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5822', 'Elena Colaborador', 'concluido', 318.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8359', 'Fábio Colaborador', 'cancelado', 93.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3046', 'Gisele Colaborador', 'concluido', 100.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5025', 'Hugo Colaborador', 'pendente', 290.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0f5e7eb90e', 'hugo.colaborador8@exemplo.local', 'operador');
