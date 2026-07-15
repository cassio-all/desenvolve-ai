-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d344a4c23e
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-5400', 'Ana Aluno', 'ativo', 174.0, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'ana.aluno1@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-5977', 'Bruno Aluno', 'pendente', 149.77, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'bruno.aluno2@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-5628', 'Carla Aluno', 'ativo', 486.28, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'carla.aluno3@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-6582', 'Diego Aluno', 'concluido', 335.82, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'diego.aluno4@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-5789', 'Elena Aluno', 'pendente', 97.89, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'elena.aluno5@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-8557', 'Fábio Aluno', 'pendente', 255.57, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'fábio.aluno6@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-2721', 'Gisele Aluno', 'pendente', 87.21, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'gisele.aluno7@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-3503', 'Hugo Aluno', 'cancelado', 475.03, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-d344a4c23e', 'hugo.aluno8@exemplo.local', 'usuario');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-3745', 'Ana Curso', 'pendente', 197.45, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-1779', 'Bruno Curso', 'cancelado', 247.79, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-3651', 'Carla Curso', 'cancelado', 406.51, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-3529', 'Diego Curso', 'pendente', 25.29, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-2137', 'Elena Curso', 'pendente', 81.37, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-3396', 'Fábio Curso', 'ativo', 173.96, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-2620', 'Gisele Curso', 'ativo', 506.2, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-1306', 'Hugo Curso', 'concluido', 363.06, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-d344a4c23e');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-1195', 'Ana Matricula', 'cancelado', 61.95, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-6833', 'Bruno Matricula', 'pendente', 358.33, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-6969', 'Carla Matricula', 'pendente', 219.69, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-9513', 'Diego Matricula', 'pendente', 175.13, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-9156', 'Elena Matricula', 'ativo', 111.56, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-2342', 'Fábio Matricula', 'concluido', 313.42, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-6226', 'Gisele Matricula', 'concluido', 222.26, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-6357', 'Hugo Matricula', 'pendente', 303.57, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-d344a4c23e');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-4016', 'Ana Avaliacao', 'ativo', 10.16, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-8169', 'Bruno Avaliacao', 'pendente', 371.69, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-6903', 'Carla Avaliacao', 'cancelado', 429.03, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-6402', 'Diego Avaliacao', 'concluido', 404.02, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-7535', 'Elena Avaliacao', 'cancelado', 85.35, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-5922', 'Fábio Avaliacao', 'concluido', 79.22, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-4451', 'Gisele Avaliacao', 'cancelado', 94.51, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-d344a4c23e');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-6396', 'Hugo Avaliacao', 'ativo', 13.96, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-d344a4c23e');
