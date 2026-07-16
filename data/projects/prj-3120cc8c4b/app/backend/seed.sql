-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3120cc8c4b
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4948', 'Ana Consulta', 'ativo', 259.48, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-5513', 'Bruno Consulta', 'pendente', 485.13, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-9500', 'Carla Consulta', 'ativo', 115.0, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-7722', 'Diego Consulta', 'concluido', 117.22, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-9571', 'Elena Consulta', 'cancelado', 55.71, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-6391', 'Fábio Consulta', 'cancelado', 303.91, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-7057', 'Gisele Consulta', 'pendente', 360.57, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7991', 'Hugo Consulta', 'cancelado', 409.91, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-3120cc8c4b');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-9681', 'Ana Paciente', 'pendente', 476.81, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9157', 'Bruno Paciente', 'pendente', 421.57, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-5097', 'Carla Paciente', 'pendente', 270.97, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-8095', 'Diego Paciente', 'cancelado', 440.95, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-2381', 'Elena Paciente', 'pendente', 463.81, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'elena.paciente5@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-9086', 'Fábio Paciente', 'concluido', 30.86, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-3070', 'Gisele Paciente', 'concluido', 40.7, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5174', 'Hugo Paciente', 'concluido', 381.74, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-3120cc8c4b', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-8367', 'Ana Medico', 'cancelado', 453.67, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7780', 'Bruno Medico', 'ativo', 187.8, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-7797', 'Carla Medico', 'pendente', 207.97, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-2959', 'Diego Medico', 'cancelado', 299.59, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-8835', 'Elena Medico', 'cancelado', 208.35, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-3115', 'Fábio Medico', 'cancelado', 11.15, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-5949', 'Gisele Medico', 'pendente', 499.49, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-9487', 'Hugo Medico', 'cancelado', 504.87, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-3120cc8c4b');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2928', 'Ana Horario', 'ativo', 79.28, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-4290', 'Bruno Horario', 'concluido', 422.9, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-8720', 'Carla Horario', 'ativo', 57.2, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7939', 'Diego Horario', 'cancelado', 19.39, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-9785', 'Elena Horario', 'pendente', 197.85, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-8048', 'Fábio Horario', 'ativo', 250.48, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-2388', 'Gisele Horario', 'ativo', 163.88, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-2629', 'Hugo Horario', 'pendente', 386.29, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-3120cc8c4b');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-5946', 'Ana Especialidade', 'concluido', 209.46, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-5918', 'Bruno Especialidade', 'concluido', 469.18, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6532', 'Carla Especialidade', 'ativo', 355.32, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-2227', 'Diego Especialidade', 'cancelado', 482.27, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-9421', 'Elena Especialidade', 'pendente', 54.21, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-7578', 'Fábio Especialidade', 'concluido', 175.78, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-3139', 'Gisele Especialidade', 'cancelado', 501.39, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-3237', 'Hugo Especialidade', 'pendente', 202.37, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-3120cc8c4b');
