# Vínculo do Profissional Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Vínculo do Profissional Mangará**

## Resource Profile: Vínculo do Profissional Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:PractitionerRoleMangara |

 
Vínculo de um profissional com um estabelecimento no Mangará Digital: a ocupação (CBO) exercida, os serviços que presta (obrigatórios) e, quando houver, a agenda de atendimento. Especializa o BR Core PractitionerRole. 

### Escopo

Este perfil define como o vínculo de um [profissional](StructureDefinition-practitioner-mangara.md) com um [estabelecimento](StructureDefinition-organization-mangara.md) é representado em FHIR no Mangará Digital. Ele especializa o BR Core PractitionerRole 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-practitionerrole`).

Cada vínculo registra a ocupação (CBO) do profissional naquele estabelecimento e os serviços que ele presta ali. Quando o profissional atende com agenda, o vínculo também traz os horários, os bloqueios, o local e a duração da consulta. Um profissional pode ter mais de um vínculo com o mesmo estabelecimento, por exemplo um para os serviços de telessaúde e outro para uma agenda.

### Regras

| | |
| :--- | :--- |
| `active` | Obrigatório (BR Core). O vínculo encerrado fica com`active = false`. |
| `period` | Obrigatório (BR Core), com`start`(início do vínculo). O vínculo inativo tem também`end`(invariante`mangara-prr-inativo-com-fim`). |
| `practitioner` | Obrigatório (BR Core): referência a um[Profissional Mangará](StructureDefinition-practitioner-mangara.md). |
| `organization` | Obrigatório (BR Core): referência a uma[Organização Mangará](StructureDefinition-organization-mangara.md), com o nome em`display`. |
| `code` | Obrigatório (BR Core): exatamente um código CBO de 6 dígitos no CodeSystem`https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`, com o`display`oficial. Vale também para os vínculos com agenda. |
| `healthcareService` | Obrigatório: ao menos uma referência aos serviços (HealthcareService) que o profissional presta no vínculo, como Teleconsultoria e Teleinterconsulta. Vale também para os vínculos com agenda. Nos exemplos, a referência traz só o`display`, porque o guia ainda não define o HealthcareService. |
| `location` | Local de atendimento da agenda, quando houver: referência a um[Local Mangará](StructureDefinition-location-mangara.md). |

### Agenda

Os elementos da agenda são opcionais e aparecem só nos vínculos em que o profissional atende com agenda.

| | |
| :--- | :--- |
| Extensão[`duracao-consulta-mangara`](StructureDefinition-duracao-consulta-mangara.md) | Duração padrão de cada consulta:`valueQuantity`com um número inteiro de minutos,`system = http://unitsofmeasure.org`e`code = min`. |
| `availableTime` | Horários por dia da semana:`daysOfWeek`,`availableStartTime`e`availableEndTime`. |
| `notAvailable` | Bloqueios (feriados, pausas, ausências), com`description`e`during`. As datas e horas de`during`têm o fuso horário (ex.:`2026-12-25T08:00:00-03:00`), como exige o tipo`dateTime`do FHIR. |

### Conformidade com o BR Core

O CodeSystem `BRCBO` está no pacote de terminologia 1.1.0 sem os conceitos (`content = not-present`). Por isso, o código e o `display` da ocupação não são verificados na validação.

**Usages:**

