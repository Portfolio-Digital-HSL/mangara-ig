# Vínculo encerrado - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Vínculo encerrado**

## Example PractitionerRole: Vínculo encerrado

Vínculo encerrado (active = false, com period.end) do profissional de gestão.



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "vinculo-gestor-encerrado",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"]
  },
  "active" : false,
  "period" : {
    "start" : "2026-01-05",
    "end" : "2026-10-30"
  },
  "practitioner" : {
    "reference" : "Practitioner/profissional-gestor-inativo",
    "display" : "Marcos Antonio Ferreira"
  },
  "organization" : {
    "reference" : "Organization/organizacao-polo-base",
    "display" : "POLO BASE SAO JERONIMO"
  },
  "code" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
      "code" : "252105",
      "display" : "ADMINISTRADOR"
    }],
    "text" : "ADMINISTRADOR"
  }],
  "healthcareService" : [{
    "display" : "Teleconsultoria"
  }]
}

```
