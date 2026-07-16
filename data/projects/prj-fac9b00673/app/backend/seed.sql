-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fac9b00673
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6446', 'Ana Reembolso', 'concluido', 354.46, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5500', 'Bruno Reembolso', 'ativo', 65.0, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1025', 'Carla Reembolso', 'pendente', 140.25, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5433', 'Diego Reembolso', 'pendente', 484.33, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3036', 'Elena Reembolso', 'ativo', 60.36, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7346', 'Fábio Reembolso', 'concluido', 213.46, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4679', 'Gisele Reembolso', 'cancelado', 446.79, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3503', 'Hugo Reembolso', 'cancelado', 235.03, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-fac9b00673');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8319', 'Ana Despesa', 'cancelado', 43.19, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8685', 'Bruno Despesa', 'pendente', 16.85, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2495', 'Carla Despesa', 'cancelado', 94.95, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5038', 'Diego Despesa', 'concluido', 250.38, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6526', 'Elena Despesa', 'concluido', 325.26, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7224', 'Fábio Despesa', 'ativo', 382.24, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2449', 'Gisele Despesa', 'pendente', 144.49, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-fac9b00673');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8789', 'Hugo Despesa', 'pendente', 27.89, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-fac9b00673');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4393', 'Ana Colaborador', 'pendente', 373.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fac9b00673', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7906', 'Bruno Colaborador', 'concluido', 419.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fac9b00673', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1990', 'Carla Colaborador', 'concluido', 239.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fac9b00673', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1084', 'Diego Colaborador', 'ativo', 360.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fac9b00673', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5983', 'Elena Colaborador', 'cancelado', 419.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fac9b00673', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3459', 'Fábio Colaborador', 'cancelado', 54.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fac9b00673', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8512', 'Gisele Colaborador', 'ativo', 195.12, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fac9b00673', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1844', 'Hugo Colaborador', 'ativo', 178.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fac9b00673', 'hugo.colaborador8@exemplo.local', 'admin');
