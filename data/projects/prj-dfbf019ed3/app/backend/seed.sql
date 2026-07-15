-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dfbf019ed3
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-5665', 'Ana Aluno', 'pendente', 466.65, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-6988', 'Bruno Aluno', 'ativo', 309.88, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'bruno.aluno2@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-3691', 'Carla Aluno', 'cancelado', 46.91, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'carla.aluno3@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-5195', 'Diego Aluno', 'cancelado', 251.95, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'diego.aluno4@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-1863', 'Elena Aluno', 'cancelado', 158.63, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'elena.aluno5@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-7278', 'Fábio Aluno', 'concluido', 502.78, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-2871', 'Gisele Aluno', 'cancelado', 158.71, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'gisele.aluno7@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-6087', 'Hugo Aluno', 'cancelado', 60.87, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-dfbf019ed3', 'hugo.aluno8@exemplo.local', 'usuario');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-5189', 'Ana Curso', 'pendente', 161.89, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-7525', 'Bruno Curso', 'pendente', 425.25, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-6344', 'Carla Curso', 'ativo', 493.44, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-3734', 'Diego Curso', 'concluido', 487.34, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-4343', 'Elena Curso', 'cancelado', 373.43, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-3782', 'Fábio Curso', 'concluido', 457.82, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-8800', 'Gisele Curso', 'ativo', 208.0, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-9099', 'Hugo Curso', 'cancelado', 440.99, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-dfbf019ed3');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-4978', 'Ana Matricula', 'concluido', 459.78, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-3966', 'Bruno Matricula', 'concluido', 149.66, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-9644', 'Carla Matricula', 'ativo', 366.44, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-3240', 'Diego Matricula', 'ativo', 102.4, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-4762', 'Elena Matricula', 'concluido', 427.62, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-7839', 'Fábio Matricula', 'cancelado', 438.39, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-5994', 'Gisele Matricula', 'concluido', 209.94, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-6459', 'Hugo Matricula', 'cancelado', 34.59, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-dfbf019ed3');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-9590', 'Ana Avaliacao', 'concluido', 465.9, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-7129', 'Bruno Avaliacao', 'pendente', 81.29, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-9963', 'Carla Avaliacao', 'cancelado', 359.63, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-8614', 'Diego Avaliacao', 'concluido', 316.14, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-2972', 'Elena Avaliacao', 'ativo', 49.72, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-7515', 'Fábio Avaliacao', 'cancelado', 435.15, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-6995', 'Gisele Avaliacao', 'cancelado', 59.95, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-9543', 'Hugo Avaliacao', 'cancelado', 285.43, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-dfbf019ed3');
