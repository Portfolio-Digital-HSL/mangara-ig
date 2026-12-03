# Bloqueio de agenda - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Bloqueio de agenda**

## Example Schedule: Bloqueio de agenda

Bloqueio da agenda do profissional Carlos Eduardo Pereira Lima de 22/12/2026 a 02/01/2027.



## Resource Content

```json
{
  "resourceType" : "Schedule",
  "id" : "bloqueio-agenda",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"]
  },
  "active" : true,
  "actor" : [{
    "reference" : "Practitioner/profissional-medico",
    "display" : "Carlos Eduardo Pereira Lima"
  },
  {
    "reference" : "PractitionerRole/vinculo-medico-ubs"
  }],
  "planningHorizon" : {
    "start" : "2026-12-22T00:00:00-03:00",
    "end" : "2027-01-02T23:59:59-03:00"
  },
  "comment" : "Bloqueio de Agenda"
}

```
