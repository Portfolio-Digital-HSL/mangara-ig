# Marcadores Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Marcadores Mangará**

## CodeSystem: Marcadores Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:Mangara_Marcadores |

 
Marcadores de questionários respondidos e de elegibilidade do paciente nos projetos do Mangará Digital. Usado em `Flag.code`. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [Marcadores Mangará](ValueSet-marcadores-mangara.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "Mangara-Marcadores",
  "url" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores",
  "version" : "0.1.0",
  "name" : "Mangara_Marcadores",
  "title" : "Marcadores Mangará",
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
  "description" : "Marcadores de questionários respondidos e de elegibilidade do paciente nos projetos do Mangará Digital. Usado em `Flag.code`.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "APOST-TRIAGEM",
    "display" : "Triagem APOST respondida",
    "definition" : "O paciente respondeu à triagem do APOST RAPS."
  },
  {
    "code" : "ESJ-INICIAL",
    "display" : "ESJ inicial respondida",
    "definition" : "O paciente respondeu ao questionário ESJ inicial."
  },
  {
    "code" : "ESJ-ACOLHIMENTO",
    "display" : "ESJ de acolhimento respondida",
    "definition" : "O paciente respondeu ao questionário ESJ de acolhimento."
  },
  {
    "code" : "ESJ-ACOMPANHAMENTO",
    "display" : "ESJ de acompanhamento respondida",
    "definition" : "O paciente respondeu a um questionário ESJ de acompanhamento."
  },
  {
    "code" : "ESJ-ALTA",
    "display" : "ESJ de alta respondida",
    "definition" : "O paciente respondeu ao questionário ESJ de alta."
  },
  {
    "code" : "CICLOS-TRIAGEM",
    "display" : "Triagem CICLOS respondida",
    "definition" : "O paciente respondeu à triagem do Acolhe Mais."
  },
  {
    "code" : "AGSUS-MIGRAR",
    "display" : "Elegível para migração ao atendimento AgSUS",
    "definition" : "O paciente é elegível para migrar ao atendimento da AgSUS."
  }]
}

```
