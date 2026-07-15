-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2ab504d101
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-5192', 'Ana Aluno', 'ativo', 251.92, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-2ab504d101', 'ana.aluno1@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-9504', 'Bruno Aluno', 'ativo', 435.04, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-2ab504d101', 'bruno.aluno2@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-5089', 'Carla Aluno', 'pendente', 220.89, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-2ab504d101', 'carla.aluno3@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-5260', 'Diego Aluno', 'ativo', 132.6, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-2ab504d101', 'diego.aluno4@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-7968', 'Elena Aluno', 'ativo', 49.68, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-2ab504d101', 'elena.aluno5@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-6054', 'Fábio Aluno', 'concluido', 440.54, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-2ab504d101', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-9797', 'Gisele Aluno', 'pendente', 457.97, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-2ab504d101', 'gisele.aluno7@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-5081', 'Hugo Aluno', 'pendente', 470.81, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-2ab504d101', 'hugo.aluno8@exemplo.local', 'operador');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-6321', 'Ana Curso', 'pendente', 73.21, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-7908', 'Bruno Curso', 'ativo', 119.08, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-4925', 'Carla Curso', 'pendente', 459.25, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-9016', 'Diego Curso', 'ativo', 110.16, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-6765', 'Elena Curso', 'pendente', 137.65, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-6843', 'Fábio Curso', 'cancelado', 288.43, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-9029', 'Gisele Curso', 'pendente', 300.29, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-5284', 'Hugo Curso', 'ativo', 302.84, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-2ab504d101');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-6436', 'Ana Matricula', 'ativo', 484.36, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-6147', 'Bruno Matricula', 'cancelado', 101.47, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-5779', 'Carla Matricula', 'cancelado', 137.79, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-9623', 'Diego Matricula', 'cancelado', 376.23, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-3937', 'Elena Matricula', 'pendente', 329.37, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-2242', 'Fábio Matricula', 'concluido', 452.42, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-9851', 'Gisele Matricula', 'cancelado', 268.51, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-7023', 'Hugo Matricula', 'cancelado', 120.23, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-2ab504d101');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-2931', 'Ana Avaliacao', 'cancelado', 149.31, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-6985', 'Bruno Avaliacao', 'pendente', 439.85, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-1226', 'Carla Avaliacao', 'concluido', 302.26, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-9163', 'Diego Avaliacao', 'cancelado', 141.63, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-2368', 'Elena Avaliacao', 'ativo', 263.68, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-3833', 'Fábio Avaliacao', 'pendente', 478.33, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-3001', 'Gisele Avaliacao', 'pendente', 460.01, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-2ab504d101');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-5042', 'Hugo Avaliacao', 'concluido', 330.42, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-2ab504d101');
