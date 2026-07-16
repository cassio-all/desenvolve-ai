-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-18a657bf96
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5105', 'Ana Reembolso', 'pendente', 71.05, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4955', 'Bruno Reembolso', 'cancelado', 189.55, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1289', 'Carla Reembolso', 'pendente', 402.89, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1788', 'Diego Reembolso', 'ativo', 157.88, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7588', 'Elena Reembolso', 'ativo', 245.88, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9279', 'Fábio Reembolso', 'cancelado', 292.79, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6859', 'Gisele Reembolso', 'cancelado', 168.59, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3638', 'Hugo Reembolso', 'concluido', 446.38, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-18a657bf96');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7771', 'Ana Despesa', 'cancelado', 77.71, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8538', 'Bruno Despesa', 'concluido', 255.38, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7906', 'Carla Despesa', 'concluido', 19.06, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3738', 'Diego Despesa', 'concluido', 407.38, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4936', 'Elena Despesa', 'ativo', 479.36, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8876', 'Fábio Despesa', 'ativo', 308.76, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3003', 'Gisele Despesa', 'cancelado', 170.03, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-18a657bf96');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5362', 'Hugo Despesa', 'concluido', 383.62, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-18a657bf96');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7337', 'Ana Colaborador', 'pendente', 93.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-18a657bf96', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2107', 'Bruno Colaborador', 'cancelado', 421.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-18a657bf96', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6084', 'Carla Colaborador', 'ativo', 310.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-18a657bf96', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2484', 'Diego Colaborador', 'ativo', 394.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-18a657bf96', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6502', 'Elena Colaborador', 'concluido', 275.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-18a657bf96', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8559', 'Fábio Colaborador', 'cancelado', 375.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-18a657bf96', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9211', 'Gisele Colaborador', 'cancelado', 352.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-18a657bf96', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3444', 'Hugo Colaborador', 'ativo', 154.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-18a657bf96', 'hugo.colaborador8@exemplo.local', 'admin');
