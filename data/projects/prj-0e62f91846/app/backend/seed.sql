-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0e62f91846
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7295', 'Ana Nota', 'cancelado', 152.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5263', 'Bruno Nota', 'cancelado', 412.63, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6259', 'Carla Nota', 'cancelado', 162.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3007', 'Diego Nota', 'cancelado', 300.07, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9958', 'Elena Nota', 'concluido', 459.58, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8917', 'Fábio Nota', 'pendente', 69.17, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9812', 'Gisele Nota', 'ativo', 138.12, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7252', 'Hugo Nota', 'ativo', 142.52, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0e62f91846');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8775', 'Ana Colaborador', 'cancelado', 457.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0e62f91846', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8297', 'Bruno Colaborador', 'pendente', 332.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0e62f91846', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2195', 'Carla Colaborador', 'cancelado', 391.95, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0e62f91846', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1861', 'Diego Colaborador', 'pendente', 308.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0e62f91846', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1758', 'Elena Colaborador', 'concluido', 117.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0e62f91846', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9458', 'Fábio Colaborador', 'concluido', 104.58, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0e62f91846', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7806', 'Gisele Colaborador', 'concluido', 478.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0e62f91846', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1345', 'Hugo Colaborador', 'pendente', 473.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0e62f91846', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8606', 'Ana Valor', 'concluido', 326.06, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9134', 'Bruno Valor', 'concluido', 321.34, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3742', 'Carla Valor', 'concluido', 57.42, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4532', 'Diego Valor', 'ativo', 415.32, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9097', 'Elena Valor', 'pendente', 110.97, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6375', 'Fábio Valor', 'cancelado', 293.75, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2973', 'Gisele Valor', 'pendente', 319.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9577', 'Hugo Valor', 'pendente', 185.77, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0e62f91846');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1550', 'Ana Centro', 'concluido', 105.5, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9227', 'Bruno Centro', 'cancelado', 362.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8982', 'Carla Centro', 'concluido', 249.82, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4714', 'Diego Centro', 'concluido', 67.14, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5686', 'Elena Centro', 'concluido', 86.86, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7865', 'Fábio Centro', 'pendente', 28.65, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5382', 'Gisele Centro', 'concluido', 293.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0e62f91846');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4863', 'Hugo Centro', 'cancelado', 118.63, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0e62f91846');
