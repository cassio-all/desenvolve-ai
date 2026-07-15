# Referência da API — Agenda de Clínicas médicas. Problema: pacientes ligam

Contrato REST do produto (o OpenAPI completo está em `specs/openapi.json`).

## Operações

| Método | Rota | operationId |
|---|---|---|
| GET | `/health` | health |
| GET | `/v1/consultas` | listConsultas |
| POST | `/v1/consultas` | createConsulta |
| GET | `/v1/consultas/{consultaId}` | getConsulta |
| PATCH | `/v1/consultas/{consultaId}` | updateConsulta |
| DELETE | `/v1/consultas/{consultaId}` | deleteConsulta |
| GET | `/v1/pacientes` | listPacientes |
| POST | `/v1/pacientes` | createPaciente |
| GET | `/v1/pacientes/{pacienteId}` | getPaciente |
| PATCH | `/v1/pacientes/{pacienteId}` | updatePaciente |
| DELETE | `/v1/pacientes/{pacienteId}` | deletePaciente |
| GET | `/v1/medicos` | listMedicos |
| POST | `/v1/medicos` | createMedico |
| GET | `/v1/medicos/{medicoId}` | getMedico |
| PATCH | `/v1/medicos/{medicoId}` | updateMedico |
| DELETE | `/v1/medicos/{medicoId}` | deleteMedico |
| GET | `/v1/horarios` | listHorarios |
| POST | `/v1/horarios` | createHorario |
| GET | `/v1/horarios/{horarioId}` | getHorario |
| PATCH | `/v1/horarios/{horarioId}` | updateHorario |
| DELETE | `/v1/horarios/{horarioId}` | deleteHorario |
| GET | `/v1/especialidades` | listEspecialidades |
| POST | `/v1/especialidades` | createEspecialidade |
| GET | `/v1/especialidades/{especialidadeId}` | getEspecialidade |
| PATCH | `/v1/especialidades/{especialidadeId}` | updateEspecialidade |
| DELETE | `/v1/especialidades/{especialidadeId}` | deleteEspecialidade |

## Exemplo — criar consulta

Requisição:
```http
POST /v1/consultas
Content-Type: application/json

{
  "nome": "Exemplo",
  "valor": 199.9
}
```

Resposta:
```http
HTTP/1.1 201 Created
Location: /v1/consultas/1
```

Erros seguem `application/problem+json` (RFC 9457).
