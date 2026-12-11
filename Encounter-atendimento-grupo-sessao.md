# Atendimento da sessão de grupo - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Atendimento da sessão de grupo**

## Example Encounter: Atendimento da sessão de grupo

Sessão de grupo terapêutico por teleconsulta. O atendimento aponta para o grupo de participantes; cada participante tem o seu atendimento, ligado a este por partOf.



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "atendimento-grupo-sessao",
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
    "reference" : "Group/grupo-terapeutico",
    "display" : "Grupo terapêutico de quarta-feira"
  },
  "participant" : [{
    "type" : [{
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRResponsabilidadeParticipante",
        "code" : "atendimento",
        "display" : "Profissional responsável pelo atendimento clínico Contato Assistencial"
      }]
    }],
    "individual" : {
      "identifier" : {
        "system" : "https://saude.gov.br/fhir/sid/cns",
        "value" : "700000000000404"
      },
      "display" : "MARINA COSTA VIEIRA"
    }
  }],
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
  }
}

```
