# Motivo do Cancelamento do Agendamento - v0.1.0

## ValueSet: Motivo do Cancelamento do Agendamento 

 **References** 

* [Agendamento Mangará](StructureDefinition-appointment-mangara.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "motivo-cancelamento-agendamento",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/motivo-cancelamento-agendamento",
  "version" : "0.1.0",
  "name" : "CancelamentoAgendamentoMangaraVS",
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
  "description" : "Todos os códigos do CodeSystem Motivo do Cancelamento do Agendamento (`ReasonAusenciaTele`).",
  "compose" : {
    "include" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele"
    }]
  }
}

```
