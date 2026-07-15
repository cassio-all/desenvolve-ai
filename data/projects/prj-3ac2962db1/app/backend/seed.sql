-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3ac2962db1
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-2385', 'Ana Aluno', 'pendente', 353.85, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-5179', 'Bruno Aluno', 'cancelado', 481.79, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'bruno.aluno2@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-8796', 'Carla Aluno', 'ativo', 217.96, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'carla.aluno3@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-8392', 'Diego Aluno', 'ativo', 343.92, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'diego.aluno4@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-2219', 'Elena Aluno', 'cancelado', 372.19, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'elena.aluno5@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-3662', 'Fábio Aluno', 'concluido', 166.62, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-7897', 'Gisele Aluno', 'pendente', 148.97, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'gisele.aluno7@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-9764', 'Hugo Aluno', 'ativo', 147.64, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-3ac2962db1', 'hugo.aluno8@exemplo.local', 'admin');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-3835', 'Ana Curso', 'cancelado', 408.35, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-1463', 'Bruno Curso', 'cancelado', 84.63, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-4395', 'Carla Curso', 'cancelado', 253.95, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-8471', 'Diego Curso', 'cancelado', 64.71, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-7589', 'Elena Curso', 'pendente', 185.89, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-7066', 'Fábio Curso', 'concluido', 190.66, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-3549', 'Gisele Curso', 'pendente', 165.49, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-7527', 'Hugo Curso', 'cancelado', 455.27, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-3ac2962db1');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-2842', 'Ana Matricula', 'concluido', 328.42, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-3637', 'Bruno Matricula', 'pendente', 296.37, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-1462', 'Carla Matricula', 'concluido', 404.62, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-4747', 'Diego Matricula', 'cancelado', 477.47, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-4403', 'Elena Matricula', 'cancelado', 244.03, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-3689', 'Fábio Matricula', 'pendente', 216.89, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-3176', 'Gisele Matricula', 'ativo', 281.76, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-9176', 'Hugo Matricula', 'ativo', 141.76, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-3ac2962db1');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-5699', 'Ana Avaliacao', 'cancelado', 286.99, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-4438', 'Bruno Avaliacao', 'concluido', 414.38, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-9853', 'Carla Avaliacao', 'pendente', 278.53, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-4811', 'Diego Avaliacao', 'cancelado', 338.11, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-3849', 'Elena Avaliacao', 'pendente', 78.49, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-7797', 'Fábio Avaliacao', 'pendente', 367.97, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-7604', 'Gisele Avaliacao', 'ativo', 136.04, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-3ac2962db1');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-2651', 'Hugo Avaliacao', 'cancelado', 456.51, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-3ac2962db1');
