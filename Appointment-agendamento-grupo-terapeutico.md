# Agendamento de grupo terapêutico - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agendamento de grupo terapêutico**

## Example Appointment: Agendamento de grupo terapêutico

Sessão de grupo terapêutico atendida, com dois pacientes, a profissional e o seu vínculo.



## Resource Content

```json
{
  "resourceType" : "Appointment",
  "id" : "agendamento-grupo-terapeutico",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"]
  },
  "status" : "fulfilled",
  "serviceCategory" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial",
      "code" : "05",
      "display" : "Atenção Psicossocial"
    }]
  }],
  "serviceType" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "GRRUTERAP",
      "display" : "Grupo Terapêutico APOST Raps"
    }]
  }],
  "appointmentType" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v2-0276",
      "code" : "ROUTINE",
      "display" : "Routine appointment - default if not valued"
    }]
  },
  "description" : "Grupo terapêutico - sessão semanal",
  "start" : "2026-11-25T14:00:00-03:00",
  "end" : "2026-11-25T15:30:00-03:00",
  "minutesDuration" : 90,
  "slot" : [{
    "reference" : "Slot/horario-grupo-terapeutico"
  }],
  "created" : "2026-11-10T12:00:00Z",
  "patientInstruction" : "https://meet.google.com/klm-nopq-rst",
  "participant" : [{
    "actor" : {
      "reference" : "HealthcareService/servico-grupo-terapeutico"
    },
    "status" : "accepted"
  },
  {
    "actor" : {
      "reference" : "Practitioner/profissional-enfermeira-nome-social"
    },
    "status" : "accepted"
  },
  {
    "actor" : {
      "reference" : "PractitionerRole/vinculo-enfermeira-agenda-dsei"
    },
    "status" : "accepted"
  },
  {
    "actor" : {
      "reference" : "Patient/paciente-portal-nome-social"
    },
    "status" : "accepted"
  },
  {
    "actor" : {
      "reference" : "Patient/paciente-somente-cns"
    },
    "status" : "accepted"
  }]
}

```
