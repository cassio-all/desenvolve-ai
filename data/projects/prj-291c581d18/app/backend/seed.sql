-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-291c581d18
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-1482', 'Ana Consulta', 'concluido', 364.82, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-5657', 'Bruno Consulta', 'pendente', 496.57, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-9471', 'Carla Consulta', 'cancelado', 164.71, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-1689', 'Diego Consulta', 'pendente', 296.89, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-2549', 'Elena Consulta', 'pendente', 365.49, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-8448', 'Fábio Consulta', 'ativo', 134.48, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-7538', 'Gisele Consulta', 'concluido', 435.38, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-4577', 'Hugo Consulta', 'pendente', 315.77, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-291c581d18');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-5900', 'Ana Paciente', 'ativo', 149.0, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-291c581d18', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-6907', 'Bruno Paciente', 'cancelado', 29.07, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-291c581d18', 'bruno.paciente2@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-9777', 'Carla Paciente', 'pendente', 207.77, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-291c581d18', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1636', 'Diego Paciente', 'ativo', 86.36, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-291c581d18', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-1500', 'Elena Paciente', 'ativo', 145.0, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-291c581d18', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-2701', 'Fábio Paciente', 'pendente', 467.01, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-291c581d18', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-6293', 'Gisele Paciente', 'pendente', 412.93, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-291c581d18', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5007', 'Hugo Paciente', 'cancelado', 160.07, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-291c581d18', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6925', 'Ana Medico', 'pendente', 239.25, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-8470', 'Bruno Medico', 'concluido', 264.7, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-7972', 'Carla Medico', 'ativo', 489.72, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-2040', 'Diego Medico', 'ativo', 150.4, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-1711', 'Elena Medico', 'cancelado', 137.11, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-9194', 'Fábio Medico', 'concluido', 351.94, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-7393', 'Gisele Medico', 'pendente', 173.93, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-1488', 'Hugo Medico', 'ativo', 124.88, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-291c581d18');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-7402', 'Ana Horario', 'concluido', 424.02, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4168', 'Bruno Horario', 'ativo', 261.68, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-4767', 'Carla Horario', 'cancelado', 27.67, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6200', 'Diego Horario', 'ativo', 232.0, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-4887', 'Elena Horario', 'cancelado', 508.87, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-7029', 'Fábio Horario', 'pendente', 400.29, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-3699', 'Gisele Horario', 'cancelado', 336.99, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-3358', 'Hugo Horario', 'concluido', 503.58, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-291c581d18');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-5605', 'Ana Especialidade', 'pendente', 506.05, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-5195', 'Bruno Especialidade', 'cancelado', 441.95, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-5766', 'Carla Especialidade', 'concluido', 47.66, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-3159', 'Diego Especialidade', 'cancelado', 411.59, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-3512', 'Elena Especialidade', 'ativo', 355.12, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-7406', 'Fábio Especialidade', 'concluido', 444.06, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-8018', 'Gisele Especialidade', 'concluido', 60.18, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-291c581d18');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-7574', 'Hugo Especialidade', 'concluido', 115.74, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-291c581d18');
