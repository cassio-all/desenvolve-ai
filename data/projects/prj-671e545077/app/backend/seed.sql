-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-671e545077
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4870', 'Ana Reembolso', 'concluido', 248.7, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7341', 'Bruno Reembolso', 'pendente', 273.41, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6500', 'Carla Reembolso', 'ativo', 185.0, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8568', 'Diego Reembolso', 'ativo', 195.68, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8840', 'Elena Reembolso', 'ativo', 178.4, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5263', 'Fábio Reembolso', 'cancelado', 252.63, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3945', 'Gisele Reembolso', 'pendente', 239.45, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4166', 'Hugo Reembolso', 'concluido', 481.66, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-671e545077');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9404', 'Ana Despesa', 'ativo', 144.04, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5393', 'Bruno Despesa', 'pendente', 233.93, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4215', 'Carla Despesa', 'cancelado', 472.15, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8711', 'Diego Despesa', 'cancelado', 157.11, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1267', 'Elena Despesa', 'cancelado', 202.67, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1901', 'Fábio Despesa', 'pendente', 59.01, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5732', 'Gisele Despesa', 'ativo', 497.32, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-671e545077');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5785', 'Hugo Despesa', 'pendente', 247.85, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-671e545077');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9543', 'Ana Colaborador', 'cancelado', 285.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-671e545077', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1643', 'Bruno Colaborador', 'cancelado', 506.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-671e545077', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5949', 'Carla Colaborador', 'pendente', 479.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-671e545077', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8010', 'Diego Colaborador', 'concluido', 330.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-671e545077', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3346', 'Elena Colaborador', 'concluido', 43.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-671e545077', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6995', 'Fábio Colaborador', 'cancelado', 169.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-671e545077', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4861', 'Gisele Colaborador', 'pendente', 28.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-671e545077', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2868', 'Hugo Colaborador', 'ativo', 488.68, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-671e545077', 'hugo.colaborador8@exemplo.local', 'admin');
