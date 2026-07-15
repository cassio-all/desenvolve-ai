# API Security Specification

## 1. Propósito

Definir controles mínimos de segurança para APIs externas, internas, BFFs, eventos e webhooks.

## 2. Controles mínimos

- TLS obrigatório.
- Autenticação explícita.
- Autorização por operação e recurso.
- Validação de entrada.
- Saída filtrada por permissão.
- Rate limit e quota.
- Proteção contra abuso de recursos.
- Logs sem segredos.
- Auditoria para operações sensíveis.
- Gestão de secrets fora do código.

## 3. Autenticação

Padrões permitidos:

- OAuth2 Client Credentials para machine-to-machine.
- Authorization Code + PKCE para user-facing apps.
- OIDC para identidade de usuário.
- mTLS para integrações de alta confiança.
- API keys apenas para identificação simples, nunca como autorização robusta isolada.

## 4. Autorização

Verificar:

- escopo;
- role;
- tenant;
- ownership do recurso;
- política de domínio;
- contexto de risco quando aplicável.

## 5. Proteção BOLA

Nunca confiar apenas em path param:

```text
GET /customers/{customerId}
```

Valide que o principal autenticado tem direito sobre `customerId`.

## 6. Proteção mass assignment

Não aceite campos sensíveis no request:

```json
{
  "role": "admin",
  "isVerified": true,
  "creditLimit": 999999
}
```

Use DTOs específicos por operação e bloqueie propriedades extras.

## 7. Dados sensíveis

Classifique campos:

- Public.
- Internal.
- Confidential.
- Restricted.
- PII.
- Financial.
- Health.
- Secrets.

## 8. Logging

Nunca logar:

- Authorization header;
- refresh/access tokens;
- passwords;
- private keys;
- documentos pessoais sem mascaramento;
- payloads completos de pagamento ou saúde.

## 9. Security review output

Todo review deve produzir:

- achados por severidade;
- endpoints afetados;
- impacto;
- correção recomendada;
- teste de regressão;
- decisão: block/approve.
