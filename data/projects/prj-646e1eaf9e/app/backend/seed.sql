-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-646e1eaf9e
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-3792', 'Ana Consulta', 'ativo', 347.92, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-8722', 'Bruno Consulta', 'concluido', 327.22, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-6847', 'Carla Consulta', 'cancelado', 488.47, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-9373', 'Diego Consulta', 'pendente', 223.73, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-6036', 'Elena Consulta', 'ativo', 480.36, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-5846', 'Fábio Consulta', 'concluido', 28.46, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-6475', 'Gisele Consulta', 'cancelado', 174.75, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-9939', 'Hugo Consulta', 'cancelado', 479.39, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-646e1eaf9e');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-4219', 'Ana Paciente', 'cancelado', 212.19, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'ana.paciente1@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-5933', 'Bruno Paciente', 'pendente', 189.33, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-5064', 'Carla Paciente', 'ativo', 100.64, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'carla.paciente3@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-2319', 'Diego Paciente', 'cancelado', 33.19, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'diego.paciente4@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-4674', 'Elena Paciente', 'concluido', 216.74, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'elena.paciente5@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-3688', 'Fábio Paciente', 'ativo', 196.88, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-9690', 'Gisele Paciente', 'concluido', 456.9, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'gisele.paciente7@exemplo.local', 'gestor');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-8456', 'Hugo Paciente', 'ativo', 394.56, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-646e1eaf9e', 'hugo.paciente8@exemplo.local', 'admin');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-3969', 'Ana Medico', 'pendente', 449.69, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-2696', 'Bruno Medico', 'ativo', 96.96, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-3076', 'Carla Medico', 'ativo', 290.76, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-4656', 'Diego Medico', 'ativo', 406.56, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-7927', 'Elena Medico', 'cancelado', 299.27, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-5116', 'Fábio Medico', 'ativo', 161.16, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-6976', 'Gisele Medico', 'ativo', 219.76, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-8679', 'Hugo Medico', 'cancelado', 406.79, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-646e1eaf9e');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-9524', 'Ana Horario', 'ativo', 235.24, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-6243', 'Bruno Horario', 'cancelado', 382.43, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-2185', 'Carla Horario', 'pendente', 271.85, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-6986', 'Diego Horario', 'concluido', 189.86, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3723', 'Elena Horario', 'cancelado', 407.23, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-2581', 'Fábio Horario', 'pendente', 465.81, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-2082', 'Gisele Horario', 'concluido', 10.82, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-6158', 'Hugo Horario', 'concluido', 151.58, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-646e1eaf9e');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-1835', 'Ana Especialidade', 'cancelado', 208.35, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-7053', 'Bruno Especialidade', 'pendente', 450.53, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-1739', 'Carla Especialidade', 'cancelado', 67.39, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-5595', 'Diego Especialidade', 'cancelado', 415.95, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-8265', 'Elena Especialidade', 'pendente', 452.65, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-8362', 'Fábio Especialidade', 'concluido', 23.62, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-1212', 'Gisele Especialidade', 'ativo', 82.12, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-8035', 'Hugo Especialidade', 'cancelado', 370.35, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-646e1eaf9e');
