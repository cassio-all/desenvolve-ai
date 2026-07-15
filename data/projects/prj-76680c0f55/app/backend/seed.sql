-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-76680c0f55
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1319', 'Ana Reembolso', 'cancelado', 23.19, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5293', 'Bruno Reembolso', 'pendente', 212.93, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6109', 'Carla Reembolso', 'pendente', 41.09, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4128', 'Diego Reembolso', 'ativo', 171.28, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2059', 'Elena Reembolso', 'cancelado', 360.59, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8398', 'Fábio Reembolso', 'concluido', 283.98, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4952', 'Gisele Reembolso', 'ativo', 89.52, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9310', 'Hugo Reembolso', 'concluido', 293.1, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-76680c0f55');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5938', 'Ana Despesa', 'concluido', 99.38, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1865', 'Bruno Despesa', 'pendente', 488.65, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4747', 'Carla Despesa', 'cancelado', 167.47, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8345', 'Diego Despesa', 'pendente', 273.45, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7409', 'Elena Despesa', 'pendente', 284.09, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3315', 'Fábio Despesa', 'cancelado', 323.15, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1807', 'Gisele Despesa', 'cancelado', 298.07, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1200', 'Hugo Despesa', 'ativo', 122.0, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-76680c0f55');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2800', 'Ana Colaborador', 'ativo', 168.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-76680c0f55', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1961', 'Bruno Colaborador', 'pendente', 509.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-76680c0f55', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5508', 'Carla Colaborador', 'ativo', 75.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-76680c0f55', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4442', 'Diego Colaborador', 'concluido', 294.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-76680c0f55', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3707', 'Elena Colaborador', 'cancelado', 487.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-76680c0f55', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2138', 'Fábio Colaborador', 'concluido', 461.38, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-76680c0f55', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3931', 'Gisele Colaborador', 'cancelado', 309.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-76680c0f55', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8219', 'Hugo Colaborador', 'cancelado', 292.19, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-76680c0f55', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5260', 'Ana Centro', 'ativo', 22.6, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7670', 'Bruno Centro', 'concluido', 176.7, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2519', 'Carla Centro', 'cancelado', 235.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9951', 'Diego Centro', 'cancelado', 229.51, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7589', 'Elena Centro', 'pendente', 415.89, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1269', 'Fábio Centro', 'pendente', 262.69, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3193', 'Gisele Centro', 'pendente', 141.93, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-76680c0f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8896', 'Hugo Centro', 'ativo', 58.96, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-76680c0f55');
