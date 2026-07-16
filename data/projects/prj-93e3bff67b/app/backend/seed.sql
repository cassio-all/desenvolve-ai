-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-93e3bff67b
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4153', 'Ana Reembolso', 'pendente', 311.53, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7908', 'Bruno Reembolso', 'ativo', 469.08, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3634', 'Carla Reembolso', 'concluido', 46.34, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7490', 'Diego Reembolso', 'concluido', 364.9, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7676', 'Elena Reembolso', 'ativo', 256.76, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6160', 'Fábio Reembolso', 'ativo', 41.6, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1195', 'Gisele Reembolso', 'cancelado', 471.95, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5557', 'Hugo Reembolso', 'pendente', 95.57, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-93e3bff67b');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5385', 'Ana Despesa', 'pendente', 393.85, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7686', 'Bruno Despesa', 'concluido', 196.86, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3882', 'Carla Despesa', 'concluido', 48.82, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7290', 'Diego Despesa', 'concluido', 162.9, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9779', 'Elena Despesa', 'cancelado', 277.79, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4914', 'Fábio Despesa', 'concluido', 309.14, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7773', 'Gisele Despesa', 'pendente', 287.73, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-93e3bff67b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8600', 'Hugo Despesa', 'ativo', 186.0, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-93e3bff67b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6779', 'Ana Colaborador', 'cancelado', 437.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8733', 'Bruno Colaborador', 'pendente', 57.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3034', 'Carla Colaborador', 'concluido', 400.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4796', 'Diego Colaborador', 'ativo', 117.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6120', 'Elena Colaborador', 'ativo', 111.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2529', 'Fábio Colaborador', 'pendente', 475.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4106', 'Gisele Colaborador', 'concluido', 211.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6932', 'Hugo Colaborador', 'ativo', 329.32, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-93e3bff67b', 'hugo.colaborador8@exemplo.local', 'admin');
