# Marcador de triagem respondida - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Marcador de triagem respondida**

## Example Flag: Marcador de triagem respondida

Triagem do APOST RAPS respondida pelo paciente.



## Resource Content

```json
{
  "resourceType" : "Flag",
  "id" : "marcador-triagem-apost",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"]
  },
  "identifier" : [{
    "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores",
    "value" : "APOST-TRIAGEM"
  }],
  "status" : "active",
  "category" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos",
      "code" : "APOST",
      "display" : "APOST RAPS"
    }],
    "text" : "APOST RAPS"
  }],
  "code" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores",
      "code" : "APOST-TRIAGEM",
      "display" : "Triagem APOST respondida"
    }],
    "text" : "Triagem APOST respondida"
  },
  "subject" : {
    "reference" : "Patient/paciente-cpf-cns"
  },
  "period" : {
    "start" : "2026-06-16T20:40:19-03:00",
    "end" : "2026-06-16T20:44:05-03:00"
  }
}

```
