-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c9186ee30a
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-5689', 'Ana Aluno', 'pendente', 296.89, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-2364', 'Bruno Aluno', 'ativo', 233.64, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'bruno.aluno2@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-4145', 'Carla Aluno', 'pendente', 461.45, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'carla.aluno3@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-7997', 'Diego Aluno', 'pendente', 219.97, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'diego.aluno4@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-9573', 'Elena Aluno', 'pendente', 335.73, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'elena.aluno5@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-1071', 'Fábio Aluno', 'cancelado', 480.71, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'fábio.aluno6@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-4358', 'Gisele Aluno', 'concluido', 333.58, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'gisele.aluno7@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-8683', 'Hugo Aluno', 'cancelado', 326.83, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-c9186ee30a', 'hugo.aluno8@exemplo.local', 'usuario');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-4410', 'Ana Curso', 'concluido', 494.1, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-3994', 'Bruno Curso', 'concluido', 129.94, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-6385', 'Carla Curso', 'pendente', 393.85, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-7998', 'Diego Curso', 'concluido', 199.98, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-7191', 'Elena Curso', 'cancelado', 431.91, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-6345', 'Fábio Curso', 'pendente', 13.45, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-6450', 'Gisele Curso', 'concluido', 234.5, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-2885', 'Hugo Curso', 'pendente', 98.85, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-c9186ee30a');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-7261', 'Ana Matricula', 'pendente', 392.61, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-9725', 'Bruno Matricula', 'pendente', 347.25, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-7997', 'Carla Matricula', 'pendente', 269.97, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-9804', 'Diego Matricula', 'ativo', 118.04, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-6385', 'Elena Matricula', 'pendente', 93.85, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-4104', 'Fábio Matricula', 'ativo', 421.04, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-9642', 'Gisele Matricula', 'concluido', 366.42, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-3491', 'Hugo Matricula', 'cancelado', 224.91, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-c9186ee30a');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-3957', 'Ana Avaliacao', 'pendente', 269.57, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-5963', 'Bruno Avaliacao', 'cancelado', 19.63, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-4130', 'Carla Avaliacao', 'concluido', 301.3, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-3198', 'Diego Avaliacao', 'concluido', 201.98, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-9265', 'Elena Avaliacao', 'pendente', 392.65, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-9195', 'Fábio Avaliacao', 'cancelado', 421.95, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-5868', 'Gisele Avaliacao', 'ativo', 88.68, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-c9186ee30a');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-5593', 'Hugo Avaliacao', 'pendente', 125.93, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-c9186ee30a');
