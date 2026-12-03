# Médico - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Médico**

## Example Practitioner: Médico

Médico com CPF, CNS, CRM e CBO, endereço profissional e telefone.



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "profissional-medico",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"]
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
    "value" : "12345678062"
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "HC"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/cns",
    "value" : "700000000432118"
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "MD"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/crm-ba",
    "value" : "123456"
  }],
  "active" : true,
  "name" : [{
    "use" : "official",
    "text" : "Carlos Eduardo Pereira Lima",
    "family" : "Lima",
    "given" : ["Carlos", "Eduardo", "Pereira"]
  }],
  "telecom" : [{
    "system" : "phone",
    "value" : "71999990000",
    "use" : "work"
  },
  {
    "system" : "email",
    "value" : "carlos.lima@exemplo.org",
    "use" : "work"
  }],
  "address" : [{
    "use" : "work",
    "line" : ["Avenida Exemplo, 100"],
    "city" : "Salvador",
    "state" : "BA",
    "postalCode" : "40000000",
    "country" : "BR"
  }],
  "gender" : "male",
  "birthDate" : "1980-04-15",
  "qualification" : [{
    "code" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
        "code" : "225142",
        "display" : "MEDICO DA ESTRATEGIA DE SAUDE DA FAMILIA"
      }],
      "text" : "MEDICO DA ESTRATEGIA DE SAUDE DA FAMILIA"
    }
  }],
  "communication" : [{
    "coding" : [{
      "system" : "urn:ietf:bcp:47",
      "code" : "pt-BR"
    }]
  }]
}

```
