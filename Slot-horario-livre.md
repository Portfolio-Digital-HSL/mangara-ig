# Vaga livre - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Vaga livre**

## Example Slot: Vaga livre

Vaga livre de Teleinterconsulta APOST RAPS em 10/12/2026, das 08:00 às 08:45.



## Resource Content

```json
{
  "resourceType" : "Slot",
  "id" : "horario-livre",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"]
  },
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
      "display" : "Teleinterconsulta APOST Raps"
    }]
  }],
  "appointmentType" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v2-0276",
      "code" : "ROUTINE",
      "display" : "Routine appointment - default if not valued"
    }]
  },
  "schedule" : {
    "reference" : "Schedule/agenda-profissional"
  },
  "status" : "free",
  "start" : "2026-12-10T08:00:00-03:00",
  "end" : "2026-12-10T08:45:00-03:00"
}

```
