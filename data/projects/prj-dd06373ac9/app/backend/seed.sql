-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dd06373ac9
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4532', 'Ana Reembolso', 'ativo', 305.32, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1079', 'Bruno Reembolso', 'cancelado', 210.79, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3293', 'Carla Reembolso', 'pendente', 342.93, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1500', 'Diego Reembolso', 'ativo', 265.0, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7255', 'Elena Reembolso', 'cancelado', 82.55, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5488', 'Fábio Reembolso', 'ativo', 234.88, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4556', 'Gisele Reembolso', 'ativo', 505.56, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7761', 'Hugo Reembolso', 'pendente', 197.61, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-dd06373ac9');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8592', 'Ana Despesa', 'ativo', 325.92, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8329', 'Bruno Despesa', 'pendente', 383.29, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4045', 'Carla Despesa', 'pendente', 460.45, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7277', 'Diego Despesa', 'pendente', 222.77, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9883', 'Elena Despesa', 'cancelado', 398.83, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7713', 'Fábio Despesa', 'pendente', 157.13, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1147', 'Gisele Despesa', 'cancelado', 21.47, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-dd06373ac9');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5159', 'Hugo Despesa', 'cancelado', 41.59, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-dd06373ac9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5892', 'Ana Colaborador', 'ativo', 148.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2981', 'Bruno Colaborador', 'pendente', 189.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5076', 'Carla Colaborador', 'ativo', 200.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1747', 'Diego Colaborador', 'cancelado', 377.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6602', 'Elena Colaborador', 'concluido', 336.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3919', 'Fábio Colaborador', 'cancelado', 69.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7727', 'Gisele Colaborador', 'cancelado', 467.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2801', 'Hugo Colaborador', 'pendente', 278.01, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dd06373ac9', 'hugo.colaborador8@exemplo.local', 'operador');
