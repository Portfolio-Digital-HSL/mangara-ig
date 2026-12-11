# paciente-crianca-contatos - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **paciente-crianca-contatos**

## Example Patient: paciente-crianca-contatos

Criança de 7 anos com a mãe e dois contatos de emergência (a avó e uma vizinha). Os responsáveis legais (mãe e pai) são os RelatedPerson responsavel-legal-mae e responsavel-legal-pai.



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "paciente-crianca-contatos",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"]
  },
  "extension" : [{
    "url" : "https://ips.saude.gov.br/fhir/StructureDefinition/raca-br-ips",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRRacaCor",
        "code" : "03",
        "display" : "Parda"
      }]
    }
  }],
  "identifier" : [{
    "use" : "official",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "TAX"
      }]
    },
    "system" : "https://saude.gov.br/fhir/sid/cpf",
    "value" : "52998224725"
  }],
  "name" : [{
    "use" : "official",
    "text" : "Ana Clara Souza Lima",
    "family" : "Lima",
    "given" : ["Ana", "Clara", "Souza"]
  }],
  "gender" : "female",
  "birthDate" : "2019-03-10",
  "address" : [{
    "use" : "home",
    "type" : "physical",
    "city" : "Caruaru",
    "state" : "PE",
    "postalCode" : "55000000",
    "country" : "BR",
    "period" : {
      "start" : "2025-03-01T08:00:00-03:00"
    }
  }],
  "contact" : [{
    "relationship" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
        "code" : "MTH",
        "display" : "mother"
      }]
    }],
    "name" : {
      "text" : "Mariana Souza Lima"
    }
  },
  {
    "relationship" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0131",
        "code" : "C",
        "display" : "Emergency Contact"
      }]
    },
    {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
        "code" : "GRMTH",
        "display" : "grandmother"
      }]
    }],
    "name" : {
      "text" : "Helena Souza"
    },
    "telecom" : [{
      "system" : "phone",
      "value" : "81988887777",
      "use" : "mobile"
    }]
  },
  {
    "relationship" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0131",
        "code" : "C",
        "display" : "Emergency Contact"
      }]
    },
    {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
        "code" : "NBOR",
        "display" : "neighbor"
      }]
    }],
    "name" : {
      "text" : "Joana Ferreira"
    },
    "telecom" : [{
      "system" : "phone",
      "value" : "81977776666",
      "use" : "mobile"
    }]
  }]
}

```
