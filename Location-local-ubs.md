# Local da unidade básica - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Local da unidade básica**

## Example Location: Local da unidade básica

Local físico da organização UBS CENTRO.



## Resource Content

```json
{
  "resourceType" : "Location",
  "id" : "local-ubs",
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
    "value" : "9990045"
  }],
  "status" : "active",
  "name" : "UBS CENTRO",
  "mode" : "instance",
  "address" : {
    "use" : "work",
    "type" : "physical",
    "line" : ["RUA PRINCIPAL, 200"],
    "city" : "MARANGUAPE",
    "district" : "CENTRO",
    "state" : "CE",
    "postalCode" : "61940000",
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
    "reference" : "Organization/organizacao-ubs",
    "display" : "UBS CENTRO"
  }
}

```
