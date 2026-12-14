# Papel do Participante do Agendamento Mangará - v0.1.0

## ValueSet: Papel do Participante do Agendamento Mangará 

 **References** 

* [Agendamento Mangará](StructureDefinition-appointment-mangara.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (Unknown Code System)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "participante-agendamento-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/participante-agendamento-mangara",
  "version" : "0.1.0",
  "name" : "ParticipanteAgendamentoMangaraVS",
  "title" : "Papel do Participante do Agendamento Mangará",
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
  "description" : "Papel do participante no agendamento: `PCT` (paciente) do `BRTipoParticipante`, os papéis de profissional do `BRResponsabilidadeParticipante` e os do CodeSystem Tipo de Participante Mangará.",
  "compose" : {
    "include" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRTipoParticipante",
      "concept" : [{
        "code" : "PCT",
        "display" : "Paciente"
      }]
    },
    {
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRResponsabilidadeParticipante"]
    },
    {
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/TipoParticipante"
    }]
  }
}

```
