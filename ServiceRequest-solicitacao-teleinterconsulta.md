# Solicitação de teleinterconsulta - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Solicitação de teleinterconsulta**

## Example ServiceRequest: Solicitação de teleinterconsulta

Solicitação de teleinterconsulta em saúde mental feita pela enfermeira de referência para o paciente.



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "solicitacao-teleinterconsulta",
  "status" : "completed",
  "intent" : "order",
  "code" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "TELEICRAPS",
      "display" : "Teleinterconsulta APOST Raps"
    }]
  },
  "subject" : {
    "reference" : "Patient/paciente-cpf-cns"
  },
  "authoredOn" : "2026-11-28T10:00:00-03:00",
  "requester" : {
    "reference" : "PractitionerRole/vinculo-enfermeira-agenda-dsei"
  },
  "reasonCode" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCIAP2",
      "code" : "P74",
      "display" : "Distúrbio ansioso/estado de ansiedade"
    }],
    "text" : "Distúrbio ansioso/estado de ansiedade"
  }]
}

```
