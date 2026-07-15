-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1aff4eeace
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-8261', 'Ana Aluno', 'pendente', 22.61, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-6361', 'Bruno Aluno', 'pendente', 213.61, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'bruno.aluno2@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-6987', 'Carla Aluno', 'cancelado', 299.87, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'carla.aluno3@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-5385', 'Diego Aluno', 'pendente', 103.85, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'diego.aluno4@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-7813', 'Elena Aluno', 'pendente', 178.13, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'elena.aluno5@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-6016', 'Fábio Aluno', 'ativo', 120.16, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'fábio.aluno6@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-2935', 'Gisele Aluno', 'cancelado', 239.35, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'gisele.aluno7@exemplo.local', 'usuario');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-8875', 'Hugo Aluno', 'cancelado', 368.75, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-1aff4eeace', 'hugo.aluno8@exemplo.local', 'usuario');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-4535', 'Ana Curso', 'cancelado', 475.35, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-3693', 'Bruno Curso', 'pendente', 316.93, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-1455', 'Carla Curso', 'cancelado', 254.55, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-1097', 'Diego Curso', 'pendente', 360.97, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-1148', 'Elena Curso', 'ativo', 451.48, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-4648', 'Fábio Curso', 'ativo', 86.48, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-9192', 'Gisele Curso', 'ativo', 401.92, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-2196', 'Hugo Curso', 'ativo', 91.96, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-1aff4eeace');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-2134', 'Ana Matricula', 'concluido', 281.34, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-9241', 'Bruno Matricula', 'pendente', 342.41, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-7626', 'Carla Matricula', 'concluido', 436.26, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-9621', 'Diego Matricula', 'pendente', 496.21, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-2161', 'Elena Matricula', 'pendente', 291.61, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-8797', 'Fábio Matricula', 'pendente', 167.97, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-4963', 'Gisele Matricula', 'cancelado', 149.63, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-2219', 'Hugo Matricula', 'cancelado', 42.19, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-1aff4eeace');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-1246', 'Ana Avaliacao', 'concluido', 82.46, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-9803', 'Bruno Avaliacao', 'cancelado', 438.03, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-5108', 'Carla Avaliacao', 'ativo', 471.08, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-4209', 'Diego Avaliacao', 'pendente', 292.09, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-8573', 'Elena Avaliacao', 'pendente', 285.73, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-2843', 'Fábio Avaliacao', 'cancelado', 88.43, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-9837', 'Gisele Avaliacao', 'pendente', 98.37, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-1aff4eeace');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-4017', 'Hugo Avaliacao', 'pendente', 20.17, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-1aff4eeace');
