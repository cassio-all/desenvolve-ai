# Especificação de Dados — CareerMatch AI

## Fontes
- **Internas:** TODO: fontes internas
- **Externas:** TODO: fontes externas
- **Não estruturadas:** TODO: fontes não estruturadas

## Entidades e atributos
| Entidade | Atributos-chave | Tipo |
|----------|-----------------|------|
| solicitante | id, nome, status, data | estruturado |
| ticket | id, nome, status, data | estruturado |
| comentario | id, nome, status, data | estruturado |
| sla | id, nome, status, data | estruturado |

## ETL / ELT
coleta → extração → limpeza → chunking → embeddings → carga

## Modelagem
- **Transacional (ER):** 3FN (modelo transacional das entidades do domínio)
- **Analítico (dimensional):** TODO: modelo analítico

## Disponibilização
- Ambiente: local
- Contratos de dados / SLAs de qualidade: TODO: contratos de dados / SLAs

## Governança / privacidade
- TODO: governança e privacidade
