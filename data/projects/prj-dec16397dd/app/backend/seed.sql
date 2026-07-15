-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dec16397dd
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5940', 'Ana Reembolso', 'ativo', 309.4, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2264', 'Bruno Reembolso', 'ativo', 12.64, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1077', 'Carla Reembolso', 'pendente', 190.77, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6046', 'Diego Reembolso', 'concluido', 70.46, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3734', 'Elena Reembolso', 'concluido', 157.34, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6337', 'Fábio Reembolso', 'pendente', 483.37, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9258', 'Gisele Reembolso', 'concluido', 442.58, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9069', 'Hugo Reembolso', 'pendente', 310.69, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-dec16397dd');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8269', 'Ana Despesa', 'pendente', 132.69, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8442', 'Bruno Despesa', 'concluido', 234.42, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7960', 'Carla Despesa', 'ativo', 29.6, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7471', 'Diego Despesa', 'cancelado', 124.71, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2132', 'Elena Despesa', 'ativo', 301.32, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1654', 'Fábio Despesa', 'concluido', 46.54, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5550', 'Gisele Despesa', 'concluido', 195.5, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6500', 'Hugo Despesa', 'ativo', 155.0, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-dec16397dd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7826', 'Ana Colaborador', 'concluido', 188.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dec16397dd', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8839', 'Bruno Colaborador', 'cancelado', 508.39, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dec16397dd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4311', 'Carla Colaborador', 'cancelado', 153.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dec16397dd', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9867', 'Diego Colaborador', 'cancelado', 358.67, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dec16397dd', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4262', 'Elena Colaborador', 'concluido', 262.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dec16397dd', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1125', 'Fábio Colaborador', 'pendente', 311.25, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dec16397dd', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1456', 'Gisele Colaborador', 'ativo', 144.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dec16397dd', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5630', 'Hugo Colaborador', 'concluido', 86.3, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dec16397dd', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8839', 'Ana Centro', 'cancelado', 288.39, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3317', 'Bruno Centro', 'pendente', 363.17, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5393', 'Carla Centro', 'pendente', 183.93, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8093', 'Diego Centro', 'pendente', 360.93, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8766', 'Elena Centro', 'concluido', 377.66, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1848', 'Fábio Centro', 'ativo', 298.48, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2177', 'Gisele Centro', 'pendente', 71.77, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dec16397dd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1317', 'Hugo Centro', 'pendente', 143.17, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dec16397dd');
