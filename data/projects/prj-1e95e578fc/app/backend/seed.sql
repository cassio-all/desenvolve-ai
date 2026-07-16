-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1e95e578fc
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1788', 'Ana Reembolso', 'ativo', 207.88, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1638', 'Bruno Reembolso', 'concluido', 126.38, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4603', 'Carla Reembolso', 'cancelado', 326.03, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4959', 'Diego Reembolso', 'cancelado', 199.59, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9534', 'Elena Reembolso', 'concluido', 405.34, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9546', 'Fábio Reembolso', 'concluido', 335.46, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5092', 'Gisele Reembolso', 'ativo', 250.92, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7818', 'Hugo Reembolso', 'concluido', 328.18, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1e95e578fc');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4137', 'Ana Despesa', 'pendente', 141.37, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4301', 'Bruno Despesa', 'pendente', 63.01, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9696', 'Carla Despesa', 'ativo', 146.96, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5747', 'Diego Despesa', 'cancelado', 477.47, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1250', 'Elena Despesa', 'concluido', 142.5, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4242', 'Fábio Despesa', 'concluido', 352.42, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1954', 'Gisele Despesa', 'concluido', 449.54, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3157', 'Hugo Despesa', 'pendente', 231.57, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1e95e578fc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6153', 'Ana Colaborador', 'pendente', 221.53, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1526', 'Bruno Colaborador', 'concluido', 125.26, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3555', 'Carla Colaborador', 'cancelado', 405.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4983', 'Diego Colaborador', 'cancelado', 229.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5450', 'Elena Colaborador', 'concluido', 314.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8229', 'Fábio Colaborador', 'pendente', 312.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2062', 'Gisele Colaborador', 'concluido', 40.62, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9683', 'Hugo Colaborador', 'cancelado', 296.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1e95e578fc', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6857', 'Ana Centro', 'pendente', 448.57, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4506', 'Bruno Centro', 'concluido', 35.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4738', 'Carla Centro', 'concluido', 487.38, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8025', 'Diego Centro', 'pendente', 230.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6442', 'Elena Centro', 'concluido', 174.42, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7635', 'Fábio Centro', 'cancelado', 266.35, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1038', 'Gisele Centro', 'concluido', 30.38, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1e95e578fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9894', 'Hugo Centro', 'concluido', 248.94, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1e95e578fc');
