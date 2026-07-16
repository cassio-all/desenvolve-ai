-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1f9f7366f7
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1902', 'Ana Reembolso', 'concluido', 419.02, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3561', 'Bruno Reembolso', 'pendente', 415.61, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9453', 'Carla Reembolso', 'pendente', 434.53, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9644', 'Diego Reembolso', 'ativo', 496.44, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9660', 'Elena Reembolso', 'ativo', 306.6, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1511', 'Fábio Reembolso', 'cancelado', 365.11, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9518', 'Gisele Reembolso', 'concluido', 185.18, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9279', 'Hugo Reembolso', 'cancelado', 112.79, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1f9f7366f7');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4290', 'Ana Despesa', 'concluido', 392.9, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1136', 'Bruno Despesa', 'ativo', 91.36, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9927', 'Carla Despesa', 'cancelado', 259.27, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8781', 'Diego Despesa', 'pendente', 107.81, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4771', 'Elena Despesa', 'cancelado', 47.71, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5264', 'Fábio Despesa', 'ativo', 182.64, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6027', 'Gisele Despesa', 'cancelado', 90.27, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1f9f7366f7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3919', 'Hugo Despesa', 'cancelado', 459.19, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1f9f7366f7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1948', 'Ana Colaborador', 'ativo', 199.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7056', 'Bruno Colaborador', 'ativo', 460.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6313', 'Carla Colaborador', 'pendente', 183.13, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5952', 'Diego Colaborador', 'ativo', 439.52, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1387', 'Elena Colaborador', 'cancelado', 43.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7485', 'Fábio Colaborador', 'pendente', 234.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3918', 'Gisele Colaborador', 'concluido', 479.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2154', 'Hugo Colaborador', 'concluido', 181.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1f9f7366f7', 'hugo.colaborador8@exemplo.local', 'gestor');
