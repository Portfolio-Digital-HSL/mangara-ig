# Conduta da Teleinterconsulta - v0.1.0

## CodeSystem: Conduta da Teleinterconsulta 

This Code system is referenced in the definition of the following value sets:

* [Conduta do Atendimento Mangará](ValueSet-conduta-atendimento-mangara.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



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
  "date" : "2026-12-14T10:18:28+00:00",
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
