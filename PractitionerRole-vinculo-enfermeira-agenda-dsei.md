# Vínculo com agenda no DSEI - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Vínculo com agenda no DSEI**

## Example PractitionerRole: Vínculo com agenda no DSEI

Vínculo com agenda: enfermeira no DSEI, com local, horários, bloqueio e duração da consulta.



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "vinculo-enfermeira-agenda-dsei",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"]
  },
  "extension" : [{
    "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/duracao-consulta-mangara",
    "valueQuantity" : {
      "value" : 30,
      "unit" : "min",
      "system" : "http://unitsofmeasure.org",
      "code" : "min"
    }
  }],
  "active" : true,
  "period" : {
    "start" : "2026-06-01"
  },
  "practitioner" : {
    "reference" : "Practitioner/profissional-enfermeira-nome-social",
    "display" : "Bia Rocha"
  },
  "organization" : {
    "reference" : "Organization/organizacao-dsei",
    "display" : "DSEI RIO VERDE"
  },
  "code" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
      "code" : "223505",
      "display" : "ENFERMEIRO"
    }],
    "text" : "ENFERMEIRO"
  }],
  "location" : [{
    "reference" : "Location/local-dsei",
    "display" : "DSEI RIO VERDE"
  }],
  "healthcareService" : [{
    "display" : "Teleinterconsulta"
  }],
  "availableTime" : [{
    "daysOfWeek" : ["mon", "wed"],
    "availableStartTime" : "08:00:00",
    "availableEndTime" : "12:00:00"
  },
  {
    "daysOfWeek" : ["fri"],
    "availableStartTime" : "14:00:00",
    "availableEndTime" : "17:30:00"
  }],
  "notAvailable" : [{
    "description" : "Feriado",
    "during" : {
      "start" : "2026-12-25T00:00:00-03:00",
      "end" : "2026-12-25T23:59:59-03:00"
    }
  }]
}

```
