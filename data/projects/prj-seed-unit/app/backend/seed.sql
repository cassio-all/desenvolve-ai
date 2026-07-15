-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-seed-unit
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-8814', 'Ana Usuario', 'concluido', 68.14, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-seed-unit', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-1789', 'Bruno Usuario', 'pendente', 387.89, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-seed-unit', 'bruno.usuario2@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-7473', 'Carla Usuario', 'pendente', 284.73, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-seed-unit', 'carla.usuario3@exemplo.local', 'operador');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-7592', 'Ana Item', 'ativo', 405.92, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-seed-unit');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6310', 'Bruno Item', 'concluido', 313.1, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-seed-unit');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-9410', 'Carla Item', 'concluido', 214.1, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-seed-unit');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-5734', 'Ana Transacao', 'concluido', 177.34, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-seed-unit', 'REF-66734', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5952', 'Bruno Transacao', 'ativo', 99.52, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-seed-unit', 'REF-08952', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7598', 'Carla Transacao', 'concluido', 505.98, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-seed-unit', 'REF-49598', 'media');
