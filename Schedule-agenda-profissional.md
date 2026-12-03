# Agenda do profissional - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agenda do profissional**

## Example Schedule: Agenda do profissional

Agenda de teleinterconsulta do profissional Carlos Eduardo Pereira Lima, de 01/12/2026 a 15/12/2026.



## Resource Content

```json
{
  "resourceType" : "Schedule",
  "id" : "agenda-profissional",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"]
  },
  "active" : true,
  "serviceCategory" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
      "code" : "07",
      "display" : "Ambulatorial Especializada"
    }]
  }],
  "serviceType" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "TELEICRAPS",
      "display" : "Teleinterconsulta APOST RAPS"
    }]
  }],
  "actor" : [{
    "reference" : "HealthcareService/servico-teleinterconsulta",
    "display" : "Teleinterconsulta APOST RAPS"
  },
  {
    "reference" : "Practitioner/profissional-medico"
  },
  {
    "reference" : "PractitionerRole/vinculo-medico-ubs"
  }],
  "planningHorizon" : {
    "start" : "2026-12-01T07:00:00-03:00",
    "end" : "2026-12-15T20:00:00-03:00"
  }
}

```
