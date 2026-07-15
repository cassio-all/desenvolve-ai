# Modelo de dados — CareerMatch AI

Entidades do domínio, campos e regras.

## Solicitante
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

## Ticket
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

## Comentario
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

## Sla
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
