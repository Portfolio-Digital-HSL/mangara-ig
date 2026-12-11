# Serviço de teleinterconsulta - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Serviço de teleinterconsulta**

## Example HealthcareService: Serviço de teleinterconsulta

Teleinterconsulta APOST RAPS oferecida pela UBS CENTRO.



## Resource Content

```json
{
  "resourceType" : "HealthcareService",
  "id" : "servico-teleinterconsulta",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"]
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
  }],
  "active" : true,
  "providedBy" : {
    "reference" : "Organization/organizacao-ubs",
    "display" : "UBS CENTRO"
  },
  "category" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
      "code" : "07",
      "display" : "Ambulatorial Especializada"
    }]
  }],
  "type" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "TELEICRAPS",
      "display" : "Teleinterconsulta APOST Raps"
    }]
  }],
  "name" : "Teleinterconsulta APOST RAPS",
  "telecom" : [{
    "system" : "email",
    "value" : "telessaude@exemplo.org.br",
    "use" : "work"
  }],
  "appointmentRequired" : false
}

```
