# Motivo do Cancelamento do Agendamento - v0.1.0

## CodeSystem: Motivo do Cancelamento do Agendamento 

This Code system is referenced in the definition of the following value sets:

* [Motivo do Cancelamento do Agendamento](ValueSet-motivo-cancelamento-agendamento.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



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
  "date" : "2026-12-14T10:18:28+00:00",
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
