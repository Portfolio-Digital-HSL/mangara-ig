# Organização Polo Base - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Organização Polo Base**

## Example Organization: Organização Polo Base

Polo Base vinculado ao DSEI pela extensão memberof.



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "organizacao-polo-base",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
  },
  "extension" : [{
    "url" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento",
        "code" : "PoloBase",
        "display" : "Polo-base Saúde Indígena"
      }]
    }
  },
  {
    "url" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-memberof",
    "valueReference" : {
      "reference" : "Organization/organizacao-dsei",
      "display" : "DSEI RIO VERDE"
    }
  }],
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
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "PRN"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/polo-base",
    "value" : "9901"
  }],
  "active" : true,
  "type" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRTipoEstabelecimentoSaude",
      "code" : "72",
      "display" : "UNIDADE DE ATENCAO A SAUDE INDIGENA"
    }],
    "text" : "UNIDADE DE ATENCAO A SAUDE INDIGENA"
  }],
  "name" : "POLO BASE SAO JERONIMO",
  "alias" : ["POLO BASE SAO JERONIMO"],
  "address" : [{
    "use" : "work",
    "type" : "physical",
    "line" : ["RUA DA ALDEIA, S/N"],
    "city" : "SAO GABRIEL DA CACHOEIRA",
    "district" : "ZONA RURAL",
    "state" : "AM",
    "postalCode" : "69750000",
    "country" : "BR"
  }]
}

```
