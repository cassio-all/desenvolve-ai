# Referência da API — quero criar um avaliador de competitividade de

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` | health |
| GET | `/v1/alunos` | listAlunos |
| POST | `/v1/alunos` | createAluno |
| GET | `/v1/alunos/{alunoId}` | getAluno |
| PATCH | `/v1/alunos/{alunoId}` | updateAluno |
| DELETE | `/v1/alunos/{alunoId}` | deleteAluno |
| GET | `/v1/cursos` | listCursos |
| POST | `/v1/cursos` | createCurso |
| GET | `/v1/cursos/{cursoId}` | getCurso |
| PATCH | `/v1/cursos/{cursoId}` | updateCurso |
| DELETE | `/v1/cursos/{cursoId}` | deleteCurso |
| GET | `/v1/matriculas` | listMatriculas |
| POST | `/v1/matriculas` | createMatricula |
| GET | `/v1/matriculas/{matriculaId}` | getMatricula |
| PATCH | `/v1/matriculas/{matriculaId}` | updateMatricula |
| DELETE | `/v1/matriculas/{matriculaId}` | deleteMatricula |
| GET | `/v1/avaliacaos` | listAvaliacaos |
| POST | `/v1/avaliacaos` | createAvaliacao |
| GET | `/v1/avaliacaos/{avaliacaoId}` | getAvaliacao |
| PATCH | `/v1/avaliacaos/{avaliacaoId}` | updateAvaliacao |
| DELETE | `/v1/avaliacaos/{avaliacaoId}` | deleteAvaliacao |

## Exemplo — criar aluno

Requisição:
```http
POST /v1/alunos
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/alunos/1
```

Erros seguem `application/problem+json` (RFC 9457).