* Refer to this Profile: [Agendamento Mangará](StructureDefinition-appointment-mangara.md), [Atendimento Mangará](StructureDefinition-encounter-mangara.md) and [Agenda Mangará](StructureDefinition-schedule-mangara.md)
* Examples for this Profile: [PractitionerRole/vinculo-enfermeira-agenda-dsei](PractitionerRole-vinculo-enfermeira-agenda-dsei.md), [PractitionerRole/vinculo-gestor-encerrado](PractitionerRole-vinculo-gestor-encerrado.md) and [PractitionerRole/vinculo-medico-ubs](PractitionerRole-vinculo-medico-ubs.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-practitioner-role-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-practitioner-role-mangara.csv), [Excel](StructureDefinition-practitioner-role-mangara.xlsx), [Schematron](StructureDefinition-practitioner-role-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "practitioner-role-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara",
  "version" : "0.1.0",
  "name" : "PractitionerRoleMangara",
  "title" : "Vínculo do Profissional Mangará",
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
  "description" : "Vínculo de um profissional com um estabelecimento no Mangará Digital: a ocupação (CBO) exercida, os serviços que presta (obrigatórios) e, quando houver, a agenda de atendimento. Especializa o BR Core PractitionerRole.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "servd",
    "uri" : "http://www.omg.org/spec/ServD/1.0/",
    "name" : "ServD"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "PractitionerRole",
  "baseDefinition" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-practitionerrole",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "PractitionerRole",
      "path" : "PractitionerRole",
      "constraint" : [{
        "key" : "mangara-prr-inativo-com-fim",
        "severity" : "error",
        "human" : "O vínculo inativo tem a data de encerramento (period.end).",
        "expression" : "active = false implies period.end.exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"
      }]
    },
    {
      "id" : "PractitionerRole.extension",
      "path" : "PractitionerRole.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "PractitionerRole.extension:duracaoConsulta",
      "path" : "PractitionerRole.extension",
      "sliceName" : "duracaoConsulta",
      "short" : "Duração padrão da consulta, em minutos",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/duracao-consulta-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.active",
      "path" : "PractitionerRole.active",
      "comment" : "Sempre informado (BR Core). O vínculo encerrado fica com `active = false` e `period.end`.",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.period",
      "path" : "PractitionerRole.period",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.period.start",
      "path" : "PractitionerRole.period.start",
      "comment" : "Data de início do vínculo.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.period.end",
      "path" : "PractitionerRole.period.end",
      "comment" : "Data de encerramento. Obrigatória quando `active = false`.",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.practitioner",
      "path" : "PractitionerRole.practitioner",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.practitioner.reference",
      "path" : "PractitionerRole.practitioner.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.organization",
      "path" : "PractitionerRole.organization",
      "comment" : "Estabelecimento do vínculo. O `display` traz o nome da organização.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.organization.reference",
      "path" : "PractitionerRole.organization.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.code",
      "path" : "PractitionerRole.code",
      "short" : "Ocupação (CBO) no vínculo",
      "comment" : "Exatamente um código CBO com 6 dígitos e o `display` oficial, no CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`. Vale também para os vínculos com agenda.",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.code.coding",
      "path" : "PractitionerRole.code.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.code.coding.system",
      "path" : "PractitionerRole.code.coding.system",
      "min" : 1,
      "fixedUri" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.code.coding.code",
      "path" : "PractitionerRole.code.coding.code",
      "min" : 1,
      "constraint" : [{
        "key" : "mangara-cbo-formato",
        "severity" : "error",
        "human" : "O código CBO tem exatamente 6 dígitos.",
        "expression" : "matches('^[0-9]{6}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.code.coding.display",
      "path" : "PractitionerRole.code.coding.display",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.location",
      "path" : "PractitionerRole.location",
      "comment" : "Local de atendimento da agenda, quando houver (por exemplo, o local do DSEI).",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.healthcareService",
      "path" : "PractitionerRole.healthcareService",
      "short" : "Serviços que o profissional presta no vínculo (obrigatório)",
      "comment" : "Ao menos uma referência a um HealthcareService do estabelecimento que o profissional presta, como Teleconsultoria e Teleinterconsulta. Vale também para os vínculos com agenda.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.availableTime",
      "path" : "PractitionerRole.availableTime",
      "comment" : "Horários da agenda por dia da semana: `daysOfWeek`, `availableStartTime` e `availableEndTime`.",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.availableTime.daysOfWeek",
      "path" : "PractitionerRole.availableTime.daysOfWeek",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.availableTime.availableStartTime",
      "path" : "PractitionerRole.availableTime.availableStartTime",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.availableTime.availableEndTime",
      "path" : "PractitionerRole.availableTime.availableEndTime",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.notAvailable",
      "path" : "PractitionerRole.notAvailable",
      "comment" : "Bloqueios da agenda (feriados, pausas, ausências), com `description` e `during`.",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.notAvailable.during",
      "path" : "PractitionerRole.notAvailable.during",
      "comment" : "Datas e horas com o fuso horário (ex.: `2026-12-25T08:00:00-03:00`), como exige o tipo `dateTime` do FHIR.",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.notAvailable.during.start",
      "path" : "PractitionerRole.notAvailable.during.start",
      "mustSupport" : true
    },
    {
      "id" : "PractitionerRole.notAvailable.during.end",
      "path" : "PractitionerRole.notAvailable.during.end",
      "mustSupport" : true
    }]
  }
}

```
