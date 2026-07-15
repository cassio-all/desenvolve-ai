-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-09052f4ce5
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4172', 'Ana Consulta', 'ativo', 461.72, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-8528', 'Bruno Consulta', 'ativo', 85.28, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-9625', 'Carla Consulta', 'pendente', 176.25, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-4810', 'Diego Consulta', 'concluido', 138.1, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6063', 'Elena Consulta', 'cancelado', 40.63, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-5190', 'Fábio Consulta', 'concluido', 441.9, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5717', 'Gisele Consulta', 'pendente', 147.17, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7993', 'Hugo Consulta', 'pendente', 229.93, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-09052f4ce5');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-6070', 'Ana Paciente', 'concluido', 150.7, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-2153', 'Bruno Paciente', 'pendente', 211.53, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-9871', 'Carla Paciente', 'cancelado', 358.71, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-4603', 'Diego Paciente', 'cancelado', 366.03, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-6068', 'Elena Paciente', 'ativo', 120.68, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-7766', 'Fábio Paciente', 'concluido', 487.66, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-3110', 'Gisele Paciente', 'concluido', 91.1, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-7587', 'Hugo Paciente', 'cancelado', 175.87, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-09052f4ce5', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-1267', 'Ana Medico', 'cancelado', 402.67, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-9788', 'Bruno Medico', 'ativo', 477.88, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-1682', 'Carla Medico', 'concluido', 226.82, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-3195', 'Diego Medico', 'cancelado', 51.95, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-8176', 'Elena Medico', 'ativo', 311.76, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3914', 'Fábio Medico', 'concluido', 199.14, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-5268', 'Gisele Medico', 'ativo', 352.68, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-2136', 'Hugo Medico', 'ativo', 241.36, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-09052f4ce5');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-3514', 'Ana Horario', 'concluido', 275.14, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-7103', 'Bruno Horario', 'cancelado', 181.03, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-4813', 'Carla Horario', 'pendente', 178.13, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-1663', 'Diego Horario', 'cancelado', 86.63, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-2490', 'Elena Horario', 'concluido', 14.9, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-6710', 'Fábio Horario', 'concluido', 287.1, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5943', 'Gisele Horario', 'cancelado', 289.43, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-8347', 'Hugo Horario', 'cancelado', 263.47, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-09052f4ce5');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-7661', 'Ana Especialidade', 'pendente', 86.61, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-5028', 'Bruno Especialidade', 'ativo', 190.28, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-5012', 'Carla Especialidade', 'ativo', 340.12, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-5546', 'Diego Especialidade', 'concluido', 425.46, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-1653', 'Elena Especialidade', 'pendente', 196.53, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-2686', 'Fábio Especialidade', 'concluido', 306.86, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-2142', 'Gisele Especialidade', 'concluido', 151.42, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-09052f4ce5');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-5521', 'Hugo Especialidade', 'pendente', 95.21, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-09052f4ce5');
