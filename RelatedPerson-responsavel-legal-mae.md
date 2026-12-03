# responsavel-legal-mae - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **responsavel-legal-mae**

## Example RelatedPerson: responsavel-legal-mae

Mãe e responsável legal da paciente: o mesmo RelatedPerson leva GUARD e MTH.



## Resource Content

```json
{
  "resourceType" : "RelatedPerson",
  "id" : "responsavel-legal-mae",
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
    "value" : "39053344705"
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
      "code" : "MTH",
      "display" : "mother"
    }]
  }],
  "name" : [{
    "use" : "official",
    "text" : "Mariana Souza Lima"
  }],
  "telecom" : [{
    "system" : "phone",
    "value" : "81999998888",
    "use" : "mobile"
  }]
}

```
