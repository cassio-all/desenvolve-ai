-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-762ab5e21a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8886', 'Ana Nota', 'concluido', 428.86, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9625', 'Bruno Nota', 'pendente', 166.25, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3759', 'Carla Nota', 'cancelado', 297.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4877', 'Diego Nota', 'pendente', 118.77, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1480', 'Elena Nota', 'ativo', 204.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2557', 'Fábio Nota', 'pendente', 85.57, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3693', 'Gisele Nota', 'pendente', 336.93, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8442', 'Hugo Nota', 'concluido', 24.42, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-762ab5e21a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9038', 'Ana Colaborador', 'concluido', 340.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6631', 'Bruno Colaborador', 'cancelado', 226.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6503', 'Carla Colaborador', 'cancelado', 465.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8167', 'Diego Colaborador', 'cancelado', 61.67, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3473', 'Elena Colaborador', 'pendente', 84.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2872', 'Fábio Colaborador', 'ativo', 118.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8855', 'Gisele Colaborador', 'cancelado', 398.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1229', 'Hugo Colaborador', 'pendente', 162.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-762ab5e21a', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3296', 'Ana Valor', 'ativo', 352.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2185', 'Bruno Valor', 'pendente', 391.85, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3325', 'Carla Valor', 'pendente', 223.25, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3959', 'Diego Valor', 'cancelado', 469.59, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4428', 'Elena Valor', 'ativo', 384.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3102', 'Fábio Valor', 'concluido', 251.02, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7561', 'Gisele Valor', 'pendente', 235.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9911', 'Hugo Valor', 'cancelado', 449.11, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-762ab5e21a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7334', 'Ana Centro', 'concluido', 303.34, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5990', 'Bruno Centro', 'concluido', 29.9, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2304', 'Carla Centro', 'ativo', 53.04, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6716', 'Diego Centro', 'ativo', 197.16, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7607', 'Elena Centro', 'cancelado', 456.07, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6829', 'Fábio Centro', 'pendente', 348.29, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6606', 'Gisele Centro', 'concluido', 436.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-762ab5e21a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1400', 'Hugo Centro', 'ativo', 264.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-762ab5e21a');
