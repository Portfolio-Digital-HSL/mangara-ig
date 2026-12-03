# Tipo de Participante Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Tipo de Participante Mangará**

## CodeSystem: Tipo de Participante Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/CodeSystem/TipoParticipante | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:TipoParticipante |

 
Papéis de profissionais no atendimento que não constam do ValueSet nacional `BRResponsabilidadeParticipante`. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [Papel do Participante do Agendamento Mangará](ValueSet-participante-agendamento-mangara.md)
* [Papel do Participante do Atendimento Mangará](ValueSet-participante-atendimento-mangara.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "tipo-participante",
  "url" : "https://mangara.hsl.org.br/fhir/CodeSystem/TipoParticipante",
  "version" : "0.1.0",
  "name" : "TipoParticipante",
  "title" : "Tipo de Participante Mangará",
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
  "description" : "Papéis de profissionais no atendimento que não constam do ValueSet nacional `BRResponsabilidadeParticipante`.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "TECSEC",
    "display" : "Teleconsultor secundário",
    "definition" : "Teleconsultor secundário, participante do atendimento ao lado do profissional responsável."
  }]
}

```
