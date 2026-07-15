# Modelo de dados — Problema, dor, impacto e urgência. Estratégia, OKR

Entidades do domínio, campos e regras.

## Nome
| Campo | Tipo | Obrigatório |
|---|---|---|
| id | integer | não |
| codigo | string | não |
| nome | string | sim |
| status | string | não |
| valor | number | sim |
| descricao | string | não |
| origem | string | não |
| projeto_id | string | não |

**Regras:** valor deve ser maior que zero; campos obrigatórios preenchidos: nome, valor

## Statu
| Campo | Tipo | Obrigatório |
|---|---|---|
| id | integer | não |
| codigo | string | não |
| nome | string | sim |
| status | string | não |
| valor | number | sim |
| descricao | string | não |
| origem | string | não |
| projeto_id | string | não |

**Regras:** valor deve ser maior que zero; campos obrigatórios preenchidos: nome, valor
