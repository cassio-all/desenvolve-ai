# Modelo de dados — Portal de Reembolsos. Problema: colaboradores perdem horas

Entidades do domínio, campos e regras.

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

## Solicitacao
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

## Aprovacao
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

## Anexo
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
