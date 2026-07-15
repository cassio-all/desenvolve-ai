-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-97c1477ce2
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-1144', 'Ana Usuario', 'ativo', 231.44, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'ana.usuario1@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-6653', 'Bruno Usuario', 'pendente', 46.53, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'bruno.usuario2@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-1315', 'Carla Usuario', 'cancelado', 13.15, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-5037', 'Diego Usuario', 'pendente', 220.37, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-2285', 'Elena Usuario', 'pendente', 502.85, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'elena.usuario5@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-6982', 'Fábio Usuario', 'concluido', 59.82, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'fábio.usuario6@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7964', 'Gisele Usuario', 'ativo', 429.64, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-6014', 'Hugo Usuario', 'concluido', 310.14, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-7801', 'Ana Item', 'pendente', 358.01, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-4181', 'Bruno Item', 'pendente', 261.81, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-5939', 'Carla Item', 'cancelado', 349.39, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-2189', 'Diego Item', 'pendente', 451.89, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-6902', 'Elena Item', 'concluido', 19.02, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-1880', 'Fábio Item', 'ativo', 498.8, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-5441', 'Gisele Item', 'pendente', 14.41, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-97c1477ce2');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-5297', 'Hugo Item', 'pendente', 52.97, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-97c1477ce2');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-5556', 'Ana Transacao', 'ativo', 35.56, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-52556', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-2526', 'Bruno Transacao', 'concluido', 495.26, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-98526', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-2006', 'Carla Transacao', 'concluido', 450.06, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-94006', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-5197', 'Diego Transacao', 'pendente', 261.97, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-75197', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-6657', 'Elena Transacao', 'pendente', 46.57, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-53657', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-9920', 'Fábio Transacao', 'ativo', 219.2, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-20920', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-5752', 'Gisele Transacao', 'ativo', 457.52, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-44752', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-4425', 'Hugo Transacao', 'pendente', 494.25, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-97c1477ce2', 'REF-98425', 'alta');
