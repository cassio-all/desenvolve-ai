-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-affdc13829
-- synthetic=true

-- seed sintético: solicitante
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'SOL-6581', 'Ana Solicitante', 'pendente', 35.81, 'Registro sintético de solicitante #1 (fábrica)', 'synthetic', 'prj-affdc13829', 'ana.solicitante1@exemplo.local', 'operador');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'SOL-7880', 'Bruno Solicitante', 'ativo', 208.8, 'Registro sintético de solicitante #2 (fábrica)', 'synthetic', 'prj-affdc13829', 'bruno.solicitante2@exemplo.local', 'admin');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'SOL-3845', 'Carla Solicitante', 'pendente', 378.45, 'Registro sintético de solicitante #3 (fábrica)', 'synthetic', 'prj-affdc13829', 'carla.solicitante3@exemplo.local', 'operador');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'SOL-6849', 'Diego Solicitante', 'pendente', 358.49, 'Registro sintético de solicitante #4 (fábrica)', 'synthetic', 'prj-affdc13829', 'diego.solicitante4@exemplo.local', 'operador');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'SOL-6226', 'Elena Solicitante', 'concluido', 382.26, 'Registro sintético de solicitante #5 (fábrica)', 'synthetic', 'prj-affdc13829', 'elena.solicitante5@exemplo.local', 'gestor');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'SOL-5346', 'Fábio Solicitante', 'concluido', 43.46, 'Registro sintético de solicitante #6 (fábrica)', 'synthetic', 'prj-affdc13829', 'fábio.solicitante6@exemplo.local', 'gestor');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'SOL-1991', 'Gisele Solicitante', 'cancelado', 289.91, 'Registro sintético de solicitante #7 (fábrica)', 'synthetic', 'prj-affdc13829', 'gisele.solicitante7@exemplo.local', 'usuario');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'SOL-1166', 'Hugo Solicitante', 'concluido', 81.66, 'Registro sintético de solicitante #8 (fábrica)', 'synthetic', 'prj-affdc13829', 'hugo.solicitante8@exemplo.local', 'gestor');

-- seed sintético: ticket
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TIC-3415', 'Ana Ticket', 'cancelado', 474.15, 'Registro sintético de ticket #1 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-46415', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TIC-4342', 'Bruno Ticket', 'concluido', 373.42, 'Registro sintético de ticket #2 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-86342', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TIC-8911', 'Carla Ticket', 'cancelado', 399.11, 'Registro sintético de ticket #3 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-38911', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TIC-8412', 'Diego Ticket', 'ativo', 414.12, 'Registro sintético de ticket #4 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-90412', 'alta');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TIC-9722', 'Elena Ticket', 'concluido', 37.22, 'Registro sintético de ticket #5 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-52722', 'media');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TIC-1471', 'Fábio Ticket', 'cancelado', 364.71, 'Registro sintético de ticket #6 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-85471', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TIC-8829', 'Gisele Ticket', 'pendente', 248.29, 'Registro sintético de ticket #7 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-73829', 'alta');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TIC-9290', 'Hugo Ticket', 'concluido', 52.9, 'Registro sintético de ticket #8 (fábrica)', 'synthetic', 'prj-affdc13829', 'REF-04290', 'media');

-- seed sintético: comentario
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'COM-7020', 'Ana Comentario', 'ativo', 410.2, 'Registro sintético de comentario #1 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'COM-2715', 'Bruno Comentario', 'cancelado', 217.15, 'Registro sintético de comentario #2 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'COM-4147', 'Carla Comentario', 'cancelado', 11.47, 'Registro sintético de comentario #3 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'COM-2569', 'Diego Comentario', 'pendente', 35.69, 'Registro sintético de comentario #4 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'COM-8446', 'Elena Comentario', 'concluido', 224.46, 'Registro sintético de comentario #5 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'COM-1678', 'Fábio Comentario', 'concluido', 386.78, 'Registro sintético de comentario #6 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'COM-1093', 'Gisele Comentario', 'pendente', 200.93, 'Registro sintético de comentario #7 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'COM-4089', 'Hugo Comentario', 'pendente', 250.89, 'Registro sintético de comentario #8 (fábrica)', 'synthetic', 'prj-affdc13829');

-- seed sintético: sla
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'SLA-1039', 'Ana Sla', 'cancelado', 500.39, 'Registro sintético de sla #1 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'SLA-5239', 'Bruno Sla', 'cancelado', 242.39, 'Registro sintético de sla #2 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'SLA-8250', 'Carla Sla', 'concluido', 52.5, 'Registro sintético de sla #3 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'SLA-5396', 'Diego Sla', 'ativo', 233.96, 'Registro sintético de sla #4 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'SLA-9473', 'Elena Sla', 'pendente', 84.73, 'Registro sintético de sla #5 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'SLA-1025', 'Fábio Sla', 'pendente', 320.25, 'Registro sintético de sla #6 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'SLA-1867', 'Gisele Sla', 'cancelado', 38.67, 'Registro sintético de sla #7 (fábrica)', 'synthetic', 'prj-affdc13829');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'SLA-1767', 'Hugo Sla', 'cancelado', 437.67, 'Registro sintético de sla #8 (fábrica)', 'synthetic', 'prj-affdc13829');
