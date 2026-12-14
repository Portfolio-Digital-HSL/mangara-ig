# Subtipo de Estabelecimento Mangará - v0.1.0

## ValueSet: Subtipo de Estabelecimento Mangará 

 **References** 

* [Organização Mangará](StructureDefinition-organization-mangara.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (Unknown Code System)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "subtipo-estabelecimento-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/subtipo-estabelecimento-mangara",
  "version" : "0.1.0",
  "name" : "SubtipoEstabelecimentoMangara",
  "title" : "Subtipo de Estabelecimento Mangará",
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
  "description" : "Subtipos de estabelecimento usados no Mangará Digital: o Distrito Sanitário Especial Indígena e o Polo-base, do CodeSystem nacional SubtipoEstabelecimento.",
  "compose" : {
    "include" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento",
      "concept" : [{
        "code" : "DSEI",
        "display" : "Distrito Sanitário Especial Indígena"
      },
      {
        "code" : "PoloBase",
        "display" : "Polo-base Saúde Indígena"
      }]
    }]
  }
}

```
