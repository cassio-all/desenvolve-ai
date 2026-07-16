-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a3f76b2984
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4574', 'Ana Reembolso', 'concluido', 355.74, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6948', 'Bruno Reembolso', 'ativo', 99.48, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9820', 'Carla Reembolso', 'ativo', 488.2, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7625', 'Diego Reembolso', 'pendente', 446.25, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9609', 'Elena Reembolso', 'pendente', 376.09, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1318', 'Fábio Reembolso', 'concluido', 93.18, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5760', 'Gisele Reembolso', 'ativo', 407.6, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8456', 'Hugo Reembolso', 'ativo', 484.56, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-a3f76b2984');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5452', 'Ana Despesa', 'ativo', 154.52, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4778', 'Bruno Despesa', 'concluido', 227.78, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8798', 'Carla Despesa', 'concluido', 357.98, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6185', 'Diego Despesa', 'pendente', 61.85, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3730', 'Elena Despesa', 'concluido', 467.3, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2554', 'Fábio Despesa', 'concluido', 155.54, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4338', 'Gisele Despesa', 'concluido', 213.38, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-a3f76b2984');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5785', 'Hugo Despesa', 'pendente', 217.85, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-a3f76b2984');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1361', 'Ana Colaborador', 'pendente', 313.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4746', 'Bruno Colaborador', 'concluido', 507.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9673', 'Carla Colaborador', 'pendente', 226.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4987', 'Diego Colaborador', 'cancelado', 399.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1364', 'Elena Colaborador', 'ativo', 333.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9991', 'Fábio Colaborador', 'cancelado', 149.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9373', 'Gisele Colaborador', 'pendente', 263.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5105', 'Hugo Colaborador', 'pendente', 351.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a3f76b2984', 'hugo.colaborador8@exemplo.local', 'operador');
