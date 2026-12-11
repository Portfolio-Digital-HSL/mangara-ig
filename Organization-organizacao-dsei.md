# Organização DSEI - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Organização DSEI**

## Example Organization: Organização DSEI

Distrito Sanitário Especial Indígena, com CNES e código do DSEI.



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "organizacao-dsei",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
  },
  "extension" : [{
    "url" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento",
        "code" : "DSEI",
        "display" : "Distrito Sanitário Especial Indígena"
      }]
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
    "value" : "9990010"
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "PRN"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/dsei",
    "value" : "99"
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
  "name" : "DSEI RIO VERDE",
  "alias" : ["DISTRITO SANITARIO ESPECIAL INDIGENA RIO VERDE"],
  "telecom" : [{
    "system" : "email",
    "value" : "dsei.rioverde@exemplo.org",
    "use" : "work"
  }],
  "address" : [{
    "use" : "work",
    "type" : "physical",
    "line" : ["AVENIDA DAS NACOES, 1500"],
    "city" : "MANAUS",
    "district" : "CENTRO",
    "state" : "AM",
    "postalCode" : "69005000",
    "country" : "BR"
  }],
  "contact" : [{
    "purpose" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/contactentity-type",
        "code" : "ADMIN",
        "display" : "Administrative"
      }]
    },
    "name" : {
      "text" : "Ana Paula Ferreira Lima"
    }
  }]
}

```
