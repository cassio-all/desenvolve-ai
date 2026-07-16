-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a69f8c0b8c
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4006', 'Ana Consulta', 'concluido', 350.06, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-2432', 'Bruno Consulta', 'ativo', 224.32, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-3901', 'Carla Consulta', 'pendente', 359.01, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-4092', 'Diego Consulta', 'ativo', 320.92, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-4779', 'Elena Consulta', 'cancelado', 87.79, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3542', 'Fábio Consulta', 'concluido', 115.42, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-6505', 'Gisele Consulta', 'pendente', 325.05, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-2314', 'Hugo Consulta', 'concluido', 53.14, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8258', 'Ana Paciente', 'concluido', 132.58, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8084', 'Bruno Paciente', 'ativo', 80.84, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'bruno.paciente2@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-3730', 'Carla Paciente', 'concluido', 347.3, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'carla.paciente3@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-9952', 'Diego Paciente', 'ativo', 399.52, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4697', 'Elena Paciente', 'pendente', 186.97, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-2243', 'Fábio Paciente', 'cancelado', 302.43, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'fábio.paciente6@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-9041', 'Gisele Paciente', 'pendente', 210.41, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-1800', 'Hugo Paciente', 'ativo', 168.0, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-a69f8c0b8c', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7117', 'Ana Medico', 'pendente', 281.17, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-3476', 'Bruno Medico', 'ativo', 214.76, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-6384', 'Carla Medico', 'ativo', 273.84, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-2373', 'Diego Medico', 'pendente', 43.73, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-2372', 'Elena Medico', 'ativo', 353.72, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-9197', 'Fábio Medico', 'pendente', 311.97, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-3067', 'Gisele Medico', 'cancelado', 20.67, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-9659', 'Hugo Medico', 'cancelado', 146.59, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-7332', 'Ana Horario', 'ativo', 313.32, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-6529', 'Bruno Horario', 'pendente', 475.29, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-4627', 'Carla Horario', 'cancelado', 426.27, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-5415', 'Diego Horario', 'cancelado', 274.15, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-6081', 'Elena Horario', 'pendente', 370.81, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9945', 'Fábio Horario', 'pendente', 409.45, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5232', 'Gisele Horario', 'ativo', 412.32, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-8276', 'Hugo Horario', 'ativo', 472.76, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-1261', 'Ana Especialidade', 'pendente', 502.61, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-7941', 'Bruno Especialidade', 'pendente', 469.41, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6053', 'Carla Especialidade', 'pendente', 110.53, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-2519', 'Diego Especialidade', 'cancelado', 185.19, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-4299', 'Elena Especialidade', 'cancelado', 122.99, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-2780', 'Fábio Especialidade', 'ativo', 217.8, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-5227', 'Gisele Especialidade', 'cancelado', 222.27, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-5221', 'Hugo Especialidade', 'pendente', 72.21, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-a69f8c0b8c');
