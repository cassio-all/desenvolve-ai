-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d6fed7b566
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-7329', 'Ana Aluno', 'pendente', 183.29, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-2802', 'Bruno Aluno', 'concluido', 318.02, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'bruno.aluno2@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-3652', 'Carla Aluno', 'ativo', 16.52, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'carla.aluno3@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-5567', 'Diego Aluno', 'cancelado', 445.67, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'diego.aluno4@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-1433', 'Elena Aluno', 'pendente', 404.33, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'elena.aluno5@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-9585', 'Fábio Aluno', 'pendente', 465.85, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'fábio.aluno6@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-1234', 'Gisele Aluno', 'concluido', 442.34, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'gisele.aluno7@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-2330', 'Hugo Aluno', 'concluido', 443.3, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-d6fed7b566', 'hugo.aluno8@exemplo.local', 'gestor');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-4274', 'Ana Curso', 'concluido', 442.74, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-2337', 'Bruno Curso', 'pendente', 163.37, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-9285', 'Carla Curso', 'pendente', 392.85, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-8697', 'Diego Curso', 'pendente', 346.97, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-4351', 'Elena Curso', 'cancelado', 313.51, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-5785', 'Fábio Curso', 'pendente', 427.85, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-5546', 'Gisele Curso', 'concluido', 35.46, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-2197', 'Hugo Curso', 'pendente', 31.97, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-d6fed7b566');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-3250', 'Ana Matricula', 'concluido', 262.5, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-7891', 'Bruno Matricula', 'cancelado', 108.91, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-7100', 'Carla Matricula', 'ativo', 451.0, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-7114', 'Diego Matricula', 'concluido', 71.14, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-2672', 'Elena Matricula', 'ativo', 446.72, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-6278', 'Fábio Matricula', 'concluido', 92.78, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-3477', 'Gisele Matricula', 'pendente', 474.77, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-5107', 'Hugo Matricula', 'cancelado', 491.07, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-d6fed7b566');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-1223', 'Ana Avaliacao', 'cancelado', 62.23, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-4346', 'Bruno Avaliacao', 'concluido', 433.46, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-1063', 'Carla Avaliacao', 'cancelado', 410.63, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-8861', 'Diego Avaliacao', 'pendente', 388.61, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-1964', 'Elena Avaliacao', 'ativo', 239.64, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-5603', 'Fábio Avaliacao', 'cancelado', 26.03, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-4143', 'Gisele Avaliacao', 'cancelado', 271.43, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-d6fed7b566');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-7198', 'Hugo Avaliacao', 'concluido', 471.98, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-d6fed7b566');
