-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bc4adbe5d9
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-8899', 'Ana Consulta', 'cancelado', 118.99, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-5432', 'Bruno Consulta', 'ativo', 114.32, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-8923', 'Carla Consulta', 'cancelado', 229.23, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-7793', 'Diego Consulta', 'pendente', 117.93, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6312', 'Elena Consulta', 'ativo', 203.12, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-2420', 'Fábio Consulta', 'ativo', 344.2, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-2801', 'Gisele Consulta', 'pendente', 198.01, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-8021', 'Hugo Consulta', 'pendente', 50.21, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-4382', 'Ana Paciente', 'concluido', 213.82, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'ana.paciente1@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-7014', 'Bruno Paciente', 'concluido', 440.14, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-4489', 'Carla Paciente', 'pendente', 494.89, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'carla.paciente3@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1196', 'Diego Paciente', 'ativo', 391.96, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4234', 'Elena Paciente', 'concluido', 132.34, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'elena.paciente5@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-6062', 'Fábio Paciente', 'concluido', 400.62, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2694', 'Gisele Paciente', 'concluido', 186.94, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-9178', 'Hugo Paciente', 'concluido', 191.78, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-bc4adbe5d9', 'hugo.paciente8@exemplo.local', 'gestor');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6040', 'Ana Medico', 'ativo', 280.4, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-4242', 'Bruno Medico', 'concluido', 202.42, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-4778', 'Carla Medico', 'concluido', 77.78, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7336', 'Diego Medico', 'ativo', 473.36, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-6375', 'Elena Medico', 'cancelado', 43.75, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-2104', 'Fábio Medico', 'ativo', 191.04, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-3480', 'Gisele Medico', 'ativo', 144.8, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-4400', 'Hugo Medico', 'ativo', 344.0, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-5829', 'Ana Horario', 'pendente', 508.29, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-2804', 'Bruno Horario', 'ativo', 128.04, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-3763', 'Carla Horario', 'cancelado', 307.63, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7304', 'Diego Horario', 'ativo', 153.04, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-9721', 'Elena Horario', 'pendente', 217.21, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-3504', 'Fábio Horario', 'ativo', 285.04, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5194', 'Gisele Horario', 'concluido', 401.94, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-9181', 'Hugo Horario', 'pendente', 111.81, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-1510', 'Ana Especialidade', 'concluido', 275.1, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-6900', 'Bruno Especialidade', 'ativo', 159.0, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-2607', 'Carla Especialidade', 'cancelado', 446.07, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-6963', 'Diego Especialidade', 'cancelado', 239.63, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-5915', 'Elena Especialidade', 'cancelado', 349.15, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-7710', 'Fábio Especialidade', 'concluido', 297.1, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-9559', 'Gisele Especialidade', 'cancelado', 185.59, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-8918', 'Hugo Especialidade', 'concluido', 229.18, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-bc4adbe5d9');
