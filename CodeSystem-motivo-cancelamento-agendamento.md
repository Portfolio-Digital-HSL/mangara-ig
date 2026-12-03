# Motivo do Cancelamento do Agendamento - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Motivo do Cancelamento do Agendamento**

## CodeSystem: Motivo do Cancelamento do Agendamento 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:ReasonAusenciaTele |

 
Motivos de cancelamento de um agendamento no Mangará Digital. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [Motivo do Cancelamento do Agendamento](ValueSet-motivo-cancelamento-agendamento.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "motivo-cancelamento-agendamento",
  "url" : "https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele",
  "version" : "0.1.0",
  "name" : "ReasonAusenciaTele",
  "title" : "Motivo do Cancelamento do Agendamento",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-03T10:15:30+00:00",
  "publisher" : "Hospital Sírio-Libanês",
  "contact" : [{
    "name" : "Hospital Sírio-Libanês",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.hsl.org.br"
    }]
  }],
  "description" : "Motivos de cancelamento de um agendamento no Mangará Digital.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "AG_INC",
    "display" : "Agendamento incorreto",
    "definition" : "O agendamento foi feito por engano (paciente, serviço, profissional ou horário errado)."
  },
  {
    "code" : "PROB_TEC",
    "display" : "Problemas Técnicos na Localidade",
    "definition" : "Problema técnico no local do paciente ou do profissional impediu o atendimento."
  },
  {
    "code" : "OUT_MOT",
    "display" : "Outros motivos",
    "definition" : "Outro motivo, descrito em `cancelationReason.text`."
  }]
}

```
