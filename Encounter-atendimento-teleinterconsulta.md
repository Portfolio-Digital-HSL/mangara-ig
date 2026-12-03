# Atendimento de teleinterconsulta - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Atendimento de teleinterconsulta**

## Example Encounter: Atendimento de teleinterconsulta

Teleinterconsulta do Telenordeste, com o médico de referência da UBS, o especialista e um teleconsultor secundário; conduta: retorno com o profissional de referência.



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "atendimento-teleinterconsulta",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"]
  },
  "status" : "finished",
  "class" : {
    "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
    "code" : "07",
    "display" : "Ambulatorial Especializada"
  },
  "type" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeTelessaude",
      "code" : "Teleinterconsulta",
      "display" : "Teleinterconsulta"
    }]
  }],
  "serviceType" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "TELEICTELENORDESTE",
      "display" : "Teleinterconsulta Telenordeste"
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
    "reference" : "Patient/paciente-cpf-cns"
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
        "value" : "700000000000101"
      },
      "display" : "CARLA MENDES ROCHA"
    }
  },
  {
    "type" : [{
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRResponsabilidadeParticipante",
        "code" : "solicitante",
        "display" : "Profissional que solicitou o Contato Assistencial"
      }]
    }],
    "individual" : {
      "identifier" : {
        "system" : "https://saude.gov.br/fhir/sid/cns",
        "value" : "700000000000202"
      },
      "display" : "PAULO HENRIQUE LIMA"
    }
  },
  {
    "type" : [{
      "coding" : [{
        "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/TipoParticipante",
        "code" : "TECSEC",
        "display" : "Teleconsultor secundário"
      }]
    }],
    "individual" : {
      "identifier" : {
        "system" : "https://saude.gov.br/fhir/sid/cns",
        "value" : "700000000000303"
      },
      "display" : "RENATA SOUZA PRADO"
    }
  }],
  "period" : {
    "start" : "2026-10-14T09:00:00-03:00",
    "end" : "2026-10-14T09:40:00-03:00"
  },
  "reasonCode" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCIAP2",
      "code" : "T90",
      "display" : "Diabetes não insulino-dependente"
    }]
  }],
  "hospitalization" : {
    "admitSource" : {
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRProcedencia",
        "code" : "12",
        "display" : "Demanda referenciada"
      }]
    },
    "dischargeDisposition" : {
      "coding" : [{
        "system" : "https://mangaradigital.org/fhir/mangara/CodeSystem/conduta-teleinterconsulta",
        "code" : "retorno-referencia",
        "display" : "Retorno para consulta presencial com profissional de referência"
      }]
    }
  },
  "serviceProvider" : {
    "reference" : "Organization/organizacao-ubs",
    "display" : "UBS CENTRO"
  }
}

```
