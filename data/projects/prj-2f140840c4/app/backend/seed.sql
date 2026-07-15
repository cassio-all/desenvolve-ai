-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2f140840c4
-- synthetic=true

-- seed sintético: aluno
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'ALU-8613', 'Ana Aluno', 'pendente', 186.13, 'Registro sintético de aluno #1 (fábrica)', 'synthetic', 'prj-2f140840c4', 'ana.aluno1@exemplo.local', 'operador');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'ALU-1442', 'Bruno Aluno', 'concluido', 254.42, 'Registro sintético de aluno #2 (fábrica)', 'synthetic', 'prj-2f140840c4', 'bruno.aluno2@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'ALU-9764', 'Carla Aluno', 'ativo', 207.64, 'Registro sintético de aluno #3 (fábrica)', 'synthetic', 'prj-2f140840c4', 'carla.aluno3@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'ALU-1326', 'Diego Aluno', 'concluido', 323.26, 'Registro sintético de aluno #4 (fábrica)', 'synthetic', 'prj-2f140840c4', 'diego.aluno4@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'ALU-6308', 'Elena Aluno', 'ativo', 433.08, 'Registro sintético de aluno #5 (fábrica)', 'synthetic', 'prj-2f140840c4', 'elena.aluno5@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'ALU-6138', 'Fábio Aluno', 'concluido', 451.38, 'Registro sintético de aluno #6 (fábrica)', 'synthetic', 'prj-2f140840c4', 'fábio.aluno6@exemplo.local', 'gestor');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'ALU-8204', 'Gisele Aluno', 'ativo', 462.04, 'Registro sintético de aluno #7 (fábrica)', 'synthetic', 'prj-2f140840c4', 'gisele.aluno7@exemplo.local', 'admin');
INSERT INTO aluno (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'ALU-2054', 'Hugo Aluno', 'concluido', 40.54, 'Registro sintético de aluno #8 (fábrica)', 'synthetic', 'prj-2f140840c4', 'hugo.aluno8@exemplo.local', 'gestor');

-- seed sintético: curso
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CUR-4770', 'Ana Curso', 'concluido', 257.7, 'Registro sintético de curso #1 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CUR-2170', 'Bruno Curso', 'concluido', 111.7, 'Registro sintético de curso #2 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CUR-3834', 'Carla Curso', 'concluido', 188.34, 'Registro sintético de curso #3 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CUR-9895', 'Diego Curso', 'cancelado', 188.95, 'Registro sintético de curso #4 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CUR-1726', 'Elena Curso', 'concluido', 467.26, 'Registro sintético de curso #5 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CUR-6742', 'Fábio Curso', 'concluido', 287.42, 'Registro sintético de curso #6 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CUR-9392', 'Gisele Curso', 'ativo', 33.92, 'Registro sintético de curso #7 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO curso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CUR-2962', 'Hugo Curso', 'concluido', 409.62, 'Registro sintético de curso #8 (fábrica)', 'synthetic', 'prj-2f140840c4');

-- seed sintético: matricula
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'MAT-3501', 'Ana Matricula', 'pendente', 475.01, 'Registro sintético de matricula #1 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'MAT-2007', 'Bruno Matricula', 'cancelado', 490.07, 'Registro sintético de matricula #2 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'MAT-2304', 'Carla Matricula', 'ativo', 463.04, 'Registro sintético de matricula #3 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'MAT-6588', 'Diego Matricula', 'ativo', 365.88, 'Registro sintético de matricula #4 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'MAT-2018', 'Elena Matricula', 'concluido', 70.18, 'Registro sintético de matricula #5 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'MAT-3178', 'Fábio Matricula', 'concluido', 381.78, 'Registro sintético de matricula #6 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'MAT-6428', 'Gisele Matricula', 'ativo', 314.28, 'Registro sintético de matricula #7 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO matricula (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'MAT-2387', 'Hugo Matricula', 'cancelado', 193.87, 'Registro sintético de matricula #8 (fábrica)', 'synthetic', 'prj-2f140840c4');

-- seed sintético: avaliacao
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'AVA-9508', 'Ana Avaliacao', 'ativo', 375.08, 'Registro sintético de avaliacao #1 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'AVA-2268', 'Bruno Avaliacao', 'ativo', 362.68, 'Registro sintético de avaliacao #2 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'AVA-4245', 'Carla Avaliacao', 'pendente', 502.45, 'Registro sintético de avaliacao #3 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'AVA-9269', 'Diego Avaliacao', 'pendente', 22.69, 'Registro sintético de avaliacao #4 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'AVA-1144', 'Elena Avaliacao', 'ativo', 51.44, 'Registro sintético de avaliacao #5 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'AVA-8566', 'Fábio Avaliacao', 'concluido', 165.66, 'Registro sintético de avaliacao #6 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'AVA-1568', 'Gisele Avaliacao', 'ativo', 315.68, 'Registro sintético de avaliacao #7 (fábrica)', 'synthetic', 'prj-2f140840c4');
INSERT INTO avaliacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'AVA-8255', 'Hugo Avaliacao', 'cancelado', 322.55, 'Registro sintético de avaliacao #8 (fábrica)', 'synthetic', 'prj-2f140840c4');
