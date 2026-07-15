-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0e1c0e90e2
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-8535', 'Ana Consulta', 'cancelado', 255.35, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-2090', 'Bruno Consulta', 'concluido', 130.9, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-9673', 'Carla Consulta', 'pendente', 156.73, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-1815', 'Diego Consulta', 'cancelado', 458.15, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-5189', 'Elena Consulta', 'pendente', 71.89, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-9444', 'Fábio Consulta', 'ativo', 204.44, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-9462', 'Gisele Consulta', 'concluido', 194.62, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7397', 'Hugo Consulta', 'pendente', 233.97, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-5642', 'Ana Paciente', 'concluido', 96.42, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9722', 'Bruno Paciente', 'concluido', 247.22, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-1837', 'Carla Paciente', 'pendente', 108.37, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-5073', 'Diego Paciente', 'pendente', 360.73, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'diego.paciente4@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4023', 'Elena Paciente', 'cancelado', 100.23, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-6963', 'Fábio Paciente', 'cancelado', 219.63, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'fábio.paciente6@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-3582', 'Gisele Paciente', 'concluido', 165.82, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-9181', 'Hugo Paciente', 'pendente', 401.81, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-0e1c0e90e2', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-1237', 'Ana Medico', 'pendente', 262.37, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-9598', 'Bruno Medico', 'concluido', 275.98, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-3418', 'Carla Medico', 'concluido', 174.18, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7350', 'Diego Medico', 'concluido', 383.5, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-6628', 'Elena Medico', 'ativo', 466.28, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-6529', 'Fábio Medico', 'pendente', 245.29, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-8862', 'Gisele Medico', 'concluido', 488.62, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-6044', 'Hugo Medico', 'ativo', 110.44, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-6668', 'Ana Horario', 'ativo', 96.68, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-3138', 'Bruno Horario', 'concluido', 501.38, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-3255', 'Carla Horario', 'cancelado', 502.55, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6729', 'Diego Horario', 'pendente', 17.29, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-6926', 'Elena Horario', 'concluido', 79.26, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9683', 'Fábio Horario', 'cancelado', 436.83, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-9773', 'Gisele Horario', 'pendente', 207.73, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-3645', 'Hugo Horario', 'pendente', 406.45, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-1425', 'Ana Especialidade', 'pendente', 164.25, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-9994', 'Bruno Especialidade', 'concluido', 429.94, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-5108', 'Carla Especialidade', 'ativo', 321.08, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-2470', 'Diego Especialidade', 'concluido', 84.7, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-2664', 'Elena Especialidade', 'ativo', 496.64, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8825', 'Fábio Especialidade', 'pendente', 108.25, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-4899', 'Gisele Especialidade', 'cancelado', 458.99, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-5845', 'Hugo Especialidade', 'pendente', 48.45, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-0e1c0e90e2');
