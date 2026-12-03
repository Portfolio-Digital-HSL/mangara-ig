# Organização do autor do marcador - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Organização do autor do marcador**

## Extension: Organização do autor do marcador 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:FlagAuthorOrganization |

Organização em nome da qual o marcador foi registrado: a unidade do profissional ou a instituição responsável pelo projeto.

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Marcador Mangará](StructureDefinition-flag-mangara.md)
* Examples for this Extension: [Flag/marcador-grupo-terapeutico](Flag-marcador-grupo-terapeutico.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-FlagAuthorOrganization.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-FlagAuthorOrganization.csv), [Excel](StructureDefinition-FlagAuthorOrganization.xlsx), [Schematron](StructureDefinition-FlagAuthorOrganization.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "FlagAuthorOrganization",
  "url" : "https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization",
  "version" : "0.1.0",
  "name" : "FlagAuthorOrganization",
  "title" : "Organização do autor do marcador",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-03T10:15:30+00:00",
  "publisher" : "Hospital Sírio-Libanês",
  "contact" : [{
    "name" : "Hospital Sírio-Libanês",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.hsl.org.br"
    }]
  }],
  "description" : "Organização em nome da qual o marcador foi registrado: a unidade do profissional ou a instituição responsável pelo projeto.",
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
      "short" : "Organização do autor do marcador",
      "definition" : "Organização em nome da qual o marcador foi registrado: a unidade do profissional ou a instituição responsável pelo projeto."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "comment" : "Referência à Organização Mangará, com `reference`. O `display` com o nome da organização é opcional.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
      }]
    },
    {
      "id" : "Extension.value[x].reference",
      "path" : "Extension.value[x].reference",
      "min" : 1
    }]
  }
}

```
