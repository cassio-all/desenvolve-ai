-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0a4e0518bc
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4039', 'Ana Consulta', 'cancelado', 160.39, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-6600', 'Bruno Consulta', 'ativo', 306.0, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-7609', 'Carla Consulta', 'pendente', 246.09, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-7030', 'Diego Consulta', 'concluido', 50.3, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-2725', 'Elena Consulta', 'pendente', 307.25, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-4165', 'Fábio Consulta', 'pendente', 391.65, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5325', 'Gisele Consulta', 'pendente', 63.25, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6256', 'Hugo Consulta', 'ativo', 272.56, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-0a4e0518bc');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-5188', 'Ana Paciente', 'ativo', 181.88, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-7629', 'Bruno Paciente', 'pendente', 166.29, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-9775', 'Carla Paciente', 'cancelado', 457.75, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-4915', 'Diego Paciente', 'cancelado', 429.15, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-5489', 'Elena Paciente', 'pendente', 334.89, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-6360', 'Fábio Paciente', 'ativo', 33.6, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-4802', 'Gisele Paciente', 'concluido', 498.02, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-1529', 'Hugo Paciente', 'pendente', 205.29, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-0a4e0518bc', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-3737', 'Ana Medico', 'pendente', 27.37, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-6881', 'Bruno Medico', 'pendente', 448.81, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-9941', 'Carla Medico', 'pendente', 169.41, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-6737', 'Diego Medico', 'pendente', 167.37, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-8135', 'Elena Medico', 'cancelado', 491.35, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3312', 'Fábio Medico', 'ativo', 463.12, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4537', 'Gisele Medico', 'pendente', 125.37, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-4453', 'Hugo Medico', 'pendente', 334.53, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-0a4e0518bc');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2082', 'Ana Horario', 'concluido', 190.82, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-8593', 'Bruno Horario', 'pendente', 225.93, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-9986', 'Carla Horario', 'concluido', 209.86, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-1548', 'Diego Horario', 'ativo', 415.48, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-7228', 'Elena Horario', 'ativo', 192.28, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-2714', 'Fábio Horario', 'concluido', 187.14, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-4767', 'Gisele Horario', 'cancelado', 197.67, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-3089', 'Hugo Horario', 'pendente', 340.89, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-0a4e0518bc');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-9666', 'Ana Especialidade', 'concluido', 496.66, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-7369', 'Bruno Especialidade', 'pendente', 113.69, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-9508', 'Carla Especialidade', 'ativo', 25.08, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-8813', 'Diego Especialidade', 'pendente', 78.13, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-4426', 'Elena Especialidade', 'concluido', 194.26, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-5096', 'Fábio Especialidade', 'ativo', 100.96, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-4548', 'Gisele Especialidade', 'ativo', 465.48, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-8531', 'Hugo Especialidade', 'cancelado', 305.31, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-0a4e0518bc');
