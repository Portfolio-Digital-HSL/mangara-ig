# Agenda do grupo terapêutico - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agenda do grupo terapêutico**

## Example Schedule: Agenda do grupo terapêutico

Agenda do grupo terapêutico, conduzido pela enfermeira de referência, de 01/11/2026 a 31/12/2026.



## Resource Content

```json
{
  "resourceType" : "Schedule",
  "id" : "agenda-grupo-terapeutico",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"]
  },
  "active" : true,
  "serviceCategory" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
      "code" : "05",
      "display" : "Atenção Psicossocial"
    }]
  }],
  "serviceType" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "GRRUTERAP",
      "display" : "Grupo Terapêutico APOST Raps"
    }]
  }],
  "actor" : [{
    "reference" : "HealthcareService/servico-grupo-terapeutico",
    "display" : "Grupo Terapêutico"
  },
  {
    "reference" : "Practitioner/profissional-enfermeira-nome-social"
  },
  {
    "reference" : "PractitionerRole/vinculo-enfermeira-agenda-dsei"
  }],
  "planningHorizon" : {
    "start" : "2026-11-01T07:00:00-03:00",
    "end" : "2026-12-31T20:00:00-03:00"
  }
}

```
