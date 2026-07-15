-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a8ac2e30fa
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8273', 'Ana Reembolso', 'pendente', 352.73, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5809', 'Bruno Reembolso', 'pendente', 418.09, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2014', 'Carla Reembolso', 'concluido', 170.14, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3320', 'Diego Reembolso', 'ativo', 463.2, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9397', 'Elena Reembolso', 'pendente', 303.97, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8323', 'Fábio Reembolso', 'cancelado', 393.23, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5998', 'Gisele Reembolso', 'concluido', 309.98, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7920', 'Hugo Reembolso', 'ativo', 59.2, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8074', 'Ana Despesa', 'concluido', 120.74, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9996', 'Bruno Despesa', 'ativo', 249.96, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8856', 'Carla Despesa', 'ativo', 168.56, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1226', 'Diego Despesa', 'concluido', 472.26, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9215', 'Elena Despesa', 'cancelado', 262.15, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9954', 'Fábio Despesa', 'concluido', 19.54, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5224', 'Gisele Despesa', 'ativo', 82.24, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3248', 'Hugo Despesa', 'ativo', 12.48, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-a8ac2e30fa');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7355', 'Ana Colaborador', 'cancelado', 253.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4078', 'Bruno Colaborador', 'concluido', 310.78, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7820', 'Carla Colaborador', 'ativo', 258.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3351', 'Diego Colaborador', 'cancelado', 43.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6508', 'Elena Colaborador', 'ativo', 205.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6606', 'Fábio Colaborador', 'concluido', 16.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7063', 'Gisele Colaborador', 'cancelado', 220.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5054', 'Hugo Colaborador', 'concluido', 260.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a8ac2e30fa', 'hugo.colaborador8@exemplo.local', 'gestor');
