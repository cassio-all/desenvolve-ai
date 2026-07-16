-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fcbbba9b29
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2502', 'Ana Reembolso', 'concluido', 345.02, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7995', 'Bruno Reembolso', 'cancelado', 199.95, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1801', 'Carla Reembolso', 'pendente', 198.01, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8806', 'Diego Reembolso', 'concluido', 18.06, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2997', 'Elena Reembolso', 'pendente', 409.97, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8986', 'Fábio Reembolso', 'concluido', 119.86, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5976', 'Gisele Reembolso', 'ativo', 329.76, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6154', 'Hugo Reembolso', 'concluido', 181.54, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-fcbbba9b29');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6276', 'Ana Despesa', 'ativo', 332.76, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2301', 'Bruno Despesa', 'pendente', 443.01, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2829', 'Carla Despesa', 'pendente', 248.29, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7192', 'Diego Despesa', 'ativo', 241.92, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9772', 'Elena Despesa', 'ativo', 487.72, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6806', 'Fábio Despesa', 'concluido', 318.06, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3714', 'Gisele Despesa', 'concluido', 427.14, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-fcbbba9b29');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3502', 'Hugo Despesa', 'concluido', 215.02, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-fcbbba9b29');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4967', 'Ana Colaborador', 'cancelado', 439.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1422', 'Bruno Colaborador', 'concluido', 104.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7587', 'Carla Colaborador', 'cancelado', 285.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9142', 'Diego Colaborador', 'concluido', 391.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4862', 'Elena Colaborador', 'concluido', 258.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3369', 'Fábio Colaborador', 'pendente', 63.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7830', 'Gisele Colaborador', 'concluido', 458.3, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7278', 'Hugo Colaborador', 'concluido', 342.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fcbbba9b29', 'hugo.colaborador8@exemplo.local', 'gestor');
