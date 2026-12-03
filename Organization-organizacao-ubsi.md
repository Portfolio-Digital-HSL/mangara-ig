# Organização unidade indígena - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Organização unidade indígena**

## Example Organization: Organização unidade indígena

Unidade básica de saúde indígena vinculada ao Polo Base pela extensão memberof.



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "organizacao-ubsi",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
  },
  "extension" : [{
    "url" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-memberof",
    "valueReference" : {
      "reference" : "Organization/organizacao-polo-base",
      "display" : "POLO BASE SAO JERONIMO"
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
    "value" : "9990037"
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
  "name" : "UBSI ALDEIA BOA ESPERANCA",
  "alias" : ["UNIDADE BASICA DE SAUDE INDIGENA ALDEIA BOA ESPERANCA"],
  "address" : [{
    "use" : "work",
    "type" : "physical",
    "line" : ["ALDEIA BOA ESPERANCA, S/N"],
    "city" : "SAO GABRIEL DA CACHOEIRA",
    "district" : "ZONA RURAL",
    "state" : "AM",
    "postalCode" : "69750000",
    "country" : "BR"
  }]
}

```
