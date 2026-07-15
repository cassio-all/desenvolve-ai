-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-af870033c3
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9264', 'Ana Reembolso', 'ativo', 232.64, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6053', 'Bruno Reembolso', 'pendente', 190.53, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7536', 'Carla Reembolso', 'ativo', 215.36, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6195', 'Diego Reembolso', 'cancelado', 341.95, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4815', 'Elena Reembolso', 'cancelado', 178.15, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4426', 'Fábio Reembolso', 'concluido', 354.26, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8124', 'Gisele Reembolso', 'ativo', 261.24, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7844', 'Hugo Reembolso', 'ativo', 318.44, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-af870033c3');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6856', 'Ana Despesa', 'ativo', 298.56, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4697', 'Bruno Despesa', 'pendente', 486.97, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2391', 'Carla Despesa', 'cancelado', 283.91, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3077', 'Diego Despesa', 'pendente', 200.77, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9619', 'Elena Despesa', 'cancelado', 386.19, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1611', 'Fábio Despesa', 'cancelado', 76.11, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1361', 'Gisele Despesa', 'pendente', 123.61, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6785', 'Hugo Despesa', 'pendente', 397.85, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-af870033c3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4599', 'Ana Colaborador', 'cancelado', 245.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-af870033c3', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8255', 'Bruno Colaborador', 'cancelado', 282.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-af870033c3', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5573', 'Carla Colaborador', 'pendente', 395.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-af870033c3', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1301', 'Diego Colaborador', 'pendente', 113.01, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-af870033c3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9293', 'Elena Colaborador', 'pendente', 12.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-af870033c3', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4765', 'Fábio Colaborador', 'pendente', 277.65, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-af870033c3', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4270', 'Gisele Colaborador', 'concluido', 282.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-af870033c3', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2028', 'Hugo Colaborador', 'ativo', 390.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-af870033c3', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7001', 'Ana Centro', 'pendente', 380.01, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3706', 'Bruno Centro', 'concluido', 57.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2724', 'Carla Centro', 'ativo', 467.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6366', 'Diego Centro', 'concluido', 213.66, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8363', 'Elena Centro', 'cancelado', 233.63, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6532', 'Fábio Centro', 'ativo', 65.32, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5408', 'Gisele Centro', 'ativo', 214.08, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-af870033c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9443', 'Hugo Centro', 'cancelado', 364.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-af870033c3');
