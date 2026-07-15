-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6a6bb05779
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1166', 'Ana Reembolso', 'concluido', 191.66, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2929', 'Bruno Reembolso', 'pendente', 109.29, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1075', 'Carla Reembolso', 'cancelado', 300.75, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5220', 'Diego Reembolso', 'ativo', 352.2, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9311', 'Elena Reembolso', 'cancelado', 403.11, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9069', 'Fábio Reembolso', 'pendente', 170.69, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2474', 'Gisele Reembolso', 'concluido', 294.74, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4072', 'Hugo Reembolso', 'ativo', 470.72, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-6a6bb05779');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2840', 'Ana Despesa', 'ativo', 448.4, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2125', 'Bruno Despesa', 'pendente', 251.25, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8314', 'Carla Despesa', 'concluido', 23.14, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5474', 'Diego Despesa', 'concluido', 114.74, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7845', 'Elena Despesa', 'pendente', 18.45, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7467', 'Fábio Despesa', 'cancelado', 154.67, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1768', 'Gisele Despesa', 'ativo', 307.68, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-6a6bb05779');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2879', 'Hugo Despesa', 'cancelado', 78.79, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-6a6bb05779');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8086', 'Ana Colaborador', 'concluido', 490.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7419', 'Bruno Colaborador', 'cancelado', 154.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7400', 'Carla Colaborador', 'ativo', 414.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8134', 'Diego Colaborador', 'concluido', 11.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6778', 'Elena Colaborador', 'concluido', 297.78, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5620', 'Fábio Colaborador', 'ativo', 336.2, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5302', 'Gisele Colaborador', 'concluido', 493.02, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8681', 'Hugo Colaborador', 'pendente', 346.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6a6bb05779', 'hugo.colaborador8@exemplo.local', 'operador');
