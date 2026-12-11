# Vaga do grupo terapêutico - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Vaga do grupo terapêutico**

## Example Slot: Vaga do grupo terapêutico

Vaga ocupada pela sessão semanal do grupo terapêutico em 25/11/2026, das 14:00 às 15:30.



## Resource Content

```json
{
  "resourceType" : "Slot",
  "id" : "horario-grupo-terapeutico",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"]
  },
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
  "appointmentType" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v2-0276",
      "code" : "ROUTINE",
      "display" : "Routine appointment - default if not valued"
    }]
  },
  "schedule" : {
    "reference" : "Schedule/agenda-grupo-terapeutico"
  },
  "status" : "busy",
  "start" : "2026-11-25T14:00:00-03:00",
  "end" : "2026-11-25T15:30:00-03:00"
}

```
