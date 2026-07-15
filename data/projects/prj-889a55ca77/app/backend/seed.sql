-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-889a55ca77
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6801', 'Ana Reembolso', 'pendente', 168.01, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1669', 'Bruno Reembolso', 'pendente', 246.69, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5884', 'Carla Reembolso', 'ativo', 238.84, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4660', 'Diego Reembolso', 'ativo', 86.6, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3303', 'Elena Reembolso', 'cancelado', 13.03, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7540', 'Fábio Reembolso', 'ativo', 335.4, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2106', 'Gisele Reembolso', 'concluido', 261.06, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7604', 'Hugo Reembolso', 'ativo', 126.04, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-889a55ca77');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9901', 'Ana Despesa', 'pendente', 399.01, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8350', 'Bruno Despesa', 'concluido', 463.5, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1987', 'Carla Despesa', 'cancelado', 349.87, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8955', 'Diego Despesa', 'cancelado', 239.55, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2368', 'Elena Despesa', 'ativo', 343.68, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1603', 'Fábio Despesa', 'cancelado', 226.03, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3183', 'Gisele Despesa', 'cancelado', 491.83, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7364', 'Hugo Despesa', 'ativo', 93.64, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-889a55ca77');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6436', 'Ana Colaborador', 'ativo', 504.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-889a55ca77', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2104', 'Bruno Colaborador', 'ativo', 491.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-889a55ca77', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8329', 'Carla Colaborador', 'pendente', 263.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-889a55ca77', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8088', 'Diego Colaborador', 'ativo', 140.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-889a55ca77', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3874', 'Elena Colaborador', 'concluido', 358.74, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-889a55ca77', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3815', 'Fábio Colaborador', 'cancelado', 168.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-889a55ca77', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4369', 'Gisele Colaborador', 'pendente', 313.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-889a55ca77', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6033', 'Hugo Colaborador', 'pendente', 90.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-889a55ca77', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2817', 'Ana Centro', 'pendente', 108.17, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7842', 'Bruno Centro', 'concluido', 208.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7318', 'Carla Centro', 'concluido', 323.18, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6686', 'Diego Centro', 'concluido', 456.86, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7920', 'Elena Centro', 'ativo', 249.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4113', 'Fábio Centro', 'pendente', 221.13, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9115', 'Gisele Centro', 'cancelado', 91.15, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-889a55ca77');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9852', 'Hugo Centro', 'ativo', 288.52, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-889a55ca77');
