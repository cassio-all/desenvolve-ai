# Especificação de Dados — Portal de Reembolsos. Problema: colaboradores perdem horas

## Fontes
- **Internas:** Notas fiscais, colaborador, valores, centro de custo.
- **Externas:** TODO: fontes externas
- **Não estruturadas:** TODO: fontes não estruturadas

## Entidades e atributos
| Entidade | Atributos-chave | Tipo |
|----------|-----------------|------|
| colaborador | id, nome, email, documento | estruturado |
| solicitacao | id, nome, status, data | estruturado |
| aprovacao | id, nome, status, data | estruturado |
| anexo | id, nome, status, data | estruturado |

## ETL / ELT
coleta → extração → limpeza → chunking → embeddings → carga

## Modelagem
- **Transacional (ER):** 3FN (modelo transacional das entidades do domínio)
- **Analítico (dimensional):** TODO: modelo analítico

## Disponibilização
- Ambiente: local
- Contratos de dados / SLAs de qualidade: TODO: contratos de dados / SLAs

## Governança / privacidade
- mascarar dados
