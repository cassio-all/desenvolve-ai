-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3f12920de6
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9918', 'Ana Reembolso', 'concluido', 459.18, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2216', 'Bruno Reembolso', 'ativo', 192.16, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6469', 'Carla Reembolso', 'pendente', 174.69, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1504', 'Diego Reembolso', 'ativo', 15.04, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7283', 'Elena Reembolso', 'cancelado', 92.83, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9222', 'Fábio Reembolso', 'concluido', 222.22, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4189', 'Gisele Reembolso', 'pendente', 271.89, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6784', 'Hugo Reembolso', 'ativo', 257.84, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-3f12920de6');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3607', 'Ana Despesa', 'cancelado', 176.07, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6225', 'Bruno Despesa', 'pendente', 252.25, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6268', 'Carla Despesa', 'ativo', 262.68, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2735', 'Diego Despesa', 'cancelado', 157.35, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6953', 'Elena Despesa', 'pendente', 509.53, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2713', 'Fábio Despesa', 'pendente', 97.13, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4602', 'Gisele Despesa', 'concluido', 36.02, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6061', 'Hugo Despesa', 'pendente', 200.61, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-3f12920de6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9526', 'Ana Colaborador', 'concluido', 285.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3f12920de6', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1291', 'Bruno Colaborador', 'cancelado', 392.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3f12920de6', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8175', 'Carla Colaborador', 'cancelado', 171.75, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3f12920de6', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3749', 'Diego Colaborador', 'pendente', 97.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3f12920de6', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1225', 'Elena Colaborador', 'pendente', 392.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3f12920de6', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5493', 'Fábio Colaborador', 'pendente', 44.93, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3f12920de6', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5958', 'Gisele Colaborador', 'concluido', 339.58, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3f12920de6', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5289', 'Hugo Colaborador', 'pendente', 132.89, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3f12920de6', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9036', 'Ana Centro', 'ativo', 310.36, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9521', 'Bruno Centro', 'pendente', 115.21, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8977', 'Carla Centro', 'pendente', 199.77, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6448', 'Diego Centro', 'ativo', 54.48, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4040', 'Elena Centro', 'ativo', 490.4, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6627', 'Fábio Centro', 'cancelado', 16.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8076', 'Gisele Centro', 'ativo', 210.76, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3f12920de6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3467', 'Hugo Centro', 'cancelado', 414.67, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3f12920de6');
