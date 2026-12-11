# responsavel-legal-pai - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **responsavel-legal-pai**

## Example RelatedPerson: responsavel-legal-pai

Pai e responsável legal da paciente.



## Resource Content

```json
{
  "resourceType" : "RelatedPerson",
  "id" : "responsavel-legal-pai",
  "meta" : {
    "profile" : ["https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-relatedperson"]
  },
  "identifier" : [{
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "TAX"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/cpf",
    "value" : "11144477735"
  }],
  "active" : true,
  "patient" : {
    "reference" : "Patient/paciente-crianca-contatos"
  },
  "relationship" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
      "code" : "GUARD",
      "display" : "guardian"
    }]
  },
  {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
      "code" : "FTH",
      "display" : "father"
    }]
  }],
  "name" : [{
    "use" : "official",
    "text" : "Roberto Lima"
  }]
}

```
