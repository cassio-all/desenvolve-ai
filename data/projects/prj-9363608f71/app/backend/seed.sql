-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9363608f71
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-5299', 'Ana Consulta', 'cancelado', 272.99, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-9718', 'Bruno Consulta', 'concluido', 397.18, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-8011', 'Carla Consulta', 'cancelado', 200.11, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-9544', 'Diego Consulta', 'ativo', 495.44, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-5183', 'Elena Consulta', 'cancelado', 261.83, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-9479', 'Fábio Consulta', 'cancelado', 314.79, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-6622', 'Gisele Consulta', 'concluido', 146.22, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-8380', 'Hugo Consulta', 'ativo', 403.8, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-9363608f71');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8371', 'Ana Paciente', 'cancelado', 263.71, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-9363608f71', 'ana.paciente1@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-4334', 'Bruno Paciente', 'concluido', 303.34, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-9363608f71', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1537', 'Carla Paciente', 'pendente', 465.37, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-9363608f71', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-7669', 'Diego Paciente', 'pendente', 336.69, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-9363608f71', 'diego.paciente4@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-2186', 'Elena Paciente', 'concluido', 411.86, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-9363608f71', 'elena.paciente5@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-9639', 'Fábio Paciente', 'cancelado', 106.39, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-9363608f71', 'fábio.paciente6@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-3041', 'Gisele Paciente', 'pendente', 280.41, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-9363608f71', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-1929', 'Hugo Paciente', 'pendente', 409.29, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-9363608f71', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6874', 'Ana Medico', 'concluido', 348.74, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-8642', 'Bruno Medico', 'concluido', 86.42, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-2829', 'Carla Medico', 'pendente', 338.29, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-4991', 'Diego Medico', 'cancelado', 159.91, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-1223', 'Elena Medico', 'cancelado', 292.23, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3945', 'Fábio Medico', 'pendente', 489.45, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-7068', 'Gisele Medico', 'ativo', 470.68, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-1344', 'Hugo Medico', 'ativo', 333.44, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-9363608f71');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-9400', 'Ana Horario', 'ativo', 114.0, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-6944', 'Bruno Horario', 'ativo', 439.44, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-1797', 'Carla Horario', 'pendente', 497.97, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-3917', 'Diego Horario', 'pendente', 139.17, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-5532', 'Elena Horario', 'ativo', 495.32, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9336', 'Fábio Horario', 'ativo', 283.36, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5609', 'Gisele Horario', 'pendente', 186.09, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-9039', 'Hugo Horario', 'cancelado', 360.39, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-9363608f71');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-8649', 'Ana Especialidade', 'pendente', 226.49, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-7755', 'Bruno Especialidade', 'cancelado', 167.55, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2820', 'Carla Especialidade', 'ativo', 58.2, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-5364', 'Diego Especialidade', 'ativo', 243.64, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-7425', 'Elena Especialidade', 'pendente', 454.25, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-3622', 'Fábio Especialidade', 'concluido', 376.22, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-3337', 'Gisele Especialidade', 'pendente', 373.37, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-9363608f71');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-9425', 'Hugo Especialidade', 'pendente', 124.25, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-9363608f71');
