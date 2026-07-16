-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1b406fa6f6
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8777', 'Ana Reembolso', 'pendente', 247.77, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6793', 'Bruno Reembolso', 'pendente', 467.93, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6371', 'Carla Reembolso', 'cancelado', 33.71, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6137', 'Diego Reembolso', 'pendente', 81.37, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3825', 'Elena Reembolso', 'pendente', 268.25, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8229', 'Fábio Reembolso', 'pendente', 262.29, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2959', 'Gisele Reembolso', 'cancelado', 89.59, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1258', 'Hugo Reembolso', 'concluido', 22.58, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1b406fa6f6');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5631', 'Ana Despesa', 'cancelado', 236.31, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2004', 'Bruno Despesa', 'ativo', 30.04, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6545', 'Carla Despesa', 'pendente', 295.45, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7805', 'Diego Despesa', 'pendente', 458.05, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2127', 'Elena Despesa', 'cancelado', 131.27, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1881', 'Fábio Despesa', 'pendente', 78.81, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2721', 'Gisele Despesa', 'pendente', 17.21, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6592', 'Hugo Despesa', 'ativo', 255.92, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1b406fa6f6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7401', 'Ana Colaborador', 'pendente', 54.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5202', 'Bruno Colaborador', 'concluido', 352.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6935', 'Carla Colaborador', 'cancelado', 319.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4375', 'Diego Colaborador', 'cancelado', 223.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7325', 'Elena Colaborador', 'pendente', 23.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3088', 'Fábio Colaborador', 'ativo', 130.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9657', 'Gisele Colaborador', 'pendente', 356.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9925', 'Hugo Colaborador', 'pendente', 119.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1b406fa6f6', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1260', 'Ana Centro', 'ativo', 162.6, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8227', 'Bruno Centro', 'cancelado', 462.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8921', 'Carla Centro', 'pendente', 69.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2898', 'Diego Centro', 'concluido', 68.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3980', 'Elena Centro', 'ativo', 229.8, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4614', 'Fábio Centro', 'concluido', 196.14, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7885', 'Gisele Centro', 'pendente', 398.85, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6149', 'Hugo Centro', 'pendente', 191.49, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1b406fa6f6');
