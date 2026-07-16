# Modelagem e persistência

## 1. Inventário de fontes e consumidores

Mapear: fontes internas/externas; estruturados/semiestruturados/não estruturados; sistemas
de registro; owners; consumidores; contratos; conectividade; licença; volumes; qualidade;
segurança.

Produzir: `data-source-inventory`; `data-consumer-inventory`.

## 2. Domínios e produtos de dados

Definir: domínios; subdomínios; ownership; data products; produtores; consumidores; SLAs;
interfaces; políticas.

Produzir: `data-domain-map`; `data-product-catalog`.

## 3. Modelo conceitual

Conceitos; domínios; relacionamentos; ownership; significado de negócio.

Produzir: `conceptual-data-model`.

## 4. Modelo lógico

Entidades; atributos; cardinalidades; chaves; granularidade; temporalidade; histórico;
regras; classificações.

Produzir: `logical-data-model`. Sem granularidade e temporalidade o modelo é incompleto.

## 5. Decisão de modelagem

Avaliar: relacional normalizado; dimensional; Data Vault; documento; key-value; grafo;
time series; event store; search; lakehouse; vector; feature store.

Registrar trade-offs e ADRs. Não escolher padrão por preferência.

## 6. Modelo físico

Tabelas; colunas; tipos; constraints; índices; particionamento; clustering; distribuição;
compressão; materializações; políticas; storage layout.

Produzir: `physical-data-model`; `schema.sql`; scripts iniciais de migração.

## 7. Arquitetura de persistência

Em conjunto com o Solution Architect, selecionar: OLTP; OLAP; object storage; lakehouse;
document; graph; time-series; search; vector; cache; feature store; model registry.

Cada escolha deve possuir: workload; drivers; alternativas; capacidade; consistência;
resiliência; operação; custo; ADR.

Produzir: `persistence-architecture`. Não usar um único banco para todos os padrões de
acesso.
