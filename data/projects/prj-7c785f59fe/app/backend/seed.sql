-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7c785f59fe
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2841', 'Ana Reembolso', 'pendente', 178.41, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9572', 'Bruno Reembolso', 'ativo', 405.72, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3599', 'Carla Reembolso', 'cancelado', 405.99, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4682', 'Diego Reembolso', 'concluido', 26.82, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3347', 'Elena Reembolso', 'cancelado', 463.47, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8830', 'Fábio Reembolso', 'concluido', 458.3, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6082', 'Gisele Reembolso', 'concluido', 390.82, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5989', 'Hugo Reembolso', 'pendente', 179.89, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7c785f59fe');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3007', 'Ana Despesa', 'cancelado', 30.07, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7737', 'Bruno Despesa', 'pendente', 167.37, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4152', 'Carla Despesa', 'ativo', 341.52, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7679', 'Diego Despesa', 'cancelado', 456.79, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5156', 'Elena Despesa', 'ativo', 381.56, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3024', 'Fábio Despesa', 'ativo', 30.24, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6432', 'Gisele Despesa', 'ativo', 214.32, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7c785f59fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2947', 'Hugo Despesa', 'cancelado', 499.47, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7c785f59fe');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8626', 'Ana Colaborador', 'concluido', 406.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7401', 'Bruno Colaborador', 'pendente', 184.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8914', 'Carla Colaborador', 'concluido', 19.14, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5682', 'Diego Colaborador', 'concluido', 176.82, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5607', 'Elena Colaborador', 'cancelado', 66.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5230', 'Fábio Colaborador', 'concluido', 72.3, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9633', 'Gisele Colaborador', 'pendente', 396.33, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1194', 'Hugo Colaborador', 'concluido', 241.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7c785f59fe', 'hugo.colaborador8@exemplo.local', 'gestor');
