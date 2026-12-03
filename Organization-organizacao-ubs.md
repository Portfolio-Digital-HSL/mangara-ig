# Organização unidade básica - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Organização unidade básica**

## Example Organization: Organização unidade básica

Unidade básica de saúde com CNES, CNPJ, telefone e responsável administrativo.



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "organizacao-ubs",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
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
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "TAX"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/cnpj",
    "value" : "11222333000181"
  }],
  "active" : true,
  "type" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRTipoEstabelecimentoSaude",
      "code" : "2",
      "display" : "CENTRO DE SAUDE/UNIDADE BASICA"
    }],
    "text" : "CENTRO DE SAUDE/UNIDADE BASICA"
  }],
  "name" : "UBS CENTRO",
  "alias" : ["FUNDO MUNICIPAL DE SAUDE DE CIDADE EXEMPLO"],
  "telecom" : [{
    "system" : "phone",
    "value" : "8532001000",
    "use" : "work"
  },
  {
    "system" : "email",
    "value" : "ubs.centro@exemplo.org",
    "use" : "work"
  }],
  "address" : [{
    "use" : "work",
    "type" : "physical",
    "line" : ["RUA PRINCIPAL, 200"],
    "city" : "MARANGUAPE",
    "district" : "CENTRO",
    "state" : "CE",
    "postalCode" : "61940000",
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
      "text" : "Carlos Eduardo Souza Melo"
    }
  }]
}

```
