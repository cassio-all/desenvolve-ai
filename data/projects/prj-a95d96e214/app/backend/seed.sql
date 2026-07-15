-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a95d96e214
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4647', 'Ana Consulta', 'cancelado', 106.47, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-3762', 'Bruno Consulta', 'concluido', 87.62, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-2355', 'Carla Consulta', 'cancelado', 43.55, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-9971', 'Diego Consulta', 'cancelado', 39.71, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-3053', 'Elena Consulta', 'pendente', 350.53, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-8718', 'Fábio Consulta', 'concluido', 387.18, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-2928', 'Gisele Consulta', 'ativo', 289.28, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-3741', 'Hugo Consulta', 'pendente', 267.41, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-a95d96e214');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8131', 'Ana Paciente', 'cancelado', 231.31, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-a95d96e214', 'ana.paciente1@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-2217', 'Bruno Paciente', 'pendente', 232.17, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-a95d96e214', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-2272', 'Carla Paciente', 'ativo', 362.72, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-a95d96e214', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-6809', 'Diego Paciente', 'pendente', 328.09, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-a95d96e214', 'diego.paciente4@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-5902', 'Elena Paciente', 'concluido', 79.02, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-a95d96e214', 'elena.paciente5@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-3149', 'Fábio Paciente', 'pendente', 251.49, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-a95d96e214', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-5246', 'Gisele Paciente', 'concluido', 492.46, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-a95d96e214', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-8627', 'Hugo Paciente', 'cancelado', 256.27, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-a95d96e214', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7359', 'Ana Medico', 'cancelado', 173.59, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7295', 'Bruno Medico', 'cancelado', 252.95, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-8997', 'Carla Medico', 'pendente', 159.97, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-9175', 'Diego Medico', 'cancelado', 141.75, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-4719', 'Elena Medico', 'cancelado', 207.19, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-4584', 'Fábio Medico', 'ativo', 95.84, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-1672', 'Gisele Medico', 'ativo', 116.72, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-7326', 'Hugo Medico', 'concluido', 373.26, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-a95d96e214');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-3710', 'Ana Horario', 'concluido', 427.1, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-1091', 'Bruno Horario', 'cancelado', 210.91, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-6913', 'Carla Horario', 'pendente', 379.13, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7430', 'Diego Horario', 'concluido', 234.3, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-7106', 'Elena Horario', 'concluido', 431.06, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-5436', 'Fábio Horario', 'ativo', 424.36, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-6836', 'Gisele Horario', 'ativo', 348.36, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-9701', 'Hugo Horario', 'pendente', 317.01, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-a95d96e214');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-2427', 'Ana Especialidade', 'cancelado', 374.27, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-6692', 'Bruno Especialidade', 'ativo', 36.92, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6551', 'Carla Especialidade', 'cancelado', 415.51, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-7700', 'Diego Especialidade', 'ativo', 317.0, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-6111', 'Elena Especialidade', 'cancelado', 361.11, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8127', 'Fábio Especialidade', 'cancelado', 361.27, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-9123', 'Gisele Especialidade', 'cancelado', 101.23, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-a95d96e214');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-5015', 'Hugo Especialidade', 'cancelado', 300.15, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-a95d96e214');
