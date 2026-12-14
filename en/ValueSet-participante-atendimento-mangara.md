# Papel do Participante do Atendimento Mangará - v0.1.0

## ValueSet: Papel do Participante do Atendimento Mangará 

 **References** 

* [Atendimento Mangará](StructureDefinition-encounter-mangara.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (Unsupported Code System Version)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "participante-atendimento-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/participante-atendimento-mangara",
  "version" : "0.1.0",
  "name" : "ParticipanteAtendimentoMangaraVS",
  "title" : "Papel do Participante do Atendimento Mangará",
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
  "description" : "Papel do profissional no atendimento: os códigos nacionais (`BRResponsabilidadeParticipante`) e os do CodeSystem Tipo de Participante Mangará.",
  "compose" : {
    "include" : [{
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRResponsabilidadeParticipante"]
    },
    {
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/TipoParticipante"
    }]
  }
}

```
