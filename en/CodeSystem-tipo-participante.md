# Tipo de Participante Mangará - v0.1.0

## CodeSystem: Tipo de Participante Mangará 

This Code system is referenced in the definition of the following value sets:

* [Papel do Participante do Agendamento Mangará](ValueSet-participante-agendamento-mangara.md)
* [Papel do Participante do Atendimento Mangará](ValueSet-participante-atendimento-mangara.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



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
  "date" : "2026-12-14T10:18:28+00:00",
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
