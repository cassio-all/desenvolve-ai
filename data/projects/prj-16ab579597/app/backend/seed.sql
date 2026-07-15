-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-16ab579597
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8568', 'Ana Reembolso', 'ativo', 325.68, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6152', 'Bruno Reembolso', 'ativo', 341.52, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2229', 'Carla Reembolso', 'pendente', 302.29, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9389', 'Diego Reembolso', 'pendente', 93.89, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5502', 'Elena Reembolso', 'concluido', 255.02, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4901', 'Fábio Reembolso', 'pendente', 59.01, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2384', 'Gisele Reembolso', 'ativo', 413.84, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6868', 'Hugo Reembolso', 'ativo', 258.68, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-16ab579597');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6563', 'Ana Despesa', 'cancelado', 35.63, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1406', 'Bruno Despesa', 'concluido', 294.06, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8200', 'Carla Despesa', 'ativo', 372.0, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1366', 'Diego Despesa', 'concluido', 143.66, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3857', 'Elena Despesa', 'pendente', 278.57, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8093', 'Fábio Despesa', 'pendente', 430.93, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3022', 'Gisele Despesa', 'concluido', 480.22, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-16ab579597');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5917', 'Hugo Despesa', 'pendente', 429.17, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-16ab579597');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7770', 'Ana Colaborador', 'concluido', 147.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-16ab579597', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9925', 'Bruno Colaborador', 'pendente', 339.25, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-16ab579597', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7949', 'Carla Colaborador', 'pendente', 419.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-16ab579597', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3062', 'Diego Colaborador', 'concluido', 240.62, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-16ab579597', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1956', 'Elena Colaborador', 'ativo', 39.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-16ab579597', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3008', 'Fábio Colaborador', 'ativo', 380.08, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-16ab579597', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5199', 'Gisele Colaborador', 'cancelado', 311.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-16ab579597', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5940', 'Hugo Colaborador', 'ativo', 379.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-16ab579597', 'hugo.colaborador8@exemplo.local', 'admin');
