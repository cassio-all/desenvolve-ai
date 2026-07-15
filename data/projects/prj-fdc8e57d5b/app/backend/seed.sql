-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fdc8e57d5b
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5843', 'Ana Reembolso', 'cancelado', 18.43, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5637', 'Bruno Reembolso', 'pendente', 56.37, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9684', 'Carla Reembolso', 'ativo', 186.84, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3435', 'Diego Reembolso', 'cancelado', 214.35, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7872', 'Elena Reembolso', 'ativo', 98.72, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8083', 'Fábio Reembolso', 'cancelado', 90.83, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7603', 'Gisele Reembolso', 'cancelado', 326.03, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7394', 'Hugo Reembolso', 'concluido', 233.94, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8366', 'Ana Despesa', 'concluido', 403.66, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8323', 'Bruno Despesa', 'cancelado', 483.23, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7931', 'Carla Despesa', 'cancelado', 369.31, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4914', 'Diego Despesa', 'concluido', 189.14, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5635', 'Elena Despesa', 'cancelado', 176.35, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9730', 'Fábio Despesa', 'concluido', 107.3, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5781', 'Gisele Despesa', 'pendente', 367.81, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5842', 'Hugo Despesa', 'concluido', 288.42, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-fdc8e57d5b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2580', 'Ana Colaborador', 'ativo', 485.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5865', 'Bruno Colaborador', 'pendente', 278.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6740', 'Carla Colaborador', 'ativo', 427.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3343', 'Diego Colaborador', 'cancelado', 353.43, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6144', 'Elena Colaborador', 'ativo', 191.44, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9958', 'Fábio Colaborador', 'concluido', 119.58, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9430', 'Gisele Colaborador', 'concluido', 234.3, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7460', 'Hugo Colaborador', 'ativo', 84.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fdc8e57d5b', 'hugo.colaborador8@exemplo.local', 'admin');
