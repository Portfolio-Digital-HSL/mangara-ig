# Tipos de Marcador Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Tipos de Marcador Mangará**

## CodeSystem: Tipos de Marcador Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:Mangara_TipoMarcador |

 
Marcadores de pesquisa de satisfação e de registro administrativo do Mangará Digital. Usado em `Flag.code`. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [Marcadores Mangará](ValueSet-marcadores-mangara.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "Mangara-TipoMarcador",
  "url" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador",
  "version" : "0.1.0",
  "name" : "Mangara_TipoMarcador",
  "title" : "Tipos de Marcador Mangará",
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
  "description" : "Marcadores de pesquisa de satisfação e de registro administrativo do Mangará Digital. Usado em `Flag.code`.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "NPS",
    "display" : "Pesquisa NPS",
    "definition" : "Pesquisa de satisfação (NPS) enviada após o atendimento. Fica ativa enquanto está pendente."
  },
  {
    "code" : "MAU-USO-PROJETO",
    "display" : "Mau uso do projeto",
    "definition" : "Registro administrativo de uso do projeto fora das suas diretrizes, feito pelo profissional no atendimento."
  }]
}

```
