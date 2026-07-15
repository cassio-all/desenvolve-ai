-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-34b53640e7
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-5801', 'Ana Consulta', 'pendente', 18.01, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-5425', 'Bruno Consulta', 'pendente', 64.25, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-5395', 'Carla Consulta', 'cancelado', 483.95, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8953', 'Diego Consulta', 'pendente', 429.53, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-1784', 'Elena Consulta', 'ativo', 37.84, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3957', 'Fábio Consulta', 'pendente', 49.57, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-3205', 'Gisele Consulta', 'pendente', 402.05, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-9469', 'Hugo Consulta', 'pendente', 214.69, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-34b53640e7');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-6194', 'Ana Paciente', 'concluido', 31.94, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-34b53640e7', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-6219', 'Bruno Paciente', 'cancelado', 282.19, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-34b53640e7', 'bruno.paciente2@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-4707', 'Carla Paciente', 'cancelado', 437.07, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-34b53640e7', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-7632', 'Diego Paciente', 'ativo', 406.32, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-34b53640e7', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-6396', 'Elena Paciente', 'ativo', 353.96, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-34b53640e7', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-4266', 'Fábio Paciente', 'concluido', 372.66, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-34b53640e7', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-9590', 'Gisele Paciente', 'concluido', 35.9, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-34b53640e7', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5589', 'Hugo Paciente', 'pendente', 215.89, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-34b53640e7', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6309', 'Ana Medico', 'pendente', 213.09, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-2736', 'Bruno Medico', 'ativo', 357.36, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-7437', 'Carla Medico', 'pendente', 34.37, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-2520', 'Diego Medico', 'ativo', 215.2, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-1573', 'Elena Medico', 'pendente', 235.73, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-7676', 'Fábio Medico', 'ativo', 486.76, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4225', 'Gisele Medico', 'pendente', 422.25, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-2809', 'Hugo Medico', 'pendente', 78.09, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-34b53640e7');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-1330', 'Ana Horario', 'concluido', 333.3, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-3608', 'Bruno Horario', 'ativo', 476.08, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-7693', 'Carla Horario', 'pendente', 276.93, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-8336', 'Diego Horario', 'ativo', 483.36, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3181', 'Elena Horario', 'pendente', 271.81, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-1592', 'Fábio Horario', 'ativo', 15.92, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-4604', 'Gisele Horario', 'ativo', 496.04, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-1349', 'Hugo Horario', 'pendente', 43.49, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-34b53640e7');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-4245', 'Ana Especialidade', 'pendente', 252.45, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-2829', 'Bruno Especialidade', 'pendente', 338.29, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2548', 'Carla Especialidade', 'ativo', 455.48, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-2466', 'Diego Especialidade', 'concluido', 364.66, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-4825', 'Elena Especialidade', 'pendente', 328.25, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8533', 'Fábio Especialidade', 'pendente', 355.33, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-6771', 'Gisele Especialidade', 'cancelado', 377.71, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-34b53640e7');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-2971', 'Hugo Especialidade', 'cancelado', 489.71, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-34b53640e7');
