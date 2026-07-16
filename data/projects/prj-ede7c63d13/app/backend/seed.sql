-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ede7c63d13
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9131', 'Ana Reembolso', 'cancelado', 71.31, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2661', 'Bruno Reembolso', 'pendente', 316.61, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1631', 'Carla Reembolso', 'cancelado', 396.31, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6045', 'Diego Reembolso', 'pendente', 470.45, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6449', 'Elena Reembolso', 'pendente', 14.49, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8879', 'Fábio Reembolso', 'cancelado', 148.79, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8073', 'Gisele Reembolso', 'pendente', 390.73, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6281', 'Hugo Reembolso', 'pendente', 152.81, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-ede7c63d13');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9808', 'Ana Despesa', 'ativo', 58.08, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9135', 'Bruno Despesa', 'cancelado', 401.35, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1806', 'Carla Despesa', 'concluido', 378.06, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1770', 'Diego Despesa', 'concluido', 487.7, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1386', 'Elena Despesa', 'concluido', 263.86, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5556', 'Fábio Despesa', 'ativo', 155.56, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3697', 'Gisele Despesa', 'pendente', 216.97, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-ede7c63d13');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4240', 'Hugo Despesa', 'ativo', 242.4, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-ede7c63d13');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2146', 'Ana Colaborador', 'concluido', 251.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9375', 'Bruno Colaborador', 'cancelado', 503.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8310', 'Carla Colaborador', 'concluido', 53.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9563', 'Diego Colaborador', 'cancelado', 405.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1645', 'Elena Colaborador', 'pendente', 76.45, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9794', 'Fábio Colaborador', 'concluido', 337.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7328', 'Gisele Colaborador', 'ativo', 413.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8279', 'Hugo Colaborador', 'cancelado', 302.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ede7c63d13', 'hugo.colaborador8@exemplo.local', 'usuario');
