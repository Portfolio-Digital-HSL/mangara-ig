# Serviço do Atendimento Mangará - v0.1.0

## ValueSet: Serviço do Atendimento Mangará 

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
  "id" : "servico-atendimento-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/servico-atendimento-mangara",
  "version" : "0.1.0",
  "name" : "ServicoAtendimentoMangaraVS",
  "title" : "Serviço do Atendimento Mangará",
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
  "description" : "Serviço do atendimento: o catálogo de serviços Mangará e os serviços especializados nacionais (`BRServicoEspecializado`).",
  "compose" : {
    "include" : [{
      "valueSet" : ["https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara"]
    },
    {
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRServicoEspecializado"]
    }]
  }
}

```
