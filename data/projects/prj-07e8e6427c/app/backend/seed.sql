-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-07e8e6427c
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-2297', 'Ana Aluno', 'pendente', 182.97, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-5857', 'Bruno Aluno', 'pendente', 218.57, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'bruno.aluno2@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-8384', 'Carla Aluno', 'ativo', 43.84, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'carla.aluno3@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-4104', 'Diego Aluno', 'ativo', 311.04, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'diego.aluno4@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-8954', 'Elena Aluno', 'concluido', 479.54, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'elena.aluno5@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-4142', 'Fábio Aluno', 'concluido', 441.42, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-2686', 'Gisele Aluno', 'concluido', 256.86, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'gisele.aluno7@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-6189', 'Hugo Aluno', 'pendente', 411.89, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-07e8e6427c', 'hugo.aluno8@exemplo.local', 'operador');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-1345', 'Ana Curso', 'pendente', 93.45, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-9482', 'Bruno Curso', 'concluido', 294.82, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-3966', 'Carla Curso', 'concluido', 209.66, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-1251', 'Diego Curso', 'cancelado', 252.51, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-4437', 'Elena Curso', 'pendente', 264.37, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-7804', 'Fábio Curso', 'ativo', 418.04, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-8291', 'Gisele Curso', 'cancelado', 192.91, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-5380', 'Hugo Curso', 'ativo', 433.8, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-07e8e6427c');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-6104', 'Ana Matricula', 'ativo', 261.04, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-9069', 'Bruno Matricula', 'pendente', 310.69, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-8071', 'Carla Matricula', 'cancelado', 420.71, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-4909', 'Diego Matricula', 'pendente', 219.09, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-6840', 'Elena Matricula', 'ativo', 218.4, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-3602', 'Fábio Matricula', 'concluido', 246.02, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-1260', 'Gisele Matricula', 'ativo', 452.6, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-4388', 'Hugo Matricula', 'ativo', 73.88, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-07e8e6427c');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-2321', 'Ana Avaliacao', 'pendente', 413.21, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-7594', 'Bruno Avaliacao', 'concluido', 45.94, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-7409', 'Carla Avaliacao', 'pendente', 424.09, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-8074', 'Diego Avaliacao', 'concluido', 470.74, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-3970', 'Elena Avaliacao', 'concluido', 49.7, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-7959', 'Fábio Avaliacao', 'cancelado', 199.59, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-1244', 'Gisele Avaliacao', 'ativo', 232.44, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-07e8e6427c');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-9534', 'Hugo Avaliacao', 'concluido', 165.34, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-07e8e6427c');
