-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5ba5f7be3c
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1788', 'Ana Reembolso', 'ativo', 247.88, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5939', 'Bruno Reembolso', 'cancelado', 499.39, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1441', 'Carla Reembolso', 'pendente', 64.41, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2611', 'Diego Reembolso', 'cancelado', 506.11, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8872', 'Elena Reembolso', 'ativo', 318.72, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8802', 'Fábio Reembolso', 'concluido', 118.02, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6065', 'Gisele Reembolso', 'pendente', 480.65, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6544', 'Hugo Reembolso', 'ativo', 365.44, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2130', 'Ana Despesa', 'concluido', 241.3, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4015', 'Bruno Despesa', 'cancelado', 200.15, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-5181', 'Carla Despesa', 'pendente', 431.81, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5856', 'Diego Despesa', 'ativo', 348.56, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7219', 'Elena Despesa', 'cancelado', 152.19, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6102', 'Fábio Despesa', 'concluido', 431.02, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1341', 'Gisele Despesa', 'pendente', 253.41, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8289', 'Hugo Despesa', 'pendente', 392.89, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-5ba5f7be3c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6620', 'Ana Colaborador', 'ativo', 156.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4348', 'Bruno Colaborador', 'ativo', 323.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3929', 'Carla Colaborador', 'pendente', 499.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3583', 'Diego Colaborador', 'cancelado', 355.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5027', 'Elena Colaborador', 'cancelado', 380.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2406', 'Fábio Colaborador', 'concluido', 194.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5899', 'Gisele Colaborador', 'cancelado', 268.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6794', 'Hugo Colaborador', 'concluido', 107.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5ba5f7be3c', 'hugo.colaborador8@exemplo.local', 'gestor');
