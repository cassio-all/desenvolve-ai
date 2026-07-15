-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8f22b31e42
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-3865', 'Ana Aluno', 'pendente', 378.65, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-3160', 'Bruno Aluno', 'ativo', 421.6, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'bruno.aluno2@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-1294', 'Carla Aluno', 'concluido', 262.94, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'carla.aluno3@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-8713', 'Diego Aluno', 'pendente', 297.13, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'diego.aluno4@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-2234', 'Elena Aluno', 'concluido', 412.34, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'elena.aluno5@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-5054', 'Fábio Aluno', 'concluido', 370.54, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-5509', 'Gisele Aluno', 'pendente', 245.09, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'gisele.aluno7@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-1335', 'Hugo Aluno', 'cancelado', 393.35, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-8f22b31e42', 'hugo.aluno8@exemplo.local', 'usuario');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-5327', 'Ana Curso', 'cancelado', 363.27, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-4232', 'Bruno Curso', 'ativo', 452.32, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-6352', 'Carla Curso', 'ativo', 223.52, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-5667', 'Diego Curso', 'cancelado', 426.67, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-7060', 'Elena Curso', 'ativo', 280.6, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-9281', 'Fábio Curso', 'pendente', 432.81, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-5700', 'Gisele Curso', 'ativo', 47.0, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-4708', 'Hugo Curso', 'ativo', 147.08, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-8f22b31e42');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-7056', 'Ana Matricula', 'ativo', 120.56, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-9460', 'Bruno Matricula', 'ativo', 404.6, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-5469', 'Carla Matricula', 'pendente', 354.69, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-9939', 'Diego Matricula', 'cancelado', 439.39, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-6621', 'Elena Matricula', 'pendente', 36.21, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-3257', 'Fábio Matricula', 'pendente', 452.57, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-8428', 'Gisele Matricula', 'ativo', 64.28, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-7461', 'Hugo Matricula', 'pendente', 274.61, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-8f22b31e42');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-1855', 'Ana Avaliacao', 'cancelado', 348.55, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-2314', 'Bruno Avaliacao', 'concluido', 423.14, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-1837', 'Carla Avaliacao', 'pendente', 148.37, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-4679', 'Diego Avaliacao', 'cancelado', 446.79, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-2701', 'Elena Avaliacao', 'pendente', 137.01, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-2202', 'Fábio Avaliacao', 'concluido', 72.02, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-9052', 'Gisele Avaliacao', 'ativo', 490.52, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-8f22b31e42');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-9615', 'Hugo Avaliacao', 'cancelado', 446.15, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-8f22b31e42');
