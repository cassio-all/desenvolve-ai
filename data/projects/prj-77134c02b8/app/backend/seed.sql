-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-77134c02b8
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3454', 'Ana Consulta', 'concluido', 124.54, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-4090', 'Bruno Consulta', 'concluido', 100.9, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-8463', 'Carla Consulta', 'cancelado', 164.63, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-1189', 'Diego Consulta', 'pendente', 401.89, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-9821', 'Elena Consulta', 'pendente', 348.21, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-7191', 'Fábio Consulta', 'cancelado', 251.91, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-2762', 'Gisele Consulta', 'concluido', 117.62, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-2991', 'Hugo Consulta', 'cancelado', 339.91, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-77134c02b8');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-1852', 'Ana Paciente', 'ativo', 388.52, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-77134c02b8', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8937', 'Bruno Paciente', 'pendente', 429.37, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-77134c02b8', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-3309', 'Carla Paciente', 'pendente', 103.09, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-77134c02b8', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-2014', 'Diego Paciente', 'concluido', 380.14, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-77134c02b8', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-8828', 'Elena Paciente', 'ativo', 438.28, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-77134c02b8', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-1244', 'Fábio Paciente', 'ativo', 412.44, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-77134c02b8', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-8373', 'Gisele Paciente', 'pendente', 223.73, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-77134c02b8', 'gisele.paciente7@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-2891', 'Hugo Paciente', 'cancelado', 168.91, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-77134c02b8', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-4814', 'Ana Medico', 'concluido', 138.14, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7862', 'Bruno Medico', 'concluido', 368.62, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-4815', 'Carla Medico', 'cancelado', 58.15, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-3635', 'Diego Medico', 'cancelado', 206.35, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-8808', 'Elena Medico', 'ativo', 168.08, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3939', 'Fábio Medico', 'cancelado', 259.39, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-9828', 'Gisele Medico', 'ativo', 328.28, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-3471', 'Hugo Medico', 'cancelado', 404.71, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-77134c02b8');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2954', 'Ana Horario', 'concluido', 379.54, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4669', 'Bruno Horario', 'pendente', 216.69, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-7229', 'Carla Horario', 'pendente', 422.29, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-2943', 'Diego Horario', 'cancelado', 29.43, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-4645', 'Elena Horario', 'pendente', 336.45, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-8385', 'Fábio Horario', 'pendente', 323.85, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-1474', 'Gisele Horario', 'concluido', 374.74, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-2924', 'Hugo Horario', 'ativo', 329.24, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-77134c02b8');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-7306', 'Ana Especialidade', 'concluido', 123.06, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-1536', 'Bruno Especialidade', 'ativo', 215.36, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2782', 'Carla Especialidade', 'concluido', 197.82, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-4265', 'Diego Especialidade', 'pendente', 182.65, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-2048', 'Elena Especialidade', 'ativo', 460.48, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-2881', 'Fábio Especialidade', 'pendente', 448.81, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-1671', 'Gisele Especialidade', 'cancelado', 236.71, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-77134c02b8');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-1841', 'Hugo Especialidade', 'pendente', 268.41, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-77134c02b8');
