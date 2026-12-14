# Modalidade do Atendimento Mangará - v0.1.0

## ValueSet: Modalidade do Atendimento Mangará 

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
  "id" : "tipo-atendimento-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/tipo-atendimento-mangara",
  "version" : "0.1.0",
  "name" : "TipoAtendimentoMangaraVS",
  "title" : "Modalidade do Atendimento Mangará",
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
  "description" : "Modalidade do atendimento: as modalidades de telessaúde (`BRModalidadeTelessaude`) e os tipos de atendimento prestado (`BRAtendimentoPrestado`).",
  "compose" : {
    "include" : [{
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRModalidadeTelessaude"]
    },
    {
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRAtendimentoPrestado"]
    }]
  }
}

```
