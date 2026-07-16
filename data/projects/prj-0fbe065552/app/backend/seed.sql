-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0fbe065552
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-6094', 'Ana Consulta', 'concluido', 390.94, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-3073', 'Bruno Consulta', 'pendente', 80.73, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-5309', 'Carla Consulta', 'pendente', 503.09, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-9593', 'Diego Consulta', 'pendente', 235.93, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-9867', 'Elena Consulta', 'cancelado', 378.67, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-5229', 'Fábio Consulta', 'pendente', 492.29, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-6399', 'Gisele Consulta', 'cancelado', 433.99, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-5054', 'Hugo Consulta', 'concluido', 360.54, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-0fbe065552');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-7384', 'Ana Paciente', 'ativo', 363.84, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-0fbe065552', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-8628', 'Bruno Paciente', 'ativo', 436.28, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-0fbe065552', 'bruno.paciente2@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-5736', 'Carla Paciente', 'ativo', 387.36, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-0fbe065552', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-5788', 'Diego Paciente', 'ativo', 307.88, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-0fbe065552', 'diego.paciente4@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-6434', 'Elena Paciente', 'concluido', 374.34, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-0fbe065552', 'elena.paciente5@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-1281', 'Fábio Paciente', 'pendente', 242.81, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-0fbe065552', 'fábio.paciente6@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2748', 'Gisele Paciente', 'ativo', 327.48, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-0fbe065552', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5185', 'Hugo Paciente', 'pendente', 281.85, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-0fbe065552', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-8683', 'Ana Medico', 'cancelado', 316.83, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-7914', 'Bruno Medico', 'concluido', 89.14, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-8512', 'Carla Medico', 'ativo', 45.12, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-9045', 'Diego Medico', 'pendente', 410.45, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-2832', 'Elena Medico', 'ativo', 478.32, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-7337', 'Fábio Medico', 'pendente', 503.37, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4950', 'Gisele Medico', 'concluido', 139.5, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-1044', 'Hugo Medico', 'ativo', 400.44, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-0fbe065552');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-4834', 'Ana Horario', 'concluido', 378.34, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-2547', 'Bruno Horario', 'cancelado', 185.47, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-5920', 'Carla Horario', 'ativo', 149.2, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-5741', 'Diego Horario', 'pendente', 497.41, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-5165', 'Elena Horario', 'pendente', 391.65, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-9998', 'Fábio Horario', 'concluido', 179.98, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-5484', 'Gisele Horario', 'ativo', 344.84, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-3885', 'Hugo Horario', 'pendente', 68.85, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-0fbe065552');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-9468', 'Ana Especialidade', 'ativo', 14.68, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-1571', 'Bruno Especialidade', 'cancelado', 215.71, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-6699', 'Carla Especialidade', 'cancelado', 496.99, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-4680', 'Diego Especialidade', 'ativo', 76.8, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-1644', 'Elena Especialidade', 'ativo', 166.44, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-6882', 'Fábio Especialidade', 'concluido', 298.82, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-5229', 'Gisele Especialidade', 'pendente', 442.29, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-0fbe065552');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-9489', 'Hugo Especialidade', 'pendente', 254.89, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-0fbe065552');
