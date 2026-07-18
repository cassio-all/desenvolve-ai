-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ef8e26c68e
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-7604', 'Ana Consulta', 'ativo', 146.04, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-6813', 'Bruno Consulta', 'pendente', 458.13, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-5704', 'Carla Consulta', 'ativo', 167.04, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-2564', 'Diego Consulta', 'ativo', 445.64, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-9059', 'Elena Consulta', 'cancelado', 500.59, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3432', 'Fábio Consulta', 'ativo', 484.32, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5348', 'Gisele Consulta', 'ativo', 123.48, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-4350', 'Hugo Consulta', 'concluido', 423.5, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-ef8e26c68e');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8230', 'Ana Paciente', 'concluido', 42.3, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9863', 'Bruno Paciente', 'cancelado', 78.63, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'bruno.paciente2@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1287', 'Carla Paciente', 'cancelado', 332.87, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-5041', 'Diego Paciente', 'pendente', 460.41, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'diego.paciente4@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4360', 'Elena Paciente', 'ativo', 193.6, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-8605', 'Fábio Paciente', 'pendente', 36.05, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-1400', 'Gisele Paciente', 'ativo', 384.0, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-4652', 'Hugo Paciente', 'ativo', 496.52, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-ef8e26c68e', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7642', 'Ana Medico', 'concluido', 66.42, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-1093', 'Bruno Medico', 'pendente', 370.93, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-1131', 'Carla Medico', 'cancelado', 201.31, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7156', 'Diego Medico', 'ativo', 211.56, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-3173', 'Elena Medico', 'pendente', 201.73, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3034', 'Fábio Medico', 'concluido', 110.34, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-9793', 'Gisele Medico', 'pendente', 507.93, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-4263', 'Hugo Medico', 'cancelado', 132.63, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-ef8e26c68e');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-1755', 'Ana Horario', 'cancelado', 37.55, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-2343', 'Bruno Horario', 'cancelado', 283.43, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-6781', 'Carla Horario', 'pendente', 297.81, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7066', 'Diego Horario', 'concluido', 360.66, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-6992', 'Elena Horario', 'ativo', 509.92, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-5916', 'Fábio Horario', 'ativo', 119.16, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-3192', 'Gisele Horario', 'ativo', 221.92, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-4315', 'Hugo Horario', 'cancelado', 393.15, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-ef8e26c68e');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-5500', 'Ana Especialidade', 'ativo', 155.0, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-9694', 'Bruno Especialidade', 'concluido', 486.94, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-1764', 'Carla Especialidade', 'ativo', 267.64, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-4007', 'Diego Especialidade', 'cancelado', 340.07, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-3808', 'Elena Especialidade', 'ativo', 268.08, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-3994', 'Fábio Especialidade', 'concluido', 99.94, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-5902', 'Gisele Especialidade', 'concluido', 469.02, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-9547', 'Hugo Especialidade', 'cancelado', 375.47, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-ef8e26c68e');
