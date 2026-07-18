-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b18730c269
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2243', 'Ana Reembolso', 'cancelado', 122.43, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3761', 'Bruno Reembolso', 'pendente', 197.61, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8602', 'Carla Reembolso', 'concluido', 316.02, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3156', 'Diego Reembolso', 'ativo', 201.56, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7000', 'Elena Reembolso', 'ativo', 490.0, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8144', 'Fábio Reembolso', 'ativo', 231.44, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4173', 'Gisele Reembolso', 'pendente', 221.73, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8420', 'Hugo Reembolso', 'ativo', 114.2, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-b18730c269');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7692', 'Ana Despesa', 'ativo', 246.92, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5343', 'Bruno Despesa', 'cancelado', 63.43, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6867', 'Carla Despesa', 'cancelado', 178.67, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6789', 'Diego Despesa', 'pendente', 277.89, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6814', 'Elena Despesa', 'concluido', 208.14, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3641', 'Fábio Despesa', 'pendente', 316.41, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5171', 'Gisele Despesa', 'cancelado', 51.71, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-b18730c269');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4986', 'Hugo Despesa', 'concluido', 139.86, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-b18730c269');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4774', 'Ana Colaborador', 'concluido', 247.74, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b18730c269', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1804', 'Bruno Colaborador', 'ativo', 68.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b18730c269', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6252', 'Carla Colaborador', 'ativo', 212.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b18730c269', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1118', 'Diego Colaborador', 'concluido', 261.18, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b18730c269', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4947', 'Elena Colaborador', 'cancelado', 429.47, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b18730c269', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5773', 'Fábio Colaborador', 'pendente', 267.73, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b18730c269', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5866', 'Gisele Colaborador', 'concluido', 388.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b18730c269', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2170', 'Hugo Colaborador', 'concluido', 41.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b18730c269', 'hugo.colaborador8@exemplo.local', 'gestor');
