# Agendamento cancelado - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agendamento cancelado**

## Example Appointment: Agendamento cancelado

Teleinterconsulta cancelada por agendamento incorreto, com o código e o texto do motivo; o horário volta a ficar livre.



## Resource Content

```json
{
  "resourceType" : "Appointment",
  "id" : "agendamento-cancelado",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"]
  },
  "status" : "cancelled",
  "cancelationReason" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele",
      "code" : "AG_INC",
      "display" : "Agendamento incorreto"
    }],
    "text" : "Paciente agendado no horário errado"
  },
  "serviceCategory" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
      "code" : "07",
      "display" : "Ambulatorial Especializada"
    }]
  }],
  "serviceType" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "TELEICRAPS",
      "display" : "Teleinterconsulta APOST RAPS"
    }]
  }],
  "appointmentType" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v2-0276",
      "code" : "ROUTINE",
      "display" : "Routine appointment - default if not valued"
    }]
  },
  "start" : "2026-12-10T08:00:00-03:00",
  "end" : "2026-12-10T08:45:00-03:00",
  "minutesDuration" : 45,
  "slot" : [{
    "reference" : "Slot/horario-livre"
  }],
  "created" : "2026-11-20T15:05:00Z",
  "participant" : [{
    "actor" : {
      "reference" : "HealthcareService/servico-teleinterconsulta"
    },
    "required" : "required",
    "status" : "accepted"
  },
  {
    "type" : [{
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRResponsabilidadeParticipante",
        "code" : "atendimento",
        "display" : "Profissional responsável pelo atendimento clínico Contato Assistencial"
      }]
    }],
    "actor" : {
      "reference" : "Practitioner/profissional-medico"
    },
    "required" : "required",
    "status" : "accepted"
  },
  {
    "type" : [{
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRResponsabilidadeParticipante",
        "code" : "atendimento",
        "display" : "Profissional responsável pelo atendimento clínico Contato Assistencial"
      }]
    }],
    "actor" : {
      "reference" : "PractitionerRole/vinculo-medico-ubs"
    },
    "required" : "required",
    "status" : "accepted"
  },
  {
    "type" : [{
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRTipoParticipante",
        "code" : "PCT",
        "display" : "Paciente"
      }]
    }],
    "actor" : {
      "reference" : "Patient/paciente-indigena-aldeia"
    },
    "required" : "required",
    "status" : "declined"
  }]
}

```
