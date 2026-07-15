-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-32e72e0c41
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-2260', 'Ana Consulta', 'ativo', 92.6, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-8151', 'Bruno Consulta', 'cancelado', 311.51, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-4394', 'Carla Consulta', 'concluido', 53.94, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-1072', 'Diego Consulta', 'ativo', 300.72, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-9702', 'Elena Consulta', 'concluido', 177.02, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-4008', 'Fábio Consulta', 'ativo', 400.08, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-1379', 'Gisele Consulta', 'cancelado', 153.79, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-4912', 'Hugo Consulta', 'ativo', 249.12, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-32e72e0c41');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-7774', 'Ana Paciente', 'concluido', 307.74, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8020', 'Bruno Paciente', 'ativo', 190.2, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'bruno.paciente2@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1736', 'Carla Paciente', 'ativo', 247.36, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-9490', 'Diego Paciente', 'concluido', 264.9, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-9258', 'Elena Paciente', 'concluido', 382.58, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'elena.paciente5@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-7853', 'Fábio Paciente', 'pendente', 38.53, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-9430', 'Gisele Paciente', 'concluido', 494.3, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5733', 'Hugo Paciente', 'pendente', 317.33, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-32e72e0c41', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-2207', 'Ana Medico', 'cancelado', 232.07, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-3074', 'Bruno Medico', 'concluido', 390.74, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-5540', 'Carla Medico', 'ativo', 275.4, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-9721', 'Diego Medico', 'pendente', 67.21, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-1909', 'Elena Medico', 'pendente', 329.09, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-9122', 'Fábio Medico', 'concluido', 131.22, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-9166', 'Gisele Medico', 'concluido', 391.66, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-5325', 'Hugo Medico', 'pendente', 483.25, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-32e72e0c41');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-4327', 'Ana Horario', 'cancelado', 333.27, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-2215', 'Bruno Horario', 'cancelado', 302.15, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-4421', 'Carla Horario', 'pendente', 424.21, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-2478', 'Diego Horario', 'concluido', 264.78, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3390', 'Elena Horario', 'concluido', 473.9, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9070', 'Fábio Horario', 'concluido', 280.7, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5736', 'Gisele Horario', 'ativo', 227.36, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-5108', 'Hugo Horario', 'ativo', 411.08, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-32e72e0c41');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-7647', 'Ana Especialidade', 'cancelado', 76.47, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-8857', 'Bruno Especialidade', 'pendente', 118.57, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-4823', 'Carla Especialidade', 'cancelado', 488.23, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-9382', 'Diego Especialidade', 'concluido', 433.82, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-7181', 'Elena Especialidade', 'pendente', 481.81, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-4794', 'Fábio Especialidade', 'concluido', 387.94, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-7104', 'Gisele Especialidade', 'ativo', 11.04, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-32e72e0c41');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-3350', 'Hugo Especialidade', 'concluido', 143.5, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-32e72e0c41');
