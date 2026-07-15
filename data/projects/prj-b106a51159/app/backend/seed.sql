-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b106a51159
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-1800', 'Ana Consulta', 'ativo', 448.0, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-9286', 'Bruno Consulta', 'concluido', 482.86, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-9447', 'Carla Consulta', 'cancelado', 194.47, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-5732', 'Diego Consulta', 'ativo', 87.32, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6987', 'Elena Consulta', 'cancelado', 349.87, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-6037', 'Fábio Consulta', 'pendente', 150.37, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-5145', 'Gisele Consulta', 'pendente', 191.45, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-8922', 'Hugo Consulta', 'concluido', 149.22, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-b106a51159');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-6649', 'Ana Paciente', 'pendente', 66.49, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-b106a51159', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9387', 'Bruno Paciente', 'cancelado', 13.87, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-b106a51159', 'bruno.paciente2@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-8838', 'Carla Paciente', 'concluido', 28.38, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-b106a51159', 'carla.paciente3@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-8200', 'Diego Paciente', 'ativo', 82.0, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-b106a51159', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-6095', 'Elena Paciente', 'cancelado', 160.95, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-b106a51159', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-6828', 'Fábio Paciente', 'ativo', 328.28, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-b106a51159', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-6904', 'Gisele Paciente', 'ativo', 469.04, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-b106a51159', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-8229', 'Hugo Paciente', 'pendente', 422.29, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-b106a51159', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-8523', 'Ana Medico', 'cancelado', 135.23, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-8800', 'Bruno Medico', 'ativo', 478.0, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-6601', 'Carla Medico', 'pendente', 26.01, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-8341', 'Diego Medico', 'pendente', 463.41, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-6133', 'Elena Medico', 'pendente', 131.33, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-1656', 'Fábio Medico', 'ativo', 376.56, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4935', 'Gisele Medico', 'cancelado', 329.35, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-6704', 'Hugo Medico', 'ativo', 207.04, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-b106a51159');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2930', 'Ana Horario', 'concluido', 489.3, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4278', 'Bruno Horario', 'concluido', 72.78, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-1157', 'Carla Horario', 'pendente', 251.57, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6421', 'Diego Horario', 'pendente', 144.21, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-9283', 'Elena Horario', 'cancelado', 102.83, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-5282', 'Fábio Horario', 'concluido', 322.82, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-4642', 'Gisele Horario', 'concluido', 216.42, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-6737', 'Hugo Horario', 'pendente', 337.37, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-b106a51159');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-7524', 'Ana Especialidade', 'ativo', 105.24, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-9604', 'Bruno Especialidade', 'ativo', 316.04, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-7767', 'Carla Especialidade', 'cancelado', 307.67, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-8720', 'Diego Especialidade', 'ativo', 147.2, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-9303', 'Elena Especialidade', 'cancelado', 373.03, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8220', 'Fábio Especialidade', 'ativo', 32.2, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-7972', 'Gisele Especialidade', 'ativo', 259.72, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-b106a51159');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-7935', 'Hugo Especialidade', 'cancelado', 279.35, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-b106a51159');
