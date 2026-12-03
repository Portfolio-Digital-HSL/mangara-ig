# Enfermeira com nome social - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Enfermeira com nome social**

## Example Practitioner: Enfermeira com nome social

Enfermeira com COREN e nome social (use = usual).



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "profissional-enfermeira-nome-social",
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
    "value" : "98765432029"
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "RN"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/coren-am",
    "value" : "654321"
  }],
  "active" : true,
  "name" : [{
    "use" : "official",
    "text" : "Ana Beatriz Souza Rocha",
    "family" : "Rocha",
    "given" : ["Ana", "Beatriz", "Souza"]
  },
  {
    "use" : "usual",
    "text" : "Bia Rocha"
  }],
  "telecom" : [{
    "system" : "phone",
    "value" : "92988887777",
    "use" : "work"
  },
  {
    "system" : "email",
    "value" : "bia.rocha@exemplo.org",
    "use" : "work"
  }],
  "gender" : "female",
  "qualification" : [{
    "code" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
        "code" : "223505",
        "display" : "ENFERMEIRO"
      }],
      "text" : "ENFERMEIRO"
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
