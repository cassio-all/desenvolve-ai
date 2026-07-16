-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1da24414b2
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-9784', 'Ana Consulta', 'ativo', 297.84, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-9696', 'Bruno Consulta', 'ativo', 266.96, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-7658', 'Carla Consulta', 'concluido', 256.58, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8067', 'Diego Consulta', 'cancelado', 350.67, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-5051', 'Elena Consulta', 'cancelado', 170.51, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-6954', 'Fábio Consulta', 'concluido', 119.54, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5630', 'Gisele Consulta', 'concluido', 156.3, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6020', 'Hugo Consulta', 'ativo', 250.2, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-1da24414b2');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-3269', 'Ana Paciente', 'pendente', 222.69, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-1da24414b2', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-7322', 'Bruno Paciente', 'concluido', 133.22, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-1da24414b2', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1913', 'Carla Paciente', 'pendente', 269.13, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-1da24414b2', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1962', 'Diego Paciente', 'concluido', 79.62, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-1da24414b2', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-8532', 'Elena Paciente', 'ativo', 55.32, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-1da24414b2', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-3411', 'Fábio Paciente', 'cancelado', 14.11, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-1da24414b2', 'fábio.paciente6@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-1089', 'Gisele Paciente', 'pendente', 400.89, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-1da24414b2', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5988', 'Hugo Paciente', 'ativo', 109.88, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-1da24414b2', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-5092', 'Ana Medico', 'ativo', 50.92, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-2695', 'Bruno Medico', 'cancelado', 96.95, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-5429', 'Carla Medico', 'pendente', 314.29, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-4693', 'Diego Medico', 'pendente', 176.93, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-9504', 'Elena Medico', 'ativo', 475.04, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-9064', 'Fábio Medico', 'ativo', 400.64, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4714', 'Gisele Medico', 'concluido', 157.14, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-4608', 'Hugo Medico', 'ativo', 236.08, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-1da24414b2');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-3188', 'Ana Horario', 'ativo', 361.88, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-3990', 'Bruno Horario', 'concluido', 419.9, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-8621', 'Carla Horario', 'pendente', 336.21, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-8909', 'Diego Horario', 'pendente', 399.09, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-1352', 'Elena Horario', 'ativo', 43.52, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9316', 'Fábio Horario', 'ativo', 493.16, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-4993', 'Gisele Horario', 'pendente', 239.93, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-5900', 'Hugo Horario', 'ativo', 299.0, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-1da24414b2');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-9646', 'Ana Especialidade', 'concluido', 416.46, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-3578', 'Bruno Especialidade', 'concluido', 235.78, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-1261', 'Carla Especialidade', 'pendente', 282.61, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-2868', 'Diego Especialidade', 'ativo', 358.68, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-6428', 'Elena Especialidade', 'ativo', 394.28, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-2894', 'Fábio Especialidade', 'concluido', 318.94, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-2418', 'Gisele Especialidade', 'concluido', 434.18, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-1da24414b2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-6239', 'Hugo Especialidade', 'cancelado', 212.39, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-1da24414b2');
