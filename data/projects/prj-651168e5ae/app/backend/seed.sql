-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-651168e5ae
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-8721', 'Ana Consulta', 'pendente', 227.21, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-6281', 'Bruno Consulta', 'pendente', 222.81, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-4030', 'Carla Consulta', 'concluido', 300.3, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8216', 'Diego Consulta', 'ativo', 492.16, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-5868', 'Elena Consulta', 'ativo', 488.68, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3838', 'Fábio Consulta', 'concluido', 78.38, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-8854', 'Gisele Consulta', 'concluido', 98.54, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7405', 'Hugo Consulta', 'pendente', 194.05, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-651168e5ae');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-1004', 'Ana Paciente', 'ativo', 280.04, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-651168e5ae', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-1046', 'Bruno Paciente', 'concluido', 50.46, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-651168e5ae', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-7784', 'Carla Paciente', 'ativo', 297.84, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-651168e5ae', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1872', 'Diego Paciente', 'ativo', 188.72, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-651168e5ae', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-9671', 'Elena Paciente', 'cancelado', 246.71, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-651168e5ae', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-1501', 'Fábio Paciente', 'pendente', 485.01, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-651168e5ae', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-8729', 'Gisele Paciente', 'pendente', 57.29, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-651168e5ae', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-9074', 'Hugo Paciente', 'concluido', 190.74, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-651168e5ae', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-1937', 'Ana Medico', 'pendente', 299.37, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-6812', 'Bruno Medico', 'ativo', 498.12, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-3067', 'Carla Medico', 'cancelado', 480.67, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-1641', 'Diego Medico', 'pendente', 316.41, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-5198', 'Elena Medico', 'concluido', 391.98, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-6513', 'Fábio Medico', 'pendente', 325.13, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-9697', 'Gisele Medico', 'pendente', 246.97, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-9926', 'Hugo Medico', 'concluido', 379.26, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-651168e5ae');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2917', 'Ana Horario', 'pendente', 259.17, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4609', 'Bruno Horario', 'pendente', 236.09, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-9163', 'Carla Horario', 'cancelado', 61.63, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6150', 'Diego Horario', 'concluido', 391.5, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-1422', 'Elena Horario', 'concluido', 254.22, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-8567', 'Fábio Horario', 'cancelado', 475.67, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-7927', 'Gisele Horario', 'cancelado', 439.27, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-9950', 'Hugo Horario', 'concluido', 469.5, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-651168e5ae');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-4758', 'Ana Especialidade', 'concluido', 397.58, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-5655', 'Bruno Especialidade', 'cancelado', 306.55, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6143', 'Carla Especialidade', 'cancelado', 231.43, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-9137', 'Diego Especialidade', 'pendente', 381.37, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-2757', 'Elena Especialidade', 'pendente', 277.57, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-5620', 'Fábio Especialidade', 'ativo', 206.2, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-9560', 'Gisele Especialidade', 'ativo', 295.6, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-651168e5ae');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-5871', 'Hugo Especialidade', 'cancelado', 138.71, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-651168e5ae');
