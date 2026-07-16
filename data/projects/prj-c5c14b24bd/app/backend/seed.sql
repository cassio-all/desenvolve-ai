-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c5c14b24bd
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1220', 'Ana Nota', 'ativo', 382.2, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5279', 'Bruno Nota', 'cancelado', 502.79, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7144', 'Carla Nota', 'ativo', 501.44, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7648', 'Diego Nota', 'ativo', 296.48, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2216', 'Elena Nota', 'ativo', 52.16, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3660', 'Fábio Nota', 'ativo', 296.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5043', 'Gisele Nota', 'cancelado', 10.43, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1834', 'Hugo Nota', 'concluido', 238.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c5c14b24bd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3086', 'Ana Colaborador', 'concluido', 330.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1763', 'Bruno Colaborador', 'cancelado', 297.63, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6368', 'Carla Colaborador', 'ativo', 273.68, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3199', 'Diego Colaborador', 'cancelado', 301.99, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4469', 'Elena Colaborador', 'pendente', 484.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4715', 'Fábio Colaborador', 'cancelado', 97.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3855', 'Gisele Colaborador', 'cancelado', 238.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6897', 'Hugo Colaborador', 'pendente', 28.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c5c14b24bd', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9925', 'Ana Valor', 'pendente', 419.25, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8398', 'Bruno Valor', 'concluido', 493.98, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9855', 'Carla Valor', 'cancelado', 48.55, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3437', 'Diego Valor', 'pendente', 464.37, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8171', 'Elena Valor', 'cancelado', 341.71, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1863', 'Fábio Valor', 'cancelado', 98.63, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1806', 'Gisele Valor', 'concluido', 258.06, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9252', 'Hugo Valor', 'ativo', 122.52, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c5c14b24bd');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9901', 'Ana Centro', 'pendente', 509.01, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4732', 'Bruno Centro', 'ativo', 67.32, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8984', 'Carla Centro', 'ativo', 119.84, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2632', 'Diego Centro', 'ativo', 86.32, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7946', 'Elena Centro', 'concluido', 179.46, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2492', 'Fábio Centro', 'ativo', 484.92, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9277', 'Gisele Centro', 'pendente', 182.77, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6309', 'Hugo Centro', 'pendente', 103.09, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c5c14b24bd');
