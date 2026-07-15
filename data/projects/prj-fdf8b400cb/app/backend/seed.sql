-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fdf8b400cb
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-7260', 'Ana Consulta', 'ativo', 392.6, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-1868', 'Bruno Consulta', 'ativo', 338.68, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-3129', 'Carla Consulta', 'pendente', 191.29, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-2735', 'Diego Consulta', 'cancelado', 177.35, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-1697', 'Elena Consulta', 'pendente', 386.97, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-4611', 'Fábio Consulta', 'cancelado', 376.11, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-9769', 'Gisele Consulta', 'pendente', 357.69, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7973', 'Hugo Consulta', 'pendente', 309.73, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-fdf8b400cb');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-3221', 'Ana Paciente', 'pendente', 492.21, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-3144', 'Bruno Paciente', 'ativo', 211.44, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'bruno.paciente2@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-6371', 'Carla Paciente', 'cancelado', 13.71, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-6859', 'Diego Paciente', 'cancelado', 28.59, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-9937', 'Elena Paciente', 'pendente', 239.37, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-9724', 'Fábio Paciente', 'ativo', 477.24, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-3424', 'Gisele Paciente', 'ativo', 494.24, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-2666', 'Hugo Paciente', 'concluido', 356.66, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-fdf8b400cb', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6074', 'Ana Medico', 'concluido', 110.74, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-1922', 'Bruno Medico', 'concluido', 139.22, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-1983', 'Carla Medico', 'cancelado', 449.83, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-3693', 'Diego Medico', 'pendente', 366.93, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-7584', 'Elena Medico', 'ativo', 375.84, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3818', 'Fábio Medico', 'concluido', 288.18, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-1328', 'Gisele Medico', 'ativo', 393.28, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-9536', 'Hugo Medico', 'ativo', 405.36, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-fdf8b400cb');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-6394', 'Ana Horario', 'concluido', 413.94, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4322', 'Bruno Horario', 'concluido', 243.22, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-1280', 'Carla Horario', 'ativo', 372.8, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7774', 'Diego Horario', 'concluido', 497.74, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-1521', 'Elena Horario', 'pendente', 225.21, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-2357', 'Fábio Horario', 'pendente', 313.57, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5405', 'Gisele Horario', 'pendente', 54.05, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-2519', 'Hugo Horario', 'cancelado', 15.19, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-fdf8b400cb');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-8980', 'Ana Especialidade', 'ativo', 419.8, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-9657', 'Bruno Especialidade', 'pendente', 286.57, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-3160', 'Carla Especialidade', 'ativo', 411.6, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-7149', 'Diego Especialidade', 'pendente', 401.49, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-1297', 'Elena Especialidade', 'pendente', 192.97, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-2269', 'Fábio Especialidade', 'pendente', 72.69, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-9886', 'Gisele Especialidade', 'concluido', 318.86, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-1073', 'Hugo Especialidade', 'pendente', 170.73, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-fdf8b400cb');
