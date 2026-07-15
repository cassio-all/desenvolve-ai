-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-78bc509802
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8054', 'Ana Nota', 'concluido', 60.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2190', 'Bruno Nota', 'concluido', 421.9, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3212', 'Carla Nota', 'ativo', 322.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7691', 'Diego Nota', 'cancelado', 466.91, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2336', 'Elena Nota', 'ativo', 23.36, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9833', 'Fábio Nota', 'pendente', 208.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5242', 'Gisele Nota', 'concluido', 32.42, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3113', 'Hugo Nota', 'pendente', 281.13, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-78bc509802');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8787', 'Ana Colaborador', 'cancelado', 47.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-78bc509802', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3452', 'Bruno Colaborador', 'ativo', 44.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-78bc509802', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2032', 'Carla Colaborador', 'ativo', 410.32, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-78bc509802', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1706', 'Diego Colaborador', 'concluido', 77.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-78bc509802', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1124', 'Elena Colaborador', 'ativo', 31.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-78bc509802', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1719', 'Fábio Colaborador', 'cancelado', 227.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-78bc509802', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2095', 'Gisele Colaborador', 'cancelado', 50.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-78bc509802', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5442', 'Hugo Colaborador', 'concluido', 464.42, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-78bc509802', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7574', 'Ana Valor', 'concluido', 145.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5575', 'Bruno Valor', 'cancelado', 165.75, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7272', 'Carla Valor', 'ativo', 362.72, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7285', 'Diego Valor', 'pendente', 162.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5328', 'Elena Valor', 'ativo', 463.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4885', 'Fábio Valor', 'pendente', 318.85, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4313', 'Gisele Valor', 'pendente', 473.13, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3122', 'Hugo Valor', 'concluido', 181.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-78bc509802');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2262', 'Ana Centro', 'concluido', 32.62, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8834', 'Bruno Centro', 'concluido', 508.34, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2273', 'Carla Centro', 'pendente', 482.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6658', 'Diego Centro', 'concluido', 426.58, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6013', 'Elena Centro', 'pendente', 420.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9939', 'Fábio Centro', 'cancelado', 479.39, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1656', 'Gisele Centro', 'ativo', 116.56, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-78bc509802');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2155', 'Hugo Centro', 'cancelado', 331.55, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-78bc509802');
