-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-86bdd44621
-- synthetic=true

-- seed sintético: solicitante
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'SOL-8097', 'Ana Solicitante', 'pendente', 300.97, 'Registro sintético de solicitante #1 (fábrica)', 'synthetic', 'prj-86bdd44621', 'ana.solicitante1@exemplo.local', 'operador');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'SOL-1548', 'Bruno Solicitante', 'ativo', 305.48, 'Registro sintético de solicitante #2 (fábrica)', 'synthetic', 'prj-86bdd44621', 'bruno.solicitante2@exemplo.local', 'admin');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'SOL-7704', 'Carla Solicitante', 'ativo', 467.04, 'Registro sintético de solicitante #3 (fábrica)', 'synthetic', 'prj-86bdd44621', 'carla.solicitante3@exemplo.local', 'admin');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'SOL-5514', 'Diego Solicitante', 'concluido', 265.14, 'Registro sintético de solicitante #4 (fábrica)', 'synthetic', 'prj-86bdd44621', 'diego.solicitante4@exemplo.local', 'gestor');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'SOL-3336', 'Elena Solicitante', 'ativo', 93.36, 'Registro sintético de solicitante #5 (fábrica)', 'synthetic', 'prj-86bdd44621', 'elena.solicitante5@exemplo.local', 'admin');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'SOL-1328', 'Fábio Solicitante', 'ativo', 323.28, 'Registro sintético de solicitante #6 (fábrica)', 'synthetic', 'prj-86bdd44621', 'fábio.solicitante6@exemplo.local', 'admin');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'SOL-8004', 'Gisele Solicitante', 'ativo', 210.04, 'Registro sintético de solicitante #7 (fábrica)', 'synthetic', 'prj-86bdd44621', 'gisele.solicitante7@exemplo.local', 'admin');
INSERT INTO solicitante (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'SOL-3890', 'Hugo Solicitante', 'concluido', 58.9, 'Registro sintético de solicitante #8 (fábrica)', 'synthetic', 'prj-86bdd44621', 'hugo.solicitante8@exemplo.local', 'gestor');

-- seed sintético: ticket
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TIC-1758', 'Ana Ticket', 'concluido', 357.58, 'Registro sintético de ticket #1 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-34758', 'alta');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TIC-6995', 'Bruno Ticket', 'cancelado', 219.95, 'Registro sintético de ticket #2 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-20995', 'media');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TIC-5607', 'Carla Ticket', 'cancelado', 286.07, 'Registro sintético de ticket #3 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-77607', 'alta');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TIC-5125', 'Diego Ticket', 'pendente', 111.25, 'Registro sintético de ticket #4 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-60125', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TIC-7147', 'Elena Ticket', 'cancelado', 181.47, 'Registro sintético de ticket #5 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-17147', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TIC-9058', 'Fábio Ticket', 'concluido', 250.58, 'Registro sintético de ticket #6 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-24058', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TIC-7636', 'Gisele Ticket', 'ativo', 456.36, 'Registro sintético de ticket #7 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-44636', 'baixa');
INSERT INTO ticket (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TIC-3009', 'Hugo Ticket', 'pendente', 70.09, 'Registro sintético de ticket #8 (fábrica)', 'synthetic', 'prj-86bdd44621', 'REF-56009', 'alta');

-- seed sintético: comentario
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'COM-5688', 'Ana Comentario', 'ativo', 396.88, 'Registro sintético de comentario #1 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'COM-8784', 'Bruno Comentario', 'ativo', 367.84, 'Registro sintético de comentario #2 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'COM-7940', 'Carla Comentario', 'ativo', 389.4, 'Registro sintético de comentario #3 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'COM-6620', 'Diego Comentario', 'ativo', 126.2, 'Registro sintético de comentario #4 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'COM-2474', 'Elena Comentario', 'concluido', 134.74, 'Registro sintético de comentario #5 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'COM-9710', 'Fábio Comentario', 'concluido', 137.1, 'Registro sintético de comentario #6 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'COM-7138', 'Gisele Comentario', 'concluido', 411.38, 'Registro sintético de comentario #7 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO comentario (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'COM-5322', 'Hugo Comentario', 'concluido', 443.22, 'Registro sintético de comentario #8 (fábrica)', 'synthetic', 'prj-86bdd44621');

-- seed sintético: sla
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'SLA-2689', 'Ana Sla', 'pendente', 266.89, 'Registro sintético de sla #1 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'SLA-9437', 'Bruno Sla', 'pendente', 154.37, 'Registro sintético de sla #2 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'SLA-1261', 'Carla Sla', 'pendente', 192.61, 'Registro sintético de sla #3 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'SLA-1747', 'Diego Sla', 'cancelado', 407.47, 'Registro sintético de sla #4 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'SLA-3298', 'Elena Sla', 'concluido', 222.98, 'Registro sintético de sla #5 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'SLA-1491', 'Fábio Sla', 'cancelado', 204.91, 'Registro sintético de sla #6 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'SLA-3342', 'Gisele Sla', 'concluido', 203.42, 'Registro sintético de sla #7 (fábrica)', 'synthetic', 'prj-86bdd44621');
INSERT INTO sla (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'SLA-1019', 'Hugo Sla', 'cancelado', 440.19, 'Registro sintético de sla #8 (fábrica)', 'synthetic', 'prj-86bdd44621');
