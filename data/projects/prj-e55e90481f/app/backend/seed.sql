-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e55e90481f
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2501', 'Ana Reembolso', 'pendente', 455.01, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5078', 'Bruno Reembolso', 'concluido', 230.78, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8356', 'Carla Reembolso', 'ativo', 253.56, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6307', 'Diego Reembolso', 'cancelado', 123.07, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9751', 'Elena Reembolso', 'cancelado', 337.51, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7864', 'Fábio Reembolso', 'ativo', 178.64, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1730', 'Gisele Reembolso', 'concluido', 67.3, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1098', 'Hugo Reembolso', 'concluido', 230.98, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-e55e90481f');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9378', 'Ana Despesa', 'concluido', 453.78, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2200', 'Bruno Despesa', 'ativo', 42.0, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6412', 'Carla Despesa', 'ativo', 84.12, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1591', 'Diego Despesa', 'cancelado', 55.91, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5840', 'Elena Despesa', 'ativo', 278.4, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9244', 'Fábio Despesa', 'ativo', 432.44, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2942', 'Gisele Despesa', 'concluido', 509.42, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-e55e90481f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9737', 'Hugo Despesa', 'pendente', 447.37, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-e55e90481f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3689', 'Ana Colaborador', 'pendente', 226.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e55e90481f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5543', 'Bruno Colaborador', 'cancelado', 375.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e55e90481f', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8286', 'Carla Colaborador', 'concluido', 152.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e55e90481f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9579', 'Diego Colaborador', 'cancelado', 105.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e55e90481f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3723', 'Elena Colaborador', 'cancelado', 467.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e55e90481f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9009', 'Fábio Colaborador', 'pendente', 260.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e55e90481f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1055', 'Gisele Colaborador', 'cancelado', 350.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e55e90481f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9123', 'Hugo Colaborador', 'cancelado', 91.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e55e90481f', 'hugo.colaborador8@exemplo.local', 'usuario');
