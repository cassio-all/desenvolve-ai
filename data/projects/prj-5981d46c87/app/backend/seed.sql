-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5981d46c87
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9929', 'Ana Reembolso', 'pendente', 509.29, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5839', 'Bruno Reembolso', 'cancelado', 168.39, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9397', 'Carla Reembolso', 'pendente', 103.97, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9392', 'Diego Reembolso', 'ativo', 433.92, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8662', 'Elena Reembolso', 'concluido', 506.62, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2840', 'Fábio Reembolso', 'ativo', 118.4, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4057', 'Gisele Reembolso', 'pendente', 360.57, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7311', 'Hugo Reembolso', 'cancelado', 23.11, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-5981d46c87');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2521', 'Ana Despesa', 'pendente', 175.21, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5564', 'Bruno Despesa', 'ativo', 495.64, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7658', 'Carla Despesa', 'concluido', 226.58, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8492', 'Diego Despesa', 'ativo', 14.92, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1521', 'Elena Despesa', 'pendente', 335.21, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8257', 'Fábio Despesa', 'pendente', 282.57, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1515', 'Gisele Despesa', 'cancelado', 115.15, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3988', 'Hugo Despesa', 'ativo', 309.88, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-5981d46c87');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8647', 'Ana Colaborador', 'cancelado', 56.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5981d46c87', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5486', 'Bruno Colaborador', 'concluido', 14.86, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5981d46c87', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9506', 'Carla Colaborador', 'concluido', 25.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5981d46c87', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8455', 'Diego Colaborador', 'cancelado', 334.55, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5981d46c87', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7609', 'Elena Colaborador', 'pendente', 96.09, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5981d46c87', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4314', 'Fábio Colaborador', 'concluido', 463.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5981d46c87', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7309', 'Gisele Colaborador', 'pendente', 373.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5981d46c87', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5698', 'Hugo Colaborador', 'concluido', 146.98, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5981d46c87', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6184', 'Ana Centro', 'ativo', 431.84, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7302', 'Bruno Centro', 'concluido', 303.02, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8663', 'Carla Centro', 'cancelado', 16.63, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8184', 'Diego Centro', 'ativo', 91.84, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7032', 'Elena Centro', 'ativo', 60.32, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4056', 'Fábio Centro', 'ativo', 400.56, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9038', 'Gisele Centro', 'concluido', 200.38, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5981d46c87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9472', 'Hugo Centro', 'ativo', 264.72, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5981d46c87');
