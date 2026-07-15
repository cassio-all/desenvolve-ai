# Especificação de Dados — Agenda de Clínicas médicas. Problema: pacientes ligam

## Fontes
- **Internas:** Consultas, pacientes, médicos, horários, especialidades.
- **Externas:** TODO: fontes externas
- **Não estruturadas:** TODO: fontes não estruturadas

## Entidades e atributos
| Entidade | Atributos-chave | Tipo |
|----------|-----------------|------|
| consulta | id, data, horario, status, responsavel | estruturado |
| paciente | id, nome, email, documento | estruturado |
| medico | id, nome, status, data | estruturado |
| horario | id, nome, status, data | estruturado |
| especialidade | id, nome, status, data | estruturado |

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
