-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-62984f1359
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3272', 'Ana Consulta', 'ativo', 162.72, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-6073', 'Bruno Consulta', 'pendente', 120.73, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-1084', 'Carla Consulta', 'ativo', 210.84, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-1609', 'Diego Consulta', 'pendente', 416.09, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-5099', 'Elena Consulta', 'cancelado', 70.99, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-8715', 'Fábio Consulta', 'cancelado', 77.15, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-6317', 'Gisele Consulta', 'pendente', 133.17, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-4670', 'Hugo Consulta', 'concluido', 56.7, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-62984f1359');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8644', 'Ana Paciente', 'ativo', 346.44, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-62984f1359', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-2573', 'Bruno Paciente', 'pendente', 315.73, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-62984f1359', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-9319', 'Carla Paciente', 'cancelado', 363.19, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-62984f1359', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-2968', 'Diego Paciente', 'ativo', 289.68, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-62984f1359', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-2580', 'Elena Paciente', 'ativo', 335.8, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-62984f1359', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-7990', 'Fábio Paciente', 'concluido', 279.9, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-62984f1359', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2421', 'Gisele Paciente', 'pendente', 354.21, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-62984f1359', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-3304', 'Hugo Paciente', 'ativo', 453.04, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-62984f1359', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-5577', 'Ana Medico', 'pendente', 95.77, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-8324', 'Bruno Medico', 'ativo', 113.24, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-9203', 'Carla Medico', 'cancelado', 322.03, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7116', 'Diego Medico', 'ativo', 11.16, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-6817', 'Elena Medico', 'pendente', 148.17, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-4072', 'Fábio Medico', 'ativo', 330.72, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-3580', 'Gisele Medico', 'ativo', 165.8, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-3946', 'Hugo Medico', 'concluido', 189.46, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-62984f1359');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-8606', 'Ana Horario', 'concluido', 186.06, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-1149', 'Bruno Horario', 'pendente', 291.49, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-9426', 'Carla Horario', 'concluido', 144.26, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-8713', 'Diego Horario', 'pendente', 497.13, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3031', 'Elena Horario', 'cancelado', 460.31, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-3816', 'Fábio Horario', 'ativo', 168.16, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5523', 'Gisele Horario', 'cancelado', 405.23, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-5107', 'Hugo Horario', 'cancelado', 451.07, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-62984f1359');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-2447', 'Ana Especialidade', 'cancelado', 434.47, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-4956', 'Bruno Especialidade', 'ativo', 409.56, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-7171', 'Carla Especialidade', 'cancelado', 461.71, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-9277', 'Diego Especialidade', 'pendente', 142.77, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-8663', 'Elena Especialidade', 'cancelado', 16.63, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-5208', 'Fábio Especialidade', 'ativo', 132.08, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-3987', 'Gisele Especialidade', 'cancelado', 239.87, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-62984f1359');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-8982', 'Hugo Especialidade', 'concluido', 339.82, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-62984f1359');
