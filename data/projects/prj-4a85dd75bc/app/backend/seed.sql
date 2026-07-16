-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4a85dd75bc
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7883', 'Ana Reembolso', 'cancelado', 168.83, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4547', 'Bruno Reembolso', 'cancelado', 25.47, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8365', 'Carla Reembolso', 'pendente', 63.65, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2669', 'Diego Reembolso', 'pendente', 16.69, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8829', 'Elena Reembolso', 'pendente', 278.29, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2903', 'Fábio Reembolso', 'cancelado', 59.03, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4010', 'Gisele Reembolso', 'concluido', 10.1, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4649', 'Hugo Reembolso', 'pendente', 496.49, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-4a85dd75bc');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2227', 'Ana Despesa', 'cancelado', 442.27, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9169', 'Bruno Despesa', 'pendente', 361.69, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7880', 'Carla Despesa', 'ativo', 498.8, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1889', 'Diego Despesa', 'pendente', 198.89, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8940', 'Elena Despesa', 'ativo', 449.4, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9140', 'Fábio Despesa', 'ativo', 71.4, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2540', 'Gisele Despesa', 'ativo', 45.4, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-4a85dd75bc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6206', 'Hugo Despesa', 'concluido', 302.06, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-4a85dd75bc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1537', 'Ana Colaborador', 'pendente', 195.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1898', 'Bruno Colaborador', 'concluido', 348.98, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3867', 'Carla Colaborador', 'cancelado', 258.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5394', 'Diego Colaborador', 'concluido', 443.94, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9558', 'Elena Colaborador', 'concluido', 205.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9465', 'Fábio Colaborador', 'pendente', 294.65, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6949', 'Gisele Colaborador', 'pendente', 339.49, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7649', 'Hugo Colaborador', 'pendente', 96.49, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4a85dd75bc', 'hugo.colaborador8@exemplo.local', 'operador');
