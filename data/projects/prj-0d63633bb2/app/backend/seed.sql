-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0d63633bb2
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3894', 'Ana Consulta', 'concluido', 108.94, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-7445', 'Bruno Consulta', 'pendente', 64.45, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-5562', 'Carla Consulta', 'concluido', 365.62, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-5923', 'Diego Consulta', 'cancelado', 509.23, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-8674', 'Elena Consulta', 'concluido', 386.74, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-1995', 'Fábio Consulta', 'cancelado', 449.95, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-2605', 'Gisele Consulta', 'pendente', 246.05, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-4143', 'Hugo Consulta', 'cancelado', 161.43, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-0d63633bb2');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-4562', 'Ana Paciente', 'concluido', 195.62, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-2933', 'Bruno Paciente', 'pendente', 419.33, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-3675', 'Carla Paciente', 'cancelado', 56.75, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-8290', 'Diego Paciente', 'concluido', 302.9, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4285', 'Elena Paciente', 'pendente', 302.85, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-1067', 'Fábio Paciente', 'cancelado', 110.67, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'fábio.paciente6@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-8152', 'Gisele Paciente', 'ativo', 341.52, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-6307', 'Hugo Paciente', 'cancelado', 273.07, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-0d63633bb2', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7226', 'Ana Medico', 'concluido', 182.26, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7578', 'Bruno Medico', 'concluido', 145.78, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-2411', 'Carla Medico', 'cancelado', 214.11, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-9863', 'Diego Medico', 'cancelado', 128.63, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-7167', 'Elena Medico', 'cancelado', 301.67, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-6387', 'Fábio Medico', 'cancelado', 173.87, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4915', 'Gisele Medico', 'cancelado', 189.15, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-4619', 'Hugo Medico', 'cancelado', 246.19, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-0d63633bb2');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-8298', 'Ana Horario', 'concluido', 392.98, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-3924', 'Bruno Horario', 'ativo', 129.24, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-4523', 'Carla Horario', 'cancelado', 185.23, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-9327', 'Diego Horario', 'cancelado', 283.27, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-2896', 'Elena Horario', 'ativo', 178.96, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-8305', 'Fábio Horario', 'pendente', 63.05, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-9777', 'Gisele Horario', 'pendente', 307.77, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-7324', 'Hugo Horario', 'ativo', 413.24, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-0d63633bb2');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-7874', 'Ana Especialidade', 'concluido', 388.74, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-1580', 'Bruno Especialidade', 'ativo', 485.8, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2089', 'Carla Especialidade', 'pendente', 280.89, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-4906', 'Diego Especialidade', 'concluido', 79.06, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-3993', 'Elena Especialidade', 'pendente', 489.93, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-1451', 'Fábio Especialidade', 'cancelado', 14.51, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-4559', 'Gisele Especialidade', 'cancelado', 245.59, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-0d63633bb2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-2884', 'Hugo Especialidade', 'ativo', 228.84, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-0d63633bb2');
