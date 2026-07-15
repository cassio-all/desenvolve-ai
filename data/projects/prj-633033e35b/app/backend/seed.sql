-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-633033e35b
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1057', 'Ana Reembolso', 'pendente', 450.57, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2547', 'Bruno Reembolso', 'cancelado', 185.47, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6778', 'Carla Reembolso', 'concluido', 367.78, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8317', 'Diego Reembolso', 'pendente', 473.17, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9502', 'Elena Reembolso', 'concluido', 305.02, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6263', 'Fábio Reembolso', 'cancelado', 412.63, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5581', 'Gisele Reembolso', 'pendente', 255.81, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3016', 'Hugo Reembolso', 'ativo', 270.16, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-633033e35b');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3123', 'Ana Despesa', 'cancelado', 401.23, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7951', 'Bruno Despesa', 'cancelado', 99.51, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1624', 'Carla Despesa', 'ativo', 416.24, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8617', 'Diego Despesa', 'pendente', 506.17, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8631', 'Elena Despesa', 'cancelado', 416.31, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1053', 'Fábio Despesa', 'pendente', 40.53, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-9955', 'Gisele Despesa', 'cancelado', 469.55, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-633033e35b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7470', 'Hugo Despesa', 'concluido', 464.7, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-633033e35b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1030', 'Ana Colaborador', 'concluido', 50.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-633033e35b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1045', 'Bruno Colaborador', 'pendente', 460.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-633033e35b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9509', 'Carla Colaborador', 'pendente', 245.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-633033e35b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8492', 'Diego Colaborador', 'ativo', 144.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-633033e35b', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4454', 'Elena Colaborador', 'concluido', 124.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-633033e35b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2336', 'Fábio Colaborador', 'ativo', 213.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-633033e35b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6636', 'Gisele Colaborador', 'ativo', 336.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-633033e35b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9856', 'Hugo Colaborador', 'ativo', 248.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-633033e35b', 'hugo.colaborador8@exemplo.local', 'admin');
