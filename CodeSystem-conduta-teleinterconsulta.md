# Conduta da Teleinterconsulta - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Conduta da Teleinterconsulta**

## CodeSystem: Conduta da Teleinterconsulta 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/CodeSystem/conduta-teleinterconsulta | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:CondutaTeleinterconsultaMangara |

 
Conduta definida pelo especialista ao final de uma teleinterconsulta. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [Conduta do Atendimento Mangará](ValueSet-conduta-atendimento-mangara.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "conduta-teleinterconsulta",
  "url" : "https://mangaradigital.org/fhir/mangara/CodeSystem/conduta-teleinterconsulta",
  "version" : "0.1.0",
  "name" : "CondutaTeleinterconsultaMangara",
  "title" : "Conduta da Teleinterconsulta",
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
  "description" : "Conduta definida pelo especialista ao final de uma teleinterconsulta.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "retorno-teleinterconsulta",
    "display" : "Retorno para teleinterconsulta com especialista",
    "definition" : "O paciente volta para nova teleinterconsulta com o especialista."
  },
  {
    "code" : "retorno-referencia",
    "display" : "Retorno para consulta presencial com profissional de referência",
    "definition" : "O paciente segue o cuidado com o profissional de referência que solicitou a teleinterconsulta."
  },
  {
    "code" : "encaminhamento-especialista",
    "display" : "Encaminhamento para consulta presencial com o especialista",
    "definition" : "O paciente é encaminhado para consulta presencial com o especialista."
  },
  {
    "code" : "transferencia",
    "display" : "Transferência",
    "definition" : "O paciente é transferido para outro serviço."
  },
  {
    "code" : "alta",
    "display" : "Alta clínica",
    "definition" : "Alta do acompanhamento pela teleinterconsulta."
  }]
}

```
