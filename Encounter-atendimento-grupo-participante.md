# Atendimento do participante do grupo - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Atendimento do participante do grupo**

## Example Encounter: Atendimento do participante do grupo

Atendimento de um participante na sessão de grupo terapêutico, ligado ao atendimento da sessão por partOf.



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "atendimento-grupo-participante",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"]
  },
  "status" : "finished",
  "class" : {
    "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
    "code" : "05",
    "display" : "Atenção Psicossocial"
  },
  "type" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeTelessaude",
      "code" : "Teleconsulta",
      "display" : "Teleconsulta"
    }]
  }],
  "serviceType" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "GRRUTERAP",
      "display" : "Grupo Terapêutico APOST Raps"
    }]
  },
  "priority" : {
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCaraterAtendimento",
      "code" : "03",
      "display" : "Consulta agendada"
    }]
  },
  "subject" : {
    "reference" : "Patient/paciente-somente-cns"
  },
  "period" : {
    "start" : "2026-10-21T14:00:00-03:00",
    "end" : "2026-10-21T15:30:00-03:00"
  },
  "hospitalization" : {
    "admitSource" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRProcedencia",
        "code" : "09",
        "display" : "Demanda espontânea"
      }]
    },
    "dischargeDisposition" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRMotivoDesfecho",
        "code" : "08",
        "display" : "Retorno"
      }]
    }
  },
  "serviceProvider" : {
    "reference" : "Organization/organizacao-ubs",
    "display" : "UBS CENTRO"
  },
  "partOf" : {
    "reference" : "Encounter/atendimento-grupo-sessao"
  }
}

```
