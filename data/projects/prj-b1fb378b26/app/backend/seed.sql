-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b1fb378b26
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-5698', 'Ana Consulta', 'concluido', 316.98, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-6551', 'Bruno Consulta', 'cancelado', 115.51, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-9129', 'Carla Consulta', 'pendente', 231.29, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-5692', 'Diego Consulta', 'ativo', 326.92, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-2761', 'Elena Consulta', 'pendente', 267.61, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-4654', 'Fábio Consulta', 'concluido', 406.54, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-9482', 'Gisele Consulta', 'concluido', 34.82, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7133', 'Hugo Consulta', 'pendente', 91.33, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-b1fb378b26');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-6516', 'Ana Paciente', 'ativo', 55.16, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-2103', 'Bruno Paciente', 'cancelado', 371.03, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'bruno.paciente2@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-3529', 'Carla Paciente', 'pendente', 505.29, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1075', 'Diego Paciente', 'cancelado', 290.75, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-1000', 'Elena Paciente', 'ativo', 440.0, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-8243', 'Fábio Paciente', 'cancelado', 452.43, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'fábio.paciente6@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-5958', 'Gisele Paciente', 'concluido', 19.58, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-9736', 'Hugo Paciente', 'ativo', 217.36, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-b1fb378b26', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-9042', 'Ana Medico', 'concluido', 30.42, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-3276', 'Bruno Medico', 'ativo', 172.76, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-3143', 'Carla Medico', 'cancelado', 431.43, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-4397', 'Diego Medico', 'pendente', 223.97, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-2480', 'Elena Medico', 'ativo', 244.8, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3612', 'Fábio Medico', 'ativo', 476.12, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-5435', 'Gisele Medico', 'cancelado', 324.35, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-2795', 'Hugo Medico', 'cancelado', 387.95, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-b1fb378b26');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-3947', 'Ana Horario', 'cancelado', 219.47, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4871', 'Bruno Horario', 'cancelado', 98.71, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-7562', 'Carla Horario', 'concluido', 505.62, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-8353', 'Diego Horario', 'pendente', 23.53, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-7767', 'Elena Horario', 'cancelado', 67.67, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-8394', 'Fábio Horario', 'concluido', 253.94, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-7245', 'Gisele Horario', 'pendente', 162.45, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-9635', 'Hugo Horario', 'cancelado', 356.35, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-b1fb378b26');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-3043', 'Ana Especialidade', 'cancelado', 70.43, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-1690', 'Bruno Especialidade', 'concluido', 106.9, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-7907', 'Carla Especialidade', 'cancelado', 369.07, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-1374', 'Diego Especialidade', 'concluido', 33.74, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-3073', 'Elena Especialidade', 'pendente', 390.73, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8906', 'Fábio Especialidade', 'concluido', 229.06, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-5443', 'Gisele Especialidade', 'cancelado', 224.43, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-b1fb378b26');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-6815', 'Hugo Especialidade', 'cancelado', 68.15, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-b1fb378b26');
