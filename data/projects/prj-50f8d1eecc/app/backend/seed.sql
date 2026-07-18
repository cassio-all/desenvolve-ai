-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-50f8d1eecc
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7911', 'Ana Reembolso', 'cancelado', 439.11, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5519', 'Bruno Reembolso', 'cancelado', 495.19, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8676', 'Carla Reembolso', 'ativo', 396.76, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6677', 'Diego Reembolso', 'pendente', 366.77, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5044', 'Elena Reembolso', 'ativo', 130.44, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4688', 'Fábio Reembolso', 'ativo', 496.88, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1257', 'Gisele Reembolso', 'pendente', 502.57, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7826', 'Hugo Reembolso', 'concluido', 248.26, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-50f8d1eecc');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6129', 'Ana Despesa', 'pendente', 11.29, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7159', 'Bruno Despesa', 'cancelado', 331.59, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3355', 'Carla Despesa', 'cancelado', 213.55, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8313', 'Diego Despesa', 'pendente', 163.13, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3532', 'Elena Despesa', 'ativo', 55.32, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4137', 'Fábio Despesa', 'pendente', 151.37, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4163', 'Gisele Despesa', 'cancelado', 341.63, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-50f8d1eecc');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7590', 'Hugo Despesa', 'concluido', 405.9, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-50f8d1eecc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4721', 'Ana Colaborador', 'pendente', 167.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4062', 'Bruno Colaborador', 'concluido', 110.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3612', 'Carla Colaborador', 'ativo', 66.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7459', 'Diego Colaborador', 'cancelado', 354.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5883', 'Elena Colaborador', 'cancelado', 108.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4627', 'Fábio Colaborador', 'cancelado', 456.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9219', 'Gisele Colaborador', 'cancelado', 292.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1265', 'Hugo Colaborador', 'pendente', 102.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-50f8d1eecc', 'hugo.colaborador8@exemplo.local', 'operador');
