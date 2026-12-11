# Pesquisa NPS expirada automaticamente - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Pesquisa NPS expirada automaticamente**

## Extension: Pesquisa NPS expirada automaticamente 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:NpsExpiradaAutomaticamente |

Indica que o marcador da pesquisa NPS foi encerrado (`status = inactive`) por prazo, sem resposta.

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Marcador Mangará](StructureDefinition-flag-mangara.md)
* Examples for this Extension: [Flag/marcador-nps-expirada](Flag-marcador-nps-expirada.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-nps-flag-auto-expired.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-nps-flag-auto-expired.csv), [Excel](StructureDefinition-nps-flag-auto-expired.xlsx), [Schematron](StructureDefinition-nps-flag-auto-expired.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "nps-flag-auto-expired",
  "url" : "https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired",
  "version" : "0.1.0",
  "name" : "NpsExpiradaAutomaticamente",
  "title" : "Pesquisa NPS expirada automaticamente",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-11T12:25:28+00:00",
  "publisher" : "Hospital Sírio-Libanês",
  "contact" : [{
    "name" : "Hospital Sírio-Libanês",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.hsl.org.br"
    }]
  }],
  "description" : "Indica que o marcador da pesquisa NPS foi encerrado (`status = inactive`) por prazo, sem resposta.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Flag"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Pesquisa NPS expirada automaticamente",
      "definition" : "Indica que o marcador da pesquisa NPS foi encerrado (`status = inactive`) por prazo, sem resposta."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "boolean"
      }]
    }]
  }
}

```
