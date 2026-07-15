# Modelo de dados — Problema, dor, impacto e urgência. Estratégia, OKR

Entidades do domínio, campos e regras.

## Usuario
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
| email | string | sim |
| papel | string | não |

**Regras:** valor deve ser maior que zero; campos obrigatórios preenchidos: nome, valor, email

## Item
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

## Transacao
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
| referencia | string | não |
| prioridade | string | não |

**Regras:** valor deve ser maior que zero; campos obrigatórios preenchidos: nome, valor
