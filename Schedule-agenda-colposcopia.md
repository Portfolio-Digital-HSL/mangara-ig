# Agenda do local - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agenda do local**

## Example Schedule: Agenda do local

Agenda de colposcopia na UBSI Aldeia Boa Esperança, de 01/12/2026 a 31/12/2026.



## Resource Content

```json
{
  "resourceType" : "Schedule",
  "id" : "agenda-colposcopia",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"]
  },
  "active" : true,
  "actor" : [{
    "reference" : "HealthcareService/servico-colposcopia",
    "display" : "Colposcopia"
  },
  {
    "reference" : "Location/local-ubsi",
    "display" : "UBSI ALDEIA BOA ESPERANCA"
  }],
  "planningHorizon" : {
    "start" : "2026-12-01T08:00:00-03:00",
    "end" : "2026-12-31T23:59:59-03:00"
  },
  "comment" : "Agenda de colposcopia da UBSI Aldeia Boa Esperança"
}

```
