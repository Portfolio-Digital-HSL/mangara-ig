# Duração da consulta Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Duração da consulta Mangará**

## Extension: Duração da consulta Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/duracao-consulta-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:DuracaoConsultaMangara |

Duração padrão de cada consulta da agenda do profissional, em minutos (UCUM).

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Vínculo do Profissional Mangará](StructureDefinition-practitioner-role-mangara.md)
* Examples for this Extension: [PractitionerRole/vinculo-enfermeira-agenda-dsei](PractitionerRole-vinculo-enfermeira-agenda-dsei.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-duracao-consulta-mangara.json)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-duracao-consulta-mangara.csv), [Excel](StructureDefinition-duracao-consulta-mangara.xlsx), [Schematron](StructureDefinition-duracao-consulta-mangara.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "duracao-consulta-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/duracao-consulta-mangara",
  "version" : "0.1.0",
  "name" : "DuracaoConsultaMangara",
  "title" : "Duração da consulta Mangará",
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
  "description" : "Duração padrão de cada consulta da agenda do profissional, em minutos (UCUM).",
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
    "expression" : "PractitionerRole"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Duração da consulta Mangará",
      "definition" : "Duração padrão de cada consulta da agenda do profissional, em minutos (UCUM)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/duracao-consulta-mangara"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "Extension.value[x].value",
      "path" : "Extension.value[x].value",
      "min" : 1,
      "constraint" : [{
        "key" : "mangara-duracao-positiva",
        "severity" : "error",
        "human" : "A duração é um número inteiro de minutos maior que zero.",
        "expression" : "$this > 0 and $this.toString().matches('^[0-9]+$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/duracao-consulta-mangara"
      }]
    },
    {
      "id" : "Extension.value[x].unit",
      "path" : "Extension.value[x].unit",
      "fixedString" : "min"
    },
    {
      "id" : "Extension.value[x].system",
      "path" : "Extension.value[x].system",
      "min" : 1,
      "fixedUri" : "http://unitsofmeasure.org"
    },
    {
      "id" : "Extension.value[x].code",
      "path" : "Extension.value[x].code",
      "min" : 1,
      "fixedCode" : "min"
    }]
  }
}

```
