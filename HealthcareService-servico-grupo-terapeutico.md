# Serviço de grupo terapêutico - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Serviço de grupo terapêutico**

## Example HealthcareService: Serviço de grupo terapêutico

Grupo terapêutico presencial da UBS CENTRO, às terças-feiras.



## Resource Content

```json
{
  "resourceType" : "HealthcareService",
  "id" : "servico-grupo-terapeutico",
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
      "code" : "05",
      "display" : "Atenção Psicossocial"
    }]
  }],
  "type" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "GRRUTERAP",
      "display" : "Grupo Terapêutico APOST Raps"
    }]
  }],
  "specialty" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
      "code" : "251510",
      "display" : "Psicólogo clínico"
    }]
  }],
  "location" : [{
    "reference" : "Location/local-ubs",
    "display" : "UBS CENTRO"
  }],
  "name" : "Grupo Terapêutico - Terça",
  "telecom" : [{
    "system" : "phone",
    "value" : "8533330000",
    "use" : "work"
  }],
  "appointmentRequired" : true,
  "availableTime" : [{
    "daysOfWeek" : ["tue"],
    "availableStartTime" : "14:00:00",
    "availableEndTime" : "16:00:00"
  }],
  "availabilityExceptions" : "Não há atendimento em feriados nacionais."
}

```
