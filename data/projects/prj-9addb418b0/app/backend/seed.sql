-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9addb418b0
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2516', 'Ana Reembolso', 'ativo', 295.16, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6590', 'Bruno Reembolso', 'concluido', 45.9, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4699', 'Carla Reembolso', 'cancelado', 226.99, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6721', 'Diego Reembolso', 'pendente', 427.21, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4376', 'Elena Reembolso', 'ativo', 233.76, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8529', 'Fábio Reembolso', 'pendente', 145.29, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6961', 'Gisele Reembolso', 'pendente', 279.61, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4770', 'Hugo Reembolso', 'concluido', 367.7, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-9addb418b0');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4366', 'Ana Despesa', 'concluido', 203.66, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1712', 'Bruno Despesa', 'ativo', 407.12, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1513', 'Carla Despesa', 'pendente', 285.13, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5008', 'Diego Despesa', 'ativo', 60.08, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8885', 'Elena Despesa', 'pendente', 508.85, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9720', 'Fábio Despesa', 'ativo', 67.2, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2762', 'Gisele Despesa', 'concluido', 77.62, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6806', 'Hugo Despesa', 'concluido', 358.06, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-9addb418b0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7634', 'Ana Colaborador', 'concluido', 226.34, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9addb418b0', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3447', 'Bruno Colaborador', 'cancelado', 214.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9addb418b0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9076', 'Carla Colaborador', 'ativo', 190.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9addb418b0', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3745', 'Diego Colaborador', 'pendente', 487.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9addb418b0', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2922', 'Elena Colaborador', 'concluido', 509.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9addb418b0', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3330', 'Fábio Colaborador', 'concluido', 423.3, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9addb418b0', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7112', 'Gisele Colaborador', 'ativo', 151.12, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9addb418b0', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1482', 'Hugo Colaborador', 'concluido', 44.82, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9addb418b0', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5995', 'Ana Centro', 'cancelado', 439.95, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6783', 'Bruno Centro', 'cancelado', 227.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3372', 'Carla Centro', 'ativo', 203.72, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6953', 'Diego Centro', 'pendente', 19.53, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3969', 'Elena Centro', 'pendente', 199.69, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1794', 'Fábio Centro', 'concluido', 417.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9244', 'Gisele Centro', 'ativo', 482.44, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9addb418b0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5497', 'Hugo Centro', 'pendente', 444.97, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9addb418b0');
