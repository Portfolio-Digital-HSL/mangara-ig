# Local da unidade indígena - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Local da unidade indígena**

## Example Location: Local da unidade indígena

Local físico da organização UBSI ALDEIA BOA ESPERANCA.



## Resource Content

```json
{
  "resourceType" : "Location",
  "id" : "local-ubsi",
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
    "value" : "9990037"
  }],
  "status" : "active",
  "name" : "UBSI ALDEIA BOA ESPERANCA",
  "mode" : "instance",
  "address" : {
    "use" : "work",
    "type" : "physical",
    "line" : ["ALDEIA BOA ESPERANCA, S/N"],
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
  "position" : {
    "longitude" : -67.08,
    "latitude" : -0.13
  },
  "managingOrganization" : {
    "reference" : "Organization/organizacao-ubsi",
    "display" : "UBSI ALDEIA BOA ESPERANCA"
  }
}

```
