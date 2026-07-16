-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-336a137f27
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7054', 'Ana Reembolso', 'concluido', 60.54, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3621', 'Bruno Reembolso', 'pendente', 156.21, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6713', 'Carla Reembolso', 'pendente', 207.13, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4375', 'Diego Reembolso', 'cancelado', 103.75, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7588', 'Elena Reembolso', 'ativo', 385.88, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5053', 'Fábio Reembolso', 'pendente', 500.53, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6417', 'Gisele Reembolso', 'pendente', 454.17, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6149', 'Hugo Reembolso', 'pendente', 181.49, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-336a137f27');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1502', 'Ana Despesa', 'concluido', 65.02, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1512', 'Bruno Despesa', 'ativo', 235.12, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2899', 'Carla Despesa', 'cancelado', 438.99, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4236', 'Diego Despesa', 'ativo', 42.36, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6923', 'Elena Despesa', 'cancelado', 39.23, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6860', 'Fábio Despesa', 'ativo', 218.6, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8428', 'Gisele Despesa', 'ativo', 294.28, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-336a137f27');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4689', 'Hugo Despesa', 'pendente', 496.89, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-336a137f27');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5012', 'Ana Colaborador', 'ativo', 390.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-336a137f27', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2781', 'Bruno Colaborador', 'pendente', 97.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-336a137f27', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1232', 'Carla Colaborador', 'ativo', 452.32, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-336a137f27', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3202', 'Diego Colaborador', 'concluido', 22.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-336a137f27', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5004', 'Elena Colaborador', 'ativo', 320.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-336a137f27', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3076', 'Fábio Colaborador', 'ativo', 460.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-336a137f27', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1363', 'Gisele Colaborador', 'cancelado', 463.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-336a137f27', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6980', 'Hugo Colaborador', 'ativo', 209.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-336a137f27', 'hugo.colaborador8@exemplo.local', 'admin');
