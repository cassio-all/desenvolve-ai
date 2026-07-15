-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-771193fa25
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-8441', 'Ana Consulta', 'pendente', 494.41, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-3181', 'Bruno Consulta', 'pendente', 451.81, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-4201', 'Carla Consulta', 'pendente', 362.01, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8047', 'Diego Consulta', 'cancelado', 470.47, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-8563', 'Elena Consulta', 'cancelado', 135.63, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-2365', 'Fábio Consulta', 'pendente', 293.65, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-2038', 'Gisele Consulta', 'concluido', 430.38, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-3490', 'Hugo Consulta', 'concluido', 124.9, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-771193fa25');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-8193', 'Ana Paciente', 'pendente', 311.93, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-771193fa25', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-6250', 'Bruno Paciente', 'concluido', 62.5, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-771193fa25', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-8155', 'Carla Paciente', 'cancelado', 191.55, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-771193fa25', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-6487', 'Diego Paciente', 'cancelado', 504.87, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-771193fa25', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-9128', 'Elena Paciente', 'ativo', 161.28, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-771193fa25', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-8888', 'Fábio Paciente', 'ativo', 358.88, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-771193fa25', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-3268', 'Gisele Paciente', 'ativo', 502.68, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-771193fa25', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-4663', 'Hugo Paciente', 'cancelado', 326.63, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-771193fa25', 'hugo.paciente8@exemplo.local', 'usuario');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-2760', 'Ana Medico', 'ativo', 107.6, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7816', 'Bruno Medico', 'ativo', 18.16, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-6755', 'Carla Medico', 'cancelado', 447.55, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-1563', 'Diego Medico', 'cancelado', 45.63, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-2983', 'Elena Medico', 'cancelado', 459.83, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-2976', 'Fábio Medico', 'ativo', 399.76, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-7696', 'Gisele Medico', 'ativo', 276.96, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-6070', 'Hugo Medico', 'concluido', 270.7, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-771193fa25');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-1250', 'Ana Horario', 'concluido', 362.5, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-1393', 'Bruno Horario', 'pendente', 73.93, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-3992', 'Carla Horario', 'ativo', 39.92, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-7975', 'Diego Horario', 'cancelado', 149.75, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-7498', 'Elena Horario', 'concluido', 334.98, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-2648', 'Fábio Horario', 'ativo', 116.48, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-4215', 'Gisele Horario', 'cancelado', 52.15, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-1148', 'Hugo Horario', 'ativo', 71.48, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-771193fa25');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-9379', 'Ana Especialidade', 'cancelado', 443.79, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-4215', 'Bruno Especialidade', 'cancelado', 312.15, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-9550', 'Carla Especialidade', 'concluido', 255.5, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-6227', 'Diego Especialidade', 'cancelado', 222.27, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-2609', 'Elena Especialidade', 'pendente', 506.09, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-1472', 'Fábio Especialidade', 'ativo', 244.72, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-5691', 'Gisele Especialidade', 'cancelado', 236.91, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-771193fa25');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-9033', 'Hugo Especialidade', 'pendente', 470.33, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-771193fa25');
