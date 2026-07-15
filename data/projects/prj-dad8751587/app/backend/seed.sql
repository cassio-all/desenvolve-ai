-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dad8751587
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3529', 'Ana Consulta', 'pendente', 65.29, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-4460', 'Bruno Consulta', 'ativo', 314.6, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-8792', 'Carla Consulta', 'ativo', 27.92, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-8760', 'Diego Consulta', 'ativo', 257.6, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-4825', 'Elena Consulta', 'pendente', 308.25, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-3258', 'Fábio Consulta', 'concluido', 152.58, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-4918', 'Gisele Consulta', 'concluido', 69.18, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-9825', 'Hugo Consulta', 'pendente', 208.25, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-dad8751587');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-6237', 'Ana Paciente', 'pendente', 392.37, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-dad8751587', 'ana.paciente1@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-7718', 'Bruno Paciente', 'concluido', 107.18, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-dad8751587', 'bruno.paciente2@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-5478', 'Carla Paciente', 'concluido', 404.78, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-dad8751587', 'carla.paciente3@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-9062', 'Diego Paciente', 'concluido', 370.62, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-dad8751587', 'diego.paciente4@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4384', 'Elena Paciente', 'ativo', 63.84, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-dad8751587', 'elena.paciente5@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-7254', 'Fábio Paciente', 'concluido', 352.54, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-dad8751587', 'fábio.paciente6@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2238', 'Gisele Paciente', 'concluido', 432.38, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-dad8751587', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-7768', 'Hugo Paciente', 'ativo', 357.68, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-dad8751587', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-6454', 'Ana Medico', 'concluido', 14.54, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-5815', 'Bruno Medico', 'cancelado', 78.15, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-2043', 'Carla Medico', 'cancelado', 370.43, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-9513', 'Diego Medico', 'pendente', 485.13, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-6571', 'Elena Medico', 'cancelado', 265.71, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-7938', 'Fábio Medico', 'concluido', 449.38, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-2300', 'Gisele Medico', 'ativo', 483.0, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-6771', 'Hugo Medico', 'cancelado', 277.71, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-dad8751587');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-2350', 'Ana Horario', 'concluido', 263.5, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-2334', 'Bruno Horario', 'concluido', 443.34, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-7070', 'Carla Horario', 'concluido', 100.7, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-9254', 'Diego Horario', 'concluido', 132.54, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-6449', 'Elena Horario', 'pendente', 304.49, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-4228', 'Fábio Horario', 'ativo', 332.28, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-9335', 'Gisele Horario', 'cancelado', 333.35, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-2161', 'Hugo Horario', 'pendente', 341.61, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-dad8751587');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-7063', 'Ana Especialidade', 'cancelado', 440.63, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-1606', 'Bruno Especialidade', 'concluido', 126.06, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-1398', 'Carla Especialidade', 'concluido', 393.98, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-3766', 'Diego Especialidade', 'concluido', 27.66, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-5152', 'Elena Especialidade', 'ativo', 211.52, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-1846', 'Fábio Especialidade', 'concluido', 138.46, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-6477', 'Gisele Especialidade', 'pendente', 104.77, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-dad8751587');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-1298', 'Hugo Especialidade', 'concluido', 272.98, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-dad8751587');
