# Modelo de dados — Problema, dor, impacto, urgencia, estrategia, OKR, crescimen

Entidades do domínio, campos e regras.

## Reembolso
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

## Despesa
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

## Colaborador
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
