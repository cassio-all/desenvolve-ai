# Especificação de Dados — quero criar um avaliador de competitividade de

## Fontes
- **Internas:** TODO: fontes internas
- **Externas:** TODO: fontes externas
- **Não estruturadas:** TODO: fontes não estruturadas

## Entidades e atributos
| Entidade | Atributos-chave | Tipo |
|----------|-----------------|------|
| aluno | id, nome, status, data | estruturado |
| curso | id, nome, status, data | estruturado |
| matricula | id, nome, status, data | estruturado |
| avaliacao | id, nome, status, data | estruturado |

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
