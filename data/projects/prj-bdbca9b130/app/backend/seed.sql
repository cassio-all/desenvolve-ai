-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bdbca9b130
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-8826', 'Ana Consulta', 'concluido', 198.26, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-2569', 'Bruno Consulta', 'pendente', 35.69, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-3670', 'Carla Consulta', 'concluido', 56.7, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-2351', 'Diego Consulta', 'cancelado', 83.51, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6831', 'Elena Consulta', 'cancelado', 218.31, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-6547', 'Fábio Consulta', 'cancelado', 15.47, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-6432', 'Gisele Consulta', 'ativo', 394.32, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-2686', 'Hugo Consulta', 'concluido', 386.86, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-bdbca9b130');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-4148', 'Ana Paciente', 'ativo', 451.48, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9666', 'Bruno Paciente', 'concluido', 66.66, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-9315', 'Carla Paciente', 'cancelado', 103.15, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1076', 'Diego Paciente', 'ativo', 30.76, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-9699', 'Elena Paciente', 'cancelado', 466.99, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-8293', 'Fábio Paciente', 'pendente', 412.93, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-5230', 'Gisele Paciente', 'concluido', 12.3, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-1364', 'Hugo Paciente', 'ativo', 413.64, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-bdbca9b130', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-2081', 'Ana Medico', 'pendente', 140.81, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-5780', 'Bruno Medico', 'ativo', 157.8, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-4020', 'Carla Medico', 'ativo', 90.2, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-2435', 'Diego Medico', 'cancelado', 74.35, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-5341', 'Elena Medico', 'pendente', 173.41, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-2822', 'Fábio Medico', 'concluido', 68.22, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-2587', 'Gisele Medico', 'cancelado', 415.87, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-4489', 'Hugo Medico', 'pendente', 44.89, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-bdbca9b130');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-1416', 'Ana Horario', 'ativo', 84.16, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-3032', 'Bruno Horario', 'ativo', 440.32, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-5307', 'Carla Horario', 'cancelado', 403.07, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-5368', 'Diego Horario', 'ativo', 43.68, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3620', 'Elena Horario', 'ativo', 156.2, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-4709', 'Fábio Horario', 'pendente', 227.09, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5631', 'Gisele Horario', 'cancelado', 266.31, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-5624', 'Hugo Horario', 'ativo', 466.24, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-bdbca9b130');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-8069', 'Ana Especialidade', 'pendente', 500.69, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-4563', 'Bruno Especialidade', 'cancelado', 45.63, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2106', 'Carla Especialidade', 'concluido', 361.06, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-1619', 'Diego Especialidade', 'cancelado', 206.19, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-8926', 'Elena Especialidade', 'concluido', 89.26, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-3170', 'Fábio Especialidade', 'concluido', 161.7, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-4243', 'Gisele Especialidade', 'cancelado', 242.43, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-bdbca9b130');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-5294', 'Hugo Especialidade', 'concluido', 302.94, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-bdbca9b130');
