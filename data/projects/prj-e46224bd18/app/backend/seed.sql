-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e46224bd18
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4430', 'Ana Consulta', 'concluido', 374.3, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-1101', 'Bruno Consulta', 'pendente', 141.01, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-3202', 'Carla Consulta', 'concluido', 262.02, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-4181', 'Diego Consulta', 'pendente', 311.81, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-7294', 'Elena Consulta', 'concluido', 32.94, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3744', 'Fábio Consulta', 'ativo', 97.44, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-8048', 'Gisele Consulta', 'ativo', 30.48, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-8531', 'Hugo Consulta', 'cancelado', 255.31, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-e46224bd18');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-3207', 'Ana Paciente', 'cancelado', 352.07, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-e46224bd18', 'ana.paciente1@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8912', 'Bruno Paciente', 'ativo', 339.12, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-e46224bd18', 'bruno.paciente2@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-2800', 'Carla Paciente', 'ativo', 98.0, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-e46224bd18', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-3291', 'Diego Paciente', 'cancelado', 502.91, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-e46224bd18', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-3329', 'Elena Paciente', 'pendente', 213.29, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-e46224bd18', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-5378', 'Fábio Paciente', 'concluido', 103.78, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-e46224bd18', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-1955', 'Gisele Paciente', 'cancelado', 109.55, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-e46224bd18', 'gisele.paciente7@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-9203', 'Hugo Paciente', 'cancelado', 412.03, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-e46224bd18', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7413', 'Ana Medico', 'pendente', 164.13, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7765', 'Bruno Medico', 'pendente', 317.65, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-5089', 'Carla Medico', 'pendente', 430.89, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-6714', 'Diego Medico', 'concluido', 227.14, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-3701', 'Elena Medico', 'pendente', 47.01, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-4371', 'Fábio Medico', 'cancelado', 463.71, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-6391', 'Gisele Medico', 'cancelado', 43.91, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-8054', 'Hugo Medico', 'concluido', 170.54, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-e46224bd18');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-9688', 'Ana Horario', 'ativo', 246.88, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-3378', 'Bruno Horario', 'concluido', 33.78, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-4437', 'Carla Horario', 'pendente', 244.37, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-8647', 'Diego Horario', 'cancelado', 406.47, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-1413', 'Elena Horario', 'pendente', 24.13, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-3663', 'Fábio Horario', 'cancelado', 126.63, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-2087', 'Gisele Horario', 'cancelado', 110.87, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-3667', 'Hugo Horario', 'cancelado', 236.67, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-e46224bd18');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-8133', 'Ana Especialidade', 'pendente', 301.33, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-6452', 'Bruno Especialidade', 'ativo', 54.52, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-5675', 'Carla Especialidade', 'cancelado', 276.75, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-8669', 'Diego Especialidade', 'pendente', 366.69, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-3011', 'Elena Especialidade', 'cancelado', 390.11, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-9491', 'Fábio Especialidade', 'cancelado', 324.91, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-8983', 'Gisele Especialidade', 'cancelado', 439.83, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-e46224bd18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-2634', 'Hugo Especialidade', 'concluido', 306.34, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-e46224bd18');
