# Marcadores Mangará - v0.1.0

## ValueSet: Marcadores Mangará 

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
  "id" : "marcadores-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/marcadores-mangara",
  "version" : "0.1.0",
  "name" : "MarcadoresMangaraVS",
  "title" : "Marcadores Mangará",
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
  "description" : "Marcadores de questionário, elegibilidade, pesquisa de satisfação e registro administrativo, para `Flag.code`. Os marcadores de serviço usam o catálogo Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`).",
  "compose" : {
    "include" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores"
    },
    {
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador"
    }]
  }
}

```
