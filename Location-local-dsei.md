# Local do DSEI - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Local do DSEI**

## Example Location: Local do DSEI

Local físico da organização DSEI RIO VERDE.



## Resource Content

```json
{
  "resourceType" : "Location",
  "id" : "local-dsei",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"]
  },
  "identifier" : [{
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "PRN"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/cnes",
    "value" : "9990010"
  }],
  "status" : "active",
  "name" : "DSEI RIO VERDE",
  "mode" : "instance",
  "type" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRServicoEspecializado",
      "code" : "152",
      "display" : "ATENCAO A SAUDE DE POPULACOES INDIGENAS"
    }]
  }],
  "address" : {
    "use" : "work",
    "type" : "physical",
    "line" : ["AVENIDA DAS NACOES, 1500"],
    "city" : "MANAUS",
    "district" : "CENTRO",
    "state" : "AM",
    "postalCode" : "69005000",
    "country" : "BR"
  },
  "physicalType" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/location-physical-type",
      "code" : "bu",
      "display" : "Building"
    }]
  },
  "managingOrganization" : {
    "reference" : "Organization/organizacao-dsei",
    "display" : "DSEI RIO VERDE"
  }
}

```
