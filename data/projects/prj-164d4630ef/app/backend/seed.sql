-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-164d4630ef
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-7940', 'Ana Consulta', 'ativo', 389.4, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-2956', 'Bruno Consulta', 'ativo', 419.56, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-4506', 'Carla Consulta', 'concluido', 435.06, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-6320', 'Diego Consulta', 'ativo', 323.2, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6604', 'Elena Consulta', 'ativo', 366.04, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-5458', 'Fábio Consulta', 'concluido', 244.58, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-7696', 'Gisele Consulta', 'ativo', 356.96, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-6023', 'Hugo Consulta', 'cancelado', 120.23, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-164d4630ef');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-3824', 'Ana Paciente', 'ativo', 238.24, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-164d4630ef', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8859', 'Bruno Paciente', 'cancelado', 238.59, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-164d4630ef', 'bruno.paciente2@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-7152', 'Carla Paciente', 'ativo', 171.52, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-164d4630ef', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-6835', 'Diego Paciente', 'cancelado', 308.35, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-164d4630ef', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-9484', 'Elena Paciente', 'ativo', 304.84, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-164d4630ef', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-8757', 'Fábio Paciente', 'pendente', 147.57, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-164d4630ef', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-7087', 'Gisele Paciente', 'cancelado', 500.87, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-164d4630ef', 'gisele.paciente7@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-7875', 'Hugo Paciente', 'cancelado', 78.75, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-164d4630ef', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-2938', 'Ana Medico', 'concluido', 169.38, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-3399', 'Bruno Medico', 'cancelado', 453.99, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-2962', 'Carla Medico', 'concluido', 319.62, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-4153', 'Diego Medico', 'pendente', 91.53, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-5250', 'Elena Medico', 'concluido', 402.5, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-1702', 'Fábio Medico', 'concluido', 287.02, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-6588', 'Gisele Medico', 'ativo', 225.88, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-2291', 'Hugo Medico', 'cancelado', 462.91, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-164d4630ef');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2767', 'Ana Horario', 'cancelado', 297.67, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-9561', 'Bruno Horario', 'pendente', 185.61, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-1800', 'Carla Horario', 'ativo', 18.0, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6736', 'Diego Horario', 'ativo', 157.36, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-6766', 'Elena Horario', 'concluido', 227.66, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-4614', 'Fábio Horario', 'concluido', 146.14, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-9430', 'Gisele Horario', 'concluido', 294.3, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-5579', 'Hugo Horario', 'cancelado', 215.79, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-164d4630ef');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-4781', 'Ana Especialidade', 'pendente', 197.81, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-8839', 'Bruno Especialidade', 'cancelado', 128.39, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6588', 'Carla Especialidade', 'ativo', 15.88, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-6418', 'Diego Especialidade', 'concluido', 464.18, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-4835', 'Elena Especialidade', 'cancelado', 138.35, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-5028', 'Fábio Especialidade', 'ativo', 50.28, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-3532', 'Gisele Especialidade', 'ativo', 355.32, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-164d4630ef');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-8525', 'Hugo Especialidade', 'pendente', 125.25, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-164d4630ef');
