-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e3c708fa28
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3396', 'Ana Consulta', 'ativo', 13.96, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-2426', 'Bruno Consulta', 'concluido', 424.26, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-5291', 'Carla Consulta', 'cancelado', 52.91, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-2007', 'Diego Consulta', 'cancelado', 140.07, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-2213', 'Elena Consulta', 'pendente', 122.13, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3402', 'Fábio Consulta', 'concluido', 314.02, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-2852', 'Gisele Consulta', 'ativo', 338.52, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-5649', 'Hugo Consulta', 'pendente', 86.49, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-e3c708fa28');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-1257', 'Ana Paciente', 'pendente', 322.57, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-5714', 'Bruno Paciente', 'concluido', 457.14, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-3470', 'Carla Paciente', 'concluido', 54.7, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'carla.paciente3@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-8702', 'Diego Paciente', 'concluido', 307.02, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4983', 'Elena Paciente', 'cancelado', 499.83, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-4866', 'Fábio Paciente', 'concluido', 378.66, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-9265', 'Gisele Paciente', 'pendente', 382.65, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5445', 'Hugo Paciente', 'pendente', 474.45, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-e3c708fa28', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-7831', 'Ana Medico', 'cancelado', 388.31, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-5880', 'Bruno Medico', 'ativo', 468.8, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-3446', 'Carla Medico', 'concluido', 194.46, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-9506', 'Diego Medico', 'concluido', 445.06, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-9138', 'Elena Medico', 'concluido', 371.38, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-1930', 'Fábio Medico', 'concluido', 289.3, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-7234', 'Gisele Medico', 'concluido', 202.34, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-5758', 'Hugo Medico', 'concluido', 277.58, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-e3c708fa28');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-8796', 'Ana Horario', 'ativo', 157.96, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-1632', 'Bruno Horario', 'ativo', 166.32, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-3306', 'Carla Horario', 'concluido', 223.06, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7608', 'Diego Horario', 'ativo', 206.08, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3040', 'Elena Horario', 'ativo', 290.4, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-7598', 'Fábio Horario', 'concluido', 425.98, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5553', 'Gisele Horario', 'pendente', 265.53, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-5209', 'Hugo Horario', 'pendente', 22.09, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-e3c708fa28');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-9844', 'Ana Especialidade', 'ativo', 418.44, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-3034', 'Bruno Especialidade', 'concluido', 70.34, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-8416', 'Carla Especialidade', 'ativo', 74.16, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-1927', 'Diego Especialidade', 'cancelado', 239.27, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-1745', 'Elena Especialidade', 'pendente', 397.45, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-3694', 'Fábio Especialidade', 'concluido', 156.94, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-4842', 'Gisele Especialidade', 'concluido', 138.42, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-e3c708fa28');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-6817', 'Hugo Especialidade', 'pendente', 358.17, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-e3c708fa28');
