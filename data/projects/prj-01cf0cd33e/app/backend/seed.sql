-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-01cf0cd33e
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6657', 'Ana Reembolso', 'pendente', 426.57, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1137', 'Bruno Reembolso', 'pendente', 231.37, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8398', 'Carla Reembolso', 'concluido', 343.98, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8857', 'Diego Reembolso', 'pendente', 218.57, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5002', 'Elena Reembolso', 'concluido', 290.02, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6250', 'Fábio Reembolso', 'concluido', 492.5, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5925', 'Gisele Reembolso', 'pendente', 249.25, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-2701', 'Hugo Reembolso', 'pendente', 17.01, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-01cf0cd33e');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1826', 'Ana Despesa', 'concluido', 68.26, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3331', 'Bruno Despesa', 'cancelado', 103.31, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6939', 'Carla Despesa', 'cancelado', 459.39, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2930', 'Diego Despesa', 'concluido', 369.3, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2056', 'Elena Despesa', 'ativo', 410.56, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6102', 'Fábio Despesa', 'concluido', 411.02, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6372', 'Gisele Despesa', 'ativo', 253.72, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-01cf0cd33e');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1886', 'Hugo Despesa', 'concluido', 258.86, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-01cf0cd33e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7762', 'Ana Colaborador', 'concluido', 117.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8097', 'Bruno Colaborador', 'pendente', 490.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8664', 'Carla Colaborador', 'ativo', 446.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7619', 'Diego Colaborador', 'cancelado', 86.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9080', 'Elena Colaborador', 'ativo', 300.8, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5518', 'Fábio Colaborador', 'concluido', 235.18, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8323', 'Gisele Colaborador', 'cancelado', 13.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8948', 'Hugo Colaborador', 'ativo', 489.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-01cf0cd33e', 'hugo.colaborador8@exemplo.local', 'admin');
