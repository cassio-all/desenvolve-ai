-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2b125e3409
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3205', 'Ana Consulta', 'pendente', 222.05, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-3280', 'Bruno Consulta', 'ativo', 72.8, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-5846', 'Carla Consulta', 'concluido', 208.46, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-6078', 'Diego Consulta', 'concluido', 60.78, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-8183', 'Elena Consulta', 'cancelado', 101.83, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-2170', 'Fábio Consulta', 'concluido', 61.7, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-3240', 'Gisele Consulta', 'ativo', 362.4, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6681', 'Hugo Consulta', 'pendente', 36.81, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-2b125e3409');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-9281', 'Ana Paciente', 'pendente', 222.81, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-2b125e3409', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8989', 'Bruno Paciente', 'pendente', 449.89, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-2b125e3409', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1219', 'Carla Paciente', 'cancelado', 172.19, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-2b125e3409', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-7451', 'Diego Paciente', 'cancelado', 184.51, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-2b125e3409', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-2628', 'Elena Paciente', 'ativo', 106.28, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-2b125e3409', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-1390', 'Fábio Paciente', 'concluido', 63.9, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-2b125e3409', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-7790', 'Gisele Paciente', 'concluido', 237.9, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-2b125e3409', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-1193', 'Hugo Paciente', 'pendente', 71.93, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-2b125e3409', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-9947', 'Ana Medico', 'cancelado', 489.47, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-1099', 'Bruno Medico', 'cancelado', 130.99, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-7253', 'Carla Medico', 'pendente', 482.53, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-8539', 'Diego Medico', 'cancelado', 265.39, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-1185', 'Elena Medico', 'pendente', 71.85, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-7537', 'Fábio Medico', 'pendente', 465.37, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-3872', 'Gisele Medico', 'ativo', 348.72, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-8822', 'Hugo Medico', 'concluido', 338.22, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-2b125e3409');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-4311', 'Ana Horario', 'cancelado', 423.11, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-8275', 'Bruno Horario', 'cancelado', 462.75, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-6596', 'Carla Horario', 'ativo', 375.96, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7391', 'Diego Horario', 'cancelado', 143.91, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-9073', 'Elena Horario', 'pendente', 120.73, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9182', 'Fábio Horario', 'concluido', 331.82, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-3191', 'Gisele Horario', 'cancelado', 271.91, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-6844', 'Hugo Horario', 'ativo', 388.44, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-2b125e3409');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-3912', 'Ana Especialidade', 'ativo', 279.12, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-5285', 'Bruno Especialidade', 'pendente', 212.85, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-9537', 'Carla Especialidade', 'pendente', 185.37, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-3327', 'Diego Especialidade', 'cancelado', 253.27, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-2432', 'Elena Especialidade', 'ativo', 144.32, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-5618', 'Fábio Especialidade', 'concluido', 406.18, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-9407', 'Gisele Especialidade', 'cancelado', 154.07, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-2b125e3409');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-2767', 'Hugo Especialidade', 'cancelado', 307.67, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-2b125e3409');
