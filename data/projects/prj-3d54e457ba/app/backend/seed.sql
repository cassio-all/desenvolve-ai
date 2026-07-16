-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3d54e457ba
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4499', 'Ana Reembolso', 'cancelado', 84.99, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9424', 'Bruno Reembolso', 'ativo', 454.24, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1796', 'Carla Reembolso', 'ativo', 277.96, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7070', 'Diego Reembolso', 'concluido', 290.7, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6571', 'Elena Reembolso', 'cancelado', 145.71, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3272', 'Fábio Reembolso', 'ativo', 212.72, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6368', 'Gisele Reembolso', 'ativo', 273.68, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8505', 'Hugo Reembolso', 'pendente', 225.05, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-3d54e457ba');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9343', 'Ana Despesa', 'cancelado', 223.43, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4966', 'Bruno Despesa', 'concluido', 439.66, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8475', 'Carla Despesa', 'cancelado', 74.75, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2307', 'Diego Despesa', 'cancelado', 243.07, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8742', 'Elena Despesa', 'concluido', 487.42, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4808', 'Fábio Despesa', 'ativo', 168.08, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5782', 'Gisele Despesa', 'concluido', 167.82, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-3d54e457ba');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7977', 'Hugo Despesa', 'pendente', 169.77, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-3d54e457ba');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5983', 'Ana Colaborador', 'cancelado', 59.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9647', 'Bruno Colaborador', 'cancelado', 126.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1643', 'Carla Colaborador', 'cancelado', 186.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1437', 'Diego Colaborador', 'pendente', 74.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5712', 'Elena Colaborador', 'ativo', 287.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4602', 'Fábio Colaborador', 'concluido', 186.02, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1726', 'Gisele Colaborador', 'concluido', 357.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8955', 'Hugo Colaborador', 'cancelado', 59.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3d54e457ba', 'hugo.colaborador8@exemplo.local', 'usuario');
