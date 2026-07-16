-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0db088ea21
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2195', 'Ana Reembolso', 'cancelado', 501.95, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7149', 'Bruno Reembolso', 'pendente', 461.49, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6776', 'Carla Reembolso', 'ativo', 357.76, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9455', 'Diego Reembolso', 'cancelado', 184.55, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4561', 'Elena Reembolso', 'pendente', 215.61, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4137', 'Fábio Reembolso', 'pendente', 331.37, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4472', 'Gisele Reembolso', 'ativo', 394.72, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9305', 'Hugo Reembolso', 'pendente', 213.05, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-0db088ea21');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5732', 'Ana Despesa', 'ativo', 77.32, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4942', 'Bruno Despesa', 'concluido', 99.42, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1550', 'Carla Despesa', 'concluido', 85.5, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8746', 'Diego Despesa', 'concluido', 147.46, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1743', 'Elena Despesa', 'cancelado', 507.43, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5534', 'Fábio Despesa', 'concluido', 255.34, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4670', 'Gisele Despesa', 'concluido', 196.7, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-0db088ea21');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3384', 'Hugo Despesa', 'ativo', 333.84, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-0db088ea21');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1494', 'Ana Colaborador', 'concluido', 54.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0db088ea21', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7641', 'Bruno Colaborador', 'pendente', 446.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0db088ea21', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3551', 'Carla Colaborador', 'cancelado', 455.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0db088ea21', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9110', 'Diego Colaborador', 'concluido', 401.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0db088ea21', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4547', 'Elena Colaborador', 'cancelado', 265.47, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0db088ea21', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7946', 'Fábio Colaborador', 'concluido', 509.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0db088ea21', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8587', 'Gisele Colaborador', 'cancelado', 435.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0db088ea21', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1597', 'Hugo Colaborador', 'pendente', 85.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0db088ea21', 'hugo.colaborador8@exemplo.local', 'operador');
