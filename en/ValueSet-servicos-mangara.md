# Serviços Mangará - v0.1.0

## ValueSet: Serviços Mangará 

 **References** 

* Included into [Serviço do Atendimento Mangará](ValueSet-servico-atendimento-mangara.md)
* [Agendamento Mangará](StructureDefinition-appointment-mangara.md)
* [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.md)
* [Horário de Agenda Mangará](StructureDefinition-slot-mangara.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "servicos-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara",
  "version" : "0.1.0",
  "name" : "ServicosMangaraVS",
  "title" : "Serviços Mangará",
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
  "description" : "Todos os códigos do CodeSystem Serviços Mangará (`HSL_Servicos`).",
  "compose" : {
    "include" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos"
    }]
  }
}

```
