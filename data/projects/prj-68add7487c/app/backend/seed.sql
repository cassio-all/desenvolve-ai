-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-68add7487c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7639', 'Ana Nota', 'cancelado', 256.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3219', 'Bruno Nota', 'cancelado', 162.19, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8991', 'Carla Nota', 'cancelado', 159.91, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5495', 'Diego Nota', 'cancelado', 64.95, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1269', 'Elena Nota', 'pendente', 432.69, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2743', 'Fábio Nota', 'cancelado', 267.43, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4516', 'Gisele Nota', 'ativo', 365.16, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2453', 'Hugo Nota', 'pendente', 314.53, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-68add7487c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6075', 'Ana Colaborador', 'cancelado', 410.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-68add7487c', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4034', 'Bruno Colaborador', 'concluido', 470.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-68add7487c', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5238', 'Carla Colaborador', 'concluido', 82.38, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-68add7487c', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4622', 'Diego Colaborador', 'concluido', 96.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-68add7487c', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5102', 'Elena Colaborador', 'concluido', 101.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-68add7487c', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8610', 'Fábio Colaborador', 'concluido', 146.1, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-68add7487c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1015', 'Gisele Colaborador', 'cancelado', 360.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-68add7487c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3239', 'Hugo Colaborador', 'cancelado', 432.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-68add7487c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1679', 'Ana Valor', 'cancelado', 116.79, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9019', 'Bruno Valor', 'cancelado', 450.19, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2611', 'Carla Valor', 'cancelado', 456.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9327', 'Diego Valor', 'cancelado', 323.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3487', 'Elena Valor', 'cancelado', 394.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2625', 'Fábio Valor', 'pendente', 86.25, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8199', 'Gisele Valor', 'cancelado', 461.99, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3940', 'Hugo Valor', 'ativo', 329.4, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-68add7487c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9612', 'Ana Centro', 'ativo', 476.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3903', 'Bruno Centro', 'cancelado', 219.03, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4248', 'Carla Centro', 'ativo', 332.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1523', 'Diego Centro', 'cancelado', 505.23, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8422', 'Elena Centro', 'concluido', 204.22, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8583', 'Fábio Centro', 'cancelado', 25.83, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9868', 'Gisele Centro', 'ativo', 218.68, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-68add7487c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4135', 'Hugo Centro', 'cancelado', 321.35, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-68add7487c');
