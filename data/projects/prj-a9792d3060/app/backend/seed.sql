-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a9792d3060
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-9305', 'Ana Consulta', 'pendente', 213.05, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-7871', 'Bruno Consulta', 'cancelado', 328.71, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-3284', 'Carla Consulta', 'ativo', 12.84, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-9857', 'Diego Consulta', 'pendente', 218.57, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-8058', 'Elena Consulta', 'concluido', 250.58, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-5159', 'Fábio Consulta', 'cancelado', 111.59, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5413', 'Gisele Consulta', 'pendente', 184.13, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6447', 'Hugo Consulta', 'cancelado', 154.47, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-a9792d3060');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-3784', 'Ana Paciente', 'ativo', 257.84, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-a9792d3060', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-6137', 'Bruno Paciente', 'pendente', 331.37, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-a9792d3060', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-9402', 'Carla Paciente', 'concluido', 224.02, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-a9792d3060', 'carla.paciente3@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-9050', 'Diego Paciente', 'concluido', 10.5, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-a9792d3060', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-7259', 'Elena Paciente', 'cancelado', 372.59, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-a9792d3060', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-1341', 'Fábio Paciente', 'pendente', 303.41, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-a9792d3060', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2324', 'Gisele Paciente', 'ativo', 473.24, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-a9792d3060', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-7902', 'Hugo Paciente', 'concluido', 349.02, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-a9792d3060', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6300', 'Ana Medico', 'ativo', 293.0, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-2131', 'Bruno Medico', 'cancelado', 241.31, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-8435', 'Carla Medico', 'cancelado', 14.35, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7509', 'Diego Medico', 'pendente', 35.09, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-1177', 'Elena Medico', 'pendente', 131.77, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-8045', 'Fábio Medico', 'pendente', 300.45, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-7524', 'Gisele Medico', 'ativo', 85.24, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-5784', 'Hugo Medico', 'ativo', 17.84, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-a9792d3060');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-5968', 'Ana Horario', 'ativo', 269.68, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-8641', 'Bruno Horario', 'pendente', 366.41, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-6497', 'Carla Horario', 'pendente', 144.97, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-9318', 'Diego Horario', 'concluido', 233.18, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-6937', 'Elena Horario', 'pendente', 479.37, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-2200', 'Fábio Horario', 'ativo', 292.0, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-7610', 'Gisele Horario', 'concluido', 396.1, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-7990', 'Hugo Horario', 'concluido', 19.9, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-a9792d3060');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-4156', 'Ana Especialidade', 'ativo', 201.56, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-4437', 'Bruno Especialidade', 'pendente', 414.37, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2579', 'Carla Especialidade', 'cancelado', 335.79, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-6055', 'Diego Especialidade', 'cancelado', 410.55, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-7469', 'Elena Especialidade', 'pendente', 34.69, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-6676', 'Fábio Especialidade', 'ativo', 206.76, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-3238', 'Gisele Especialidade', 'concluido', 42.38, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-a9792d3060');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-1703', 'Hugo Especialidade', 'cancelado', 167.03, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-a9792d3060');
