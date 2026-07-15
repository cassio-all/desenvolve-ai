# Especificação de Dados — {{nome_do_projeto}}

## Fontes
- **Internas:** {{ERP, planilhas...}}
- **Externas:** {{APIs parceiras...}}
- **Não estruturadas:** {{documentos, imagens...}}

## Entidades e atributos
| Entidade | Atributos-chave | Tipo |
|----------|-----------------|------|
| {{usuario}} | id, nome, email | estruturado |

## ETL / ELT
coleta → extração → limpeza → chunking → embeddings → carga

## Modelagem
- **Transacional (ER):** {{3FN}}
- **Analítico (dimensional):** {{star schema}}

## Disponibilização
- Ambiente: {{local | híbrido | nuvem}}
- Contratos de dados / SLAs de qualidade: {{...}}

## Governança / privacidade
- {{LGPD, mascaramento, linhagem}}
