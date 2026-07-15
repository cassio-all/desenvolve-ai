-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-634afd673e
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-8468', 'Ana Aluno', 'ativo', 484.68, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-634afd673e', 'ana.aluno1@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-5454', 'Bruno Aluno', 'concluido', 284.54, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-634afd673e', 'bruno.aluno2@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-6447', 'Carla Aluno', 'cancelado', 144.47, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-634afd673e', 'carla.aluno3@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-6056', 'Diego Aluno', 'ativo', 340.56, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-634afd673e', 'diego.aluno4@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-5019', 'Elena Aluno', 'cancelado', 110.19, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-634afd673e', 'elena.aluno5@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-6474', 'Fábio Aluno', 'concluido', 74.74, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-634afd673e', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-9572', 'Gisele Aluno', 'ativo', 55.72, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-634afd673e', 'gisele.aluno7@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-9645', 'Hugo Aluno', 'pendente', 286.45, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-634afd673e', 'hugo.aluno8@exemplo.local', 'operador');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-3158', 'Ana Curso', 'concluido', 381.58, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-2340', 'Bruno Curso', 'ativo', 453.4, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-4607', 'Carla Curso', 'cancelado', 346.07, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-9713', 'Diego Curso', 'pendente', 117.13, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-9690', 'Elena Curso', 'concluido', 156.9, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-6253', 'Fábio Curso', 'pendente', 502.53, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-7425', 'Gisele Curso', 'pendente', 104.25, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-3273', 'Hugo Curso', 'pendente', 432.73, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-634afd673e');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-2848', 'Ana Matricula', 'ativo', 388.48, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-7598', 'Bruno Matricula', 'concluido', 365.98, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-2991', 'Carla Matricula', 'cancelado', 149.91, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-4606', 'Diego Matricula', 'concluido', 136.06, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-7980', 'Elena Matricula', 'ativo', 459.8, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-9953', 'Fábio Matricula', 'pendente', 239.53, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-2694', 'Gisele Matricula', 'concluido', 196.94, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-2182', 'Hugo Matricula', 'concluido', 171.82, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-634afd673e');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-7743', 'Ana Avaliacao', 'cancelado', 467.43, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-1315', 'Bruno Avaliacao', 'cancelado', 213.15, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-3106', 'Carla Avaliacao', 'concluido', 201.06, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-6792', 'Diego Avaliacao', 'ativo', 407.92, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-6908', 'Elena Avaliacao', 'ativo', 179.08, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-5540', 'Fábio Avaliacao', 'ativo', 255.4, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-1070', 'Gisele Avaliacao', 'concluido', 330.7, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-634afd673e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-6154', 'Hugo Avaliacao', 'concluido', 471.54, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-634afd673e');
