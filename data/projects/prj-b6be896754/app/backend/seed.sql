-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b6be896754
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3887', 'Ana Consulta', 'cancelado', 208.87, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-2255', 'Bruno Consulta', 'cancelado', 422.55, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-6207', 'Carla Consulta', 'cancelado', 462.07, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-5181', 'Diego Consulta', 'pendente', 291.81, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6429', 'Elena Consulta', 'pendente', 194.29, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-7039', 'Fábio Consulta', 'cancelado', 200.39, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-7578', 'Gisele Consulta', 'concluido', 455.78, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6083', 'Hugo Consulta', 'cancelado', 190.83, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-b6be896754');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8732', 'Ana Paciente', 'ativo', 357.32, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-b6be896754', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9290', 'Bruno Paciente', 'concluido', 92.9, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-b6be896754', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-2115', 'Carla Paciente', 'cancelado', 461.15, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-b6be896754', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-4464', 'Diego Paciente', 'ativo', 374.64, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-b6be896754', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4016', 'Elena Paciente', 'ativo', 340.16, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-b6be896754', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-4772', 'Fábio Paciente', 'ativo', 337.72, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-b6be896754', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-7223', 'Gisele Paciente', 'cancelado', 102.23, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-b6be896754', 'gisele.paciente7@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-8529', 'Hugo Paciente', 'pendente', 145.29, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-b6be896754', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7263', 'Ana Medico', 'cancelado', 322.63, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-9371', 'Bruno Medico', 'cancelado', 223.71, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-8412', 'Carla Medico', 'ativo', 84.12, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-2996', 'Diego Medico', 'ativo', 269.96, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-6881', 'Elena Medico', 'pendente', 78.81, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-5045', 'Fábio Medico', 'pendente', 30.45, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-8279', 'Gisele Medico', 'cancelado', 282.79, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-3330', 'Hugo Medico', 'concluido', 253.3, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-b6be896754');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-7307', 'Ana Horario', 'cancelado', 233.07, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-7096', 'Bruno Horario', 'ativo', 90.96, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-7148', 'Carla Horario', 'ativo', 161.48, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-3481', 'Diego Horario', 'pendente', 354.81, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-8253', 'Elena Horario', 'pendente', 272.53, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-5197', 'Fábio Horario', 'pendente', 351.97, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-7744', 'Gisele Horario', 'ativo', 67.44, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-6050', 'Hugo Horario', 'concluido', 200.5, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-b6be896754');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-6748', 'Ana Especialidade', 'ativo', 267.48, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-9377', 'Bruno Especialidade', 'pendente', 313.77, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-8249', 'Carla Especialidade', 'pendente', 112.49, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-4288', 'Diego Especialidade', 'ativo', 22.88, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-3275', 'Elena Especialidade', 'cancelado', 182.75, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-3865', 'Fábio Especialidade', 'pendente', 238.65, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-2919', 'Gisele Especialidade', 'cancelado', 439.19, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-b6be896754');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-3492', 'Hugo Especialidade', 'ativo', 184.92, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-b6be896754');
