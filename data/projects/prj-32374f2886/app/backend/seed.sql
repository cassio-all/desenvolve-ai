-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-32374f2886
-- synthetic=true

-- seed sintético: consulta
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CON-4867', 'Ana Consulta', 'cancelado', 248.67, 'Registro sintético de consulta #1 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CON-8827', 'Bruno Consulta', 'cancelado', 438.27, 'Registro sintético de consulta #2 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CON-8854', 'Carla Consulta', 'concluido', 248.54, 'Registro sintético de consulta #3 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CON-5373', 'Diego Consulta', 'pendente', 333.73, 'Registro sintético de consulta #4 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CON-7109', 'Elena Consulta', 'pendente', 21.09, 'Registro sintético de consulta #5 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CON-2208', 'Fábio Consulta', 'ativo', 72.08, 'Registro sintético de consulta #6 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CON-3900', 'Gisele Consulta', 'ativo', 409.0, 'Registro sintético de consulta #7 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO consulta (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CON-7652', 'Hugo Consulta', 'ativo', 446.52, 'Registro sintético de consulta #8 (fábrica)', 'synthetic', 'prj-32374f2886');

-- seed sintético: paciente
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'PAC-1636', 'Ana Paciente', 'ativo', 456.36, 'Registro sintético de paciente #1 (fábrica)', 'synthetic', 'prj-32374f2886', 'ana.paciente1@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'PAC-9477', 'Bruno Paciente', 'pendente', 494.77, 'Registro sintético de paciente #2 (fábrica)', 'synthetic', 'prj-32374f2886', 'bruno.paciente2@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'PAC-2227', 'Carla Paciente', 'cancelado', 452.27, 'Registro sintético de paciente #3 (fábrica)', 'synthetic', 'prj-32374f2886', 'carla.paciente3@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'PAC-1001', 'Diego Paciente', 'pendente', 490.01, 'Registro sintético de paciente #4 (fábrica)', 'synthetic', 'prj-32374f2886', 'diego.paciente4@exemplo.local', 'operador');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'PAC-7571', 'Elena Paciente', 'cancelado', 15.71, 'Registro sintético de paciente #5 (fábrica)', 'synthetic', 'prj-32374f2886', 'elena.paciente5@exemplo.local', 'usuario');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'PAC-3516', 'Fábio Paciente', 'ativo', 175.16, 'Registro sintético de paciente #6 (fábrica)', 'synthetic', 'prj-32374f2886', 'fábio.paciente6@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'PAC-2852', 'Gisele Paciente', 'ativo', 208.52, 'Registro sintético de paciente #7 (fábrica)', 'synthetic', 'prj-32374f2886', 'gisele.paciente7@exemplo.local', 'admin');
INSERT INTO paciente (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'PAC-5341', 'Hugo Paciente', 'pendente', 163.41, 'Registro sintético de paciente #8 (fábrica)', 'synthetic', 'prj-32374f2886', 'hugo.paciente8@exemplo.local', 'operador');

-- seed sintético: medico
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MED-8801', 'Ana Medico', 'pendente', 508.01, 'Registro sintético de medico #1 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MED-5667', 'Bruno Medico', 'cancelado', 276.67, 'Registro sintético de medico #2 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MED-2292', 'Carla Medico', 'ativo', 12.92, 'Registro sintético de medico #3 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MED-7026', 'Diego Medico', 'concluido', 370.26, 'Registro sintético de medico #4 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MED-2037', 'Elena Medico', 'pendente', 180.37, 'Registro sintético de medico #5 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MED-2313', 'Fábio Medico', 'pendente', 33.13, 'Registro sintético de medico #6 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MED-4285', 'Gisele Medico', 'pendente', 432.85, 'Registro sintético de medico #7 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO medico (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MED-7159', 'Hugo Medico', 'cancelado', 331.59, 'Registro sintético de medico #8 (fábrica)', 'synthetic', 'prj-32374f2886');

-- seed sintético: horario
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'HOR-4605', 'Ana Horario', 'pendente', 136.05, 'Registro sintético de horario #1 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'HOR-9923', 'Bruno Horario', 'cancelado', 219.23, 'Registro sintético de horario #2 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'HOR-1540', 'Carla Horario', 'ativo', 495.4, 'Registro sintético de horario #3 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'HOR-3696', 'Diego Horario', 'ativo', 326.96, 'Registro sintético de horario #4 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'HOR-3521', 'Elena Horario', 'pendente', 195.21, 'Registro sintético de horario #5 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'HOR-7185', 'Fábio Horario', 'pendente', 211.85, 'Registro sintético de horario #6 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'HOR-6012', 'Gisele Horario', 'ativo', 60.12, 'Registro sintético de horario #7 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO horario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'HOR-2714', 'Hugo Horario', 'concluido', 487.14, 'Registro sintético de horario #8 (fábrica)', 'synthetic', 'prj-32374f2886');

-- seed sintético: especialidade
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ESP-8954', 'Ana Especialidade', 'concluido', 329.54, 'Registro sintético de especialidade #1 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ESP-2989', 'Bruno Especialidade', 'pendente', 509.89, 'Registro sintético de especialidade #2 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ESP-7383', 'Carla Especialidade', 'cancelado', 473.83, 'Registro sintético de especialidade #3 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ESP-8125', 'Diego Especialidade', 'pendente', 431.25, 'Registro sintético de especialidade #4 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ESP-4108', 'Elena Especialidade', 'ativo', 381.08, 'Registro sintético de especialidade #5 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ESP-6235', 'Fábio Especialidade', 'cancelado', 232.35, 'Registro sintético de especialidade #6 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ESP-3323', 'Gisele Especialidade', 'cancelado', 493.23, 'Registro sintético de especialidade #7 (fábrica)', 'synthetic', 'prj-32374f2886');
INSERT INTO especialidade (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ESP-1111', 'Hugo Especialidade', 'cancelado', 161.11, 'Registro sintético de especialidade #8 (fábrica)', 'synthetic', 'prj-32374f2886');
