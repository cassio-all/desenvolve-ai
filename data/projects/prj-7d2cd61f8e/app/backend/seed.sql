-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7d2cd61f8e
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-8737', 'Ana Consulta', 'pendente', 447.37, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-8197', 'Bruno Consulta', 'pendente', 251.97, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-7158', 'Carla Consulta', 'concluido', 351.58, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8570', 'Diego Consulta', 'concluido', 325.7, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-9984', 'Elena Consulta', 'ativo', 459.84, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-8264', 'Fábio Consulta', 'ativo', 242.64, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-7637', 'Gisele Consulta', 'pendente', 66.37, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-4697', 'Hugo Consulta', 'pendente', 216.97, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-5553', 'Ana Paciente', 'pendente', 305.53, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8993', 'Bruno Paciente', 'pendente', 49.93, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1998', 'Carla Paciente', 'concluido', 129.98, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'carla.paciente3@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1467', 'Diego Paciente', 'cancelado', 264.67, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-6589', 'Elena Paciente', 'pendente', 185.89, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-3254', 'Fábio Paciente', 'concluido', 322.54, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2311', 'Gisele Paciente', 'cancelado', 223.11, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'gisele.paciente7@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-8370', 'Hugo Paciente', 'concluido', 103.7, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-7d2cd61f8e', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7520', 'Ana Medico', 'ativo', 15.2, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-1611', 'Bruno Medico', 'cancelado', 316.11, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-2588', 'Carla Medico', 'ativo', 395.88, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7365', 'Diego Medico', 'pendente', 383.65, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-3104', 'Elena Medico', 'ativo', 41.04, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3808', 'Fábio Medico', 'ativo', 198.08, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4023', 'Gisele Medico', 'cancelado', 440.23, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-2830', 'Hugo Medico', 'concluido', 358.3, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-1495', 'Ana Horario', 'cancelado', 174.95, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-7347', 'Bruno Horario', 'cancelado', 333.47, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-8685', 'Carla Horario', 'pendente', 456.85, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6539', 'Diego Horario', 'cancelado', 95.39, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-5936', 'Elena Horario', 'ativo', 499.36, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-3841', 'Fábio Horario', 'pendente', 218.41, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-9677', 'Gisele Horario', 'pendente', 256.77, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-9094', 'Hugo Horario', 'concluido', 110.94, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-5320', 'Ana Especialidade', 'ativo', 423.2, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-9435', 'Bruno Especialidade', 'cancelado', 54.35, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-3163', 'Carla Especialidade', 'cancelado', 431.63, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-3957', 'Diego Especialidade', 'pendente', 129.57, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-1253', 'Elena Especialidade', 'pendente', 42.53, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8617', 'Fábio Especialidade', 'pendente', 96.17, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-9460', 'Gisele Especialidade', 'ativo', 364.6, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-3153', 'Hugo Especialidade', 'pendente', 161.53, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-7d2cd61f8e');
