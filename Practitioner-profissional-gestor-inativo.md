# Profissional de gestão inativo - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Profissional de gestão inativo**

## Example Practitioner: Profissional de gestão inativo

Profissional de gestão sem conselho, identificado só pelo CPF, inativo.



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "profissional-gestor-inativo",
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
    "value" : "11122233043"
  }],
  "active" : false,
  "name" : [{
    "use" : "official",
    "text" : "Marcos Antonio Ferreira",
    "family" : "Ferreira",
    "given" : ["Marcos", "Antonio"]
  }],
  "telecom" : [{
    "system" : "phone",
    "value" : "7133334444",
    "use" : "work"
  },
  {
    "system" : "email",
    "value" : "marcos.ferreira@exemplo.org",
    "use" : "work"
  }],
  "gender" : "male",
  "qualification" : [{
    "code" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
        "code" : "252105",
        "display" : "ADMINISTRADOR"
      }],
      "text" : "ADMINISTRADOR"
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
