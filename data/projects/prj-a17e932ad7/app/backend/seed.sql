-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a17e932ad7
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9267', 'Ana Reembolso', 'cancelado', 472.67, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9163', 'Bruno Reembolso', 'cancelado', 111.63, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6713', 'Carla Reembolso', 'pendente', 57.13, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4554', 'Diego Reembolso', 'concluido', 145.54, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4506', 'Elena Reembolso', 'concluido', 265.06, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3508', 'Fábio Reembolso', 'ativo', 285.08, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1963', 'Gisele Reembolso', 'cancelado', 179.63, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1466', 'Hugo Reembolso', 'concluido', 304.66, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-a17e932ad7');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5126', 'Ana Despesa', 'concluido', 371.26, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2959', 'Bruno Despesa', 'cancelado', 29.59, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6458', 'Carla Despesa', 'concluido', 504.58, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8478', 'Diego Despesa', 'concluido', 474.78, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4077', 'Elena Despesa', 'pendente', 270.77, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1543', 'Fábio Despesa', 'cancelado', 425.43, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2032', 'Gisele Despesa', 'ativo', 150.32, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-a17e932ad7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8970', 'Hugo Despesa', 'concluido', 189.7, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-a17e932ad7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5623', 'Ana Colaborador', 'cancelado', 276.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2010', 'Bruno Colaborador', 'concluido', 420.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7828', 'Carla Colaborador', 'ativo', 328.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5958', 'Diego Colaborador', 'concluido', 49.58, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1666', 'Elena Colaborador', 'concluido', 76.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8306', 'Fábio Colaborador', 'concluido', 333.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3224', 'Gisele Colaborador', 'ativo', 72.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3300', 'Hugo Colaborador', 'ativo', 423.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a17e932ad7', 'hugo.colaborador8@exemplo.local', 'admin');
