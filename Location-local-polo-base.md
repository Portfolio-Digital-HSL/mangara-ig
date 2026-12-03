# Local do Polo Base - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Local do Polo Base**

## Example Location: Local do Polo Base

Local físico da organização POLO BASE SAO JERONIMO.



## Resource Content

```json
{
  "resourceType" : "Location",
  "id" : "local-polo-base",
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
    "value" : "9990029"
  }],
  "status" : "active",
  "name" : "POLO BASE SAO JERONIMO",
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
    "line" : ["RUA DA ALDEIA, S/N"],
    "city" : "SAO GABRIEL DA CACHOEIRA",
    "district" : "ZONA RURAL",
    "state" : "AM",
    "postalCode" : "69750000",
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
    "reference" : "Organization/organizacao-polo-base",
    "display" : "POLO BASE SAO JERONIMO"
  }
}

```
