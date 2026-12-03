# Agendamento de teleinterconsulta - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agendamento de teleinterconsulta**

## Example Appointment: Agendamento de teleinterconsulta

Teleinterconsulta agendada: especialista e profissional solicitante com a paciente, link da sala virtual e motivo codificado em CIAP-2.



## Resource Content

```json
{
  "resourceType" : "Appointment",
  "id" : "agendamento-teleinterconsulta",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"]
  },
  "status" : "booked",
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
  "reasonCode" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCIAP2",
      "code" : "P74",
      "display" : "Distúrbio ansioso/estado de ansiedade"
    }],
    "text" : "Distúrbio ansioso/estado de ansiedade"
  }],
  "description" : "Teleinterconsulta de psiquiatria",
  "start" : "2026-12-10T08:45:00-03:00",
  "end" : "2026-12-10T09:30:00-03:00",
  "minutesDuration" : 45,
  "slot" : [{
    "reference" : "Slot/horario-ocupado"
  }],
  "created" : "2026-12-01T13:20:00Z",
  "patientInstruction" : "https://meet.google.com/abc-defg-hij",
  "basedOn" : [{
    "reference" : "ServiceRequest/solicitacao-teleinterconsulta"
  }],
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
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRResponsabilidadeParticipante",
        "code" : "solicitante",
        "display" : "Profissional que solicitou o Contato Assistencial"
      }]
    }],
    "actor" : {
      "reference" : "Practitioner/profissional-enfermeira-nome-social"
    },
    "required" : "required",
    "status" : "accepted"
  },
  {
    "type" : [{
      "coding" : [{
        "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRResponsabilidadeParticipante",
        "code" : "solicitante",
        "display" : "Profissional que solicitou o Contato Assistencial"
      }]
    }],
    "actor" : {
      "reference" : "PractitionerRole/vinculo-enfermeira-agenda-dsei"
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
      "reference" : "Patient/paciente-cpf-cns"
    },
    "required" : "required",
    "status" : "needs-action"
  }]
}

```
