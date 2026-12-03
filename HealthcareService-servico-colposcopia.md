# Serviço de colposcopia - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Serviço de colposcopia**

## Example HealthcareService: Serviço de colposcopia

Colposcopia oferecida pelo DSEI RIO VERDE no Polo Base e na unidade indígena.



## Resource Content

```json
{
  "resourceType" : "HealthcareService",
  "id" : "servico-colposcopia",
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
    "value" : "9990010"
  }],
  "active" : true,
  "providedBy" : {
    "reference" : "Organization/organizacao-dsei",
    "display" : "DSEI RIO VERDE"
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
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRTabelaSUS",
      "code" : "0211040029",
      "display" : "COLPOSCOPIA"
    }]
  }],
  "location" : [{
    "reference" : "Location/local-polo-base",
    "display" : "POLO BASE SAO JERONIMO"
  },
  {
    "reference" : "Location/local-ubsi",
    "display" : "UBSI ALDEIA BOA ESPERANCA"
  }],
  "name" : "Colposcopia"
}

```
