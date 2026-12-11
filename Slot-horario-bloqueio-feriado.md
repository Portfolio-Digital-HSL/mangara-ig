# Bloqueio de feriado - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Bloqueio de feriado**

## Example Slot: Bloqueio de feriado

Bloqueio da agenda no feriado de 25/12/2026.



## Resource Content

```json
{
  "resourceType" : "Slot",
  "id" : "horario-bloqueio-feriado",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"]
  },
  "schedule" : {
    "reference" : "Schedule/bloqueio-agenda"
  },
  "status" : "busy-unavailable",
  "start" : "2026-12-25T06:00:00-03:00",
  "end" : "2026-12-25T23:00:00-03:00",
  "comment" : "Feriado"
}

```
