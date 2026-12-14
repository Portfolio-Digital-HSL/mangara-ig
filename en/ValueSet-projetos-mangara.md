# Projetos Mangará - v0.1.0

## ValueSet: Projetos Mangará 

 **References** 

* [Marcador Mangará](StructureDefinition-flag-mangara.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "projetos-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/projetos-mangara",
  "version" : "0.1.0",
  "name" : "ProjetosMangaraVS",
  "title" : "Projetos Mangará",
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
  "description" : "Projetos do Mangará Digital, para `Flag.category`.",
  "compose" : {
    "include" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos"
    }]
  }
}

```
