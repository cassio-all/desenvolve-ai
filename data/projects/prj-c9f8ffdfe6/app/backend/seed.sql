-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c9f8ffdfe6
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3987', 'Ana Nota', 'cancelado', 259.87, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6521', 'Bruno Nota', 'pendente', 295.21, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1814', 'Carla Nota', 'concluido', 298.14, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1838', 'Diego Nota', 'concluido', 178.38, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3190', 'Elena Nota', 'concluido', 371.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5156', 'Fábio Nota', 'ativo', 231.56, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8700', 'Gisele Nota', 'ativo', 307.0, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2320', 'Hugo Nota', 'ativo', 123.2, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7647', 'Ana Colaborador', 'cancelado', 486.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6589', 'Bruno Colaborador', 'pendente', 345.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7959', 'Carla Colaborador', 'cancelado', 309.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2131', 'Diego Colaborador', 'cancelado', 431.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8281', 'Elena Colaborador', 'pendente', 242.81, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7158', 'Fábio Colaborador', 'concluido', 241.58, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3526', 'Gisele Colaborador', 'concluido', 445.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8043', 'Hugo Colaborador', 'cancelado', 50.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5497', 'Ana Valor', 'pendente', 174.97, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5425', 'Bruno Valor', 'pendente', 24.25, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1689', 'Carla Valor', 'pendente', 406.89, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4761', 'Diego Valor', 'pendente', 77.61, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5592', 'Elena Valor', 'ativo', 195.92, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3845', 'Fábio Valor', 'pendente', 218.45, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8832', 'Gisele Valor', 'ativo', 398.32, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5604', 'Hugo Valor', 'ativo', 476.04, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7027', 'Ana Centro', 'cancelado', 200.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5526', 'Bruno Centro', 'concluido', 315.26, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7324', 'Carla Centro', 'ativo', 373.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3085', 'Diego Centro', 'pendente', 160.85, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3176', 'Elena Centro', 'ativo', 461.76, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5668', 'Fábio Centro', 'ativo', 46.68, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7992', 'Gisele Centro', 'ativo', 469.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8752', 'Hugo Centro', 'ativo', 57.52, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c9f8ffdfe6');
