# Projetos Mangará - v0.1.0

## CodeSystem: Projetos Mangará 

This Code system is referenced in the definition of the following value sets:

* [Projetos Mangará](ValueSet-projetos-mangara.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "Mangara-Projetos",
  "url" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos",
  "version" : "0.1.0",
  "name" : "Mangara_Projetos",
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
  "description" : "Projetos assistenciais do Mangará Digital. Usado em `Flag.category` para indicar o projeto a que o marcador pertence.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 4,
  "concept" : [{
    "code" : "APOST",
    "display" : "APOST RAPS",
    "definition" : "Programa APOST RAPS, de atenção psicossocial."
  },
  {
    "code" : "TELENORDESTE",
    "display" : "Telenordeste",
    "definition" : "Projeto de telessaúde Telenordeste."
  },
  {
    "code" : "CED",
    "display" : "CED",
    "definition" : "Projeto de telessaúde CED."
  },
  {
    "code" : "CICLOS",
    "display" : "Acolhe Mais",
    "definition" : "Projeto Acolhe Mais."
  }]
}

```
