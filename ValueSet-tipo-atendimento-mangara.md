# Modalidade do Atendimento Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Modalidade do Atendimento Mangará**

## ValueSet: Modalidade do Atendimento Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/ValueSet/tipo-atendimento-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:TipoAtendimentoMangaraVS |

 
Modalidade do atendimento: as modalidades de telessaúde (`BRModalidadeTelessaude`) e os tipos de atendimento prestado (`BRAtendimentoPrestado`). 

 **References** 

* [Atendimento Mangará](StructureDefinition-encounter-mangara.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (Unsupported Code System Version)

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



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
  "date" : "2026-12-11T12:25:28+00:00",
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
