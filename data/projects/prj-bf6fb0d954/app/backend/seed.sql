-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bf6fb0d954
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9425', 'Ana Nota', 'pendente', 414.25, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3226', 'Bruno Nota', 'concluido', 312.26, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1475', 'Carla Nota', 'cancelado', 424.75, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9801', 'Diego Nota', 'pendente', 478.01, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5128', 'Elena Nota', 'ativo', 141.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8433', 'Fábio Nota', 'pendente', 384.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8527', 'Gisele Nota', 'cancelado', 305.27, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1435', 'Hugo Nota', 'cancelado', 184.35, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-bf6fb0d954');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8955', 'Ana Colaborador', 'cancelado', 69.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4410', 'Bruno Colaborador', 'concluido', 444.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9052', 'Carla Colaborador', 'ativo', 340.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2044', 'Diego Colaborador', 'ativo', 390.44, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8449', 'Elena Colaborador', 'pendente', 394.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8036', 'Fábio Colaborador', 'ativo', 270.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6789', 'Gisele Colaborador', 'pendente', 277.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7095', 'Hugo Colaborador', 'cancelado', 300.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bf6fb0d954', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1532', 'Ana Valor', 'ativo', 135.32, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5805', 'Bruno Valor', 'pendente', 48.05, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2033', 'Carla Valor', 'pendente', 10.33, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9337', 'Diego Valor', 'pendente', 363.37, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5009', 'Elena Valor', 'pendente', 60.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9397', 'Fábio Valor', 'pendente', 93.97, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5236', 'Gisele Valor', 'ativo', 42.36, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5617', 'Hugo Valor', 'pendente', 246.17, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-bf6fb0d954');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1606', 'Ana Centro', 'concluido', 136.06, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6677', 'Bruno Centro', 'pendente', 386.77, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3909', 'Carla Centro', 'pendente', 459.09, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4698', 'Diego Centro', 'concluido', 476.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9096', 'Elena Centro', 'ativo', 10.96, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9577', 'Fábio Centro', 'pendente', 295.77, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1391', 'Gisele Centro', 'cancelado', 63.91, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4236', 'Hugo Centro', 'ativo', 412.36, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-bf6fb0d954');
