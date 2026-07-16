-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0cf763b990
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-1797', 'Ana Consulta', 'pendente', 247.97, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-1692', 'Bruno Consulta', 'ativo', 246.92, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-2091', 'Carla Consulta', 'cancelado', 230.91, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8767', 'Diego Consulta', 'cancelado', 467.67, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-2112', 'Elena Consulta', 'ativo', 161.12, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-9547', 'Fábio Consulta', 'cancelado', 265.47, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5950', 'Gisele Consulta', 'concluido', 189.5, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6860', 'Hugo Consulta', 'ativo', 358.6, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-0cf763b990');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-6169', 'Ana Paciente', 'pendente', 171.69, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-0cf763b990', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-4232', 'Bruno Paciente', 'ativo', 502.32, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-0cf763b990', 'bruno.paciente2@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-6784', 'Carla Paciente', 'ativo', 477.84, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-0cf763b990', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-2634', 'Diego Paciente', 'concluido', 416.34, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-0cf763b990', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-2675', 'Elena Paciente', 'cancelado', 66.75, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-0cf763b990', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-8029', 'Fábio Paciente', 'pendente', 480.29, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-0cf763b990', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-6039', 'Gisele Paciente', 'cancelado', 420.39, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-0cf763b990', 'gisele.paciente7@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-9866', 'Hugo Paciente', 'concluido', 248.66, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-0cf763b990', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7968', 'Ana Medico', 'ativo', 379.68, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-5956', 'Bruno Medico', 'ativo', 429.56, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-7868', 'Carla Medico', 'ativo', 468.68, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-1066', 'Diego Medico', 'concluido', 450.66, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-9553', 'Elena Medico', 'pendente', 175.53, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-7557', 'Fábio Medico', 'pendente', 215.57, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-7585', 'Gisele Medico', 'pendente', 95.85, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-6966', 'Hugo Medico', 'concluido', 39.66, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-0cf763b990');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-6305', 'Ana Horario', 'pendente', 263.05, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-9033', 'Bruno Horario', 'pendente', 280.33, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-8078', 'Carla Horario', 'concluido', 230.78, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-2643', 'Diego Horario', 'cancelado', 116.43, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-1246', 'Elena Horario', 'concluido', 302.46, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-4432', 'Fábio Horario', 'ativo', 334.32, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-9044', 'Gisele Horario', 'ativo', 380.44, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-3658', 'Hugo Horario', 'concluido', 36.58, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-0cf763b990');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-4467', 'Ana Especialidade', 'cancelado', 114.67, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-8331', 'Bruno Especialidade', 'cancelado', 453.31, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6505', 'Carla Especialidade', 'pendente', 335.05, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-2188', 'Diego Especialidade', 'ativo', 241.88, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-9301', 'Elena Especialidade', 'pendente', 213.01, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-6143', 'Fábio Especialidade', 'cancelado', 481.43, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-5202', 'Gisele Especialidade', 'concluido', 402.02, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-0cf763b990');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-2291', 'Hugo Especialidade', 'cancelado', 472.91, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-0cf763b990');
