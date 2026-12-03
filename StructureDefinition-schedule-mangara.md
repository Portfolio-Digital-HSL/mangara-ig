# Agenda Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agenda Mangará**

## Resource Profile: Agenda Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:ScheduleMangara |

 
Agenda de um serviço de saúde, de um profissional ou de um local no Mangará Digital. Define quem a agenda atende (serviço, profissional e local), o período coberto e o serviço oferecido. Segue o BR Core Schedule, exceto por aceitar profissional e local em `actor`. 

### Escopo

Este perfil define a agenda do Mangará Digital: o período em que um serviço de saúde, um profissional ou um local oferece horários. Os horários da agenda são recursos `Slot` que apontam para ela em `Slot.schedule`.

O perfil deriva do recurso `Schedule` do FHIR R4 e segue o BR Core Schedule 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-schedule`), com a diferença descrita em [Conformidade com o BR Core](#conformidade-com-o-br-core).

Há quatro tipos de agenda, que se distinguem pelos participantes (`actor`):

| | | |
| :--- | :--- | :--- |
| Do profissional | HealthcareService + Practitioner + PractitionerRole | Horários de um profissional em um ou mais serviços. |
| De grupo | HealthcareService | Atividade coletiva, sem profissional fixo. O`comment`traz o nome do grupo. |
| Do local | HealthcareService + Location | Procedimento oferecido em um local, por exemplo colposcopia em uma unidade de saúde indígena. |
| Bloqueio de agenda | Practitioner + PractitionerRole | Período em que o profissional não atende.`comment = 'Bloqueio de Agenda'`, sem HealthcareService e sem`serviceType`. |

### Regras

| | |
| :--- | :--- |
| `active` | Obrigatório.`false`indica agenda cancelada ou desativada. O vencimento é dado por`planningHorizon.end`: uma agenda vencida pode continuar com`active = true`. |
| `actor` | Uma das combinações da tabela acima (invariantes`mangara-sch-servico`,`mangara-sch-profissional`,`mangara-sch-local`). Pode haver mais de um HealthcareService, mas no máximo um Practitioner, um PractitionerRole e um Location (`mangara-sch-unicos`). |
| `actor`(coerência) | O PractitionerRole é do Practitioner da agenda e lista os HealthcareService da agenda em`healthcareService`. A Location está em`HealthcareService.location`. Os serviços e o papel referenciados estão ativos enquanto a agenda estiver ativa. |
| `actor.display` | Opcional. Quando informado, é o nome atual do recurso referenciado. |
| `serviceType` | Opcional. Quando informado, repete o`type`de cada HealthcareService da agenda, com o código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) ou da Tabela SUS (`mangara-sch-servicetype-sistema`). |
| `serviceCategory` | Informado junto com`serviceType`(`mangara-sch-categoria`): a modalidade assistencial (`BRModalidadeAssistencial`), por exemplo`07`(Ambulatorial Especializada). |
| `specialty` | Não usado. |
| `planningHorizon` | Obrigatório, com`start`e`end`, data e hora com fuso horário. |
| `comment` | `Bloqueio de Agenda`no bloqueio do profissional; texto livre nas demais agendas. |

### Conformidade com o BR Core

O BR Core Schedule 1.7.1 restringe `actor` a referências ao BR Core HealthcareService. O Mangará Digital registra também o profissional (Practitioner e PractitionerRole) e o local (Location) na agenda, como prevê o recurso `Schedule` do FHIR. Como um perfil derivado não pode ampliar os tipos de referência do perfil pai, este perfil deriva do `Schedule` base.

Os demais elementos seguem o BR Core: `actor` é obrigatório e Must Support, `serviceCategory` usa o ValueSet `BRModalidadeAssistencial` e `specialty`, o `BROcupacao`. Em `serviceType`, o BR Core sugere (binding **preferred**) a Forma de Organização da Tabela SUS; o Mangará Digital usa o código do serviço (`HealthcareService.type`). Uma agenda só com HealthcareService, sem profissional nem local (a agenda de grupo), é conforme aos dois perfis.

**Usages:**

* Refer to this Profile: [Horário de Agenda Mangará](StructureDefinition-slot-mangara.md)
* Examples for this Profile: [Schedule/agenda-colposcopia](Schedule-agenda-colposcopia.md), [Schedule/agenda-grupo-terapeutico](Schedule-agenda-grupo-terapeutico.md), [Schedule/agenda-profissional](Schedule-agenda-profissional.md) and [Schedule/bloqueio-agenda](Schedule-bloqueio-agenda.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-schedule-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-schedule-mangara.csv), [Excel](StructureDefinition-schedule-mangara.xlsx), [Schematron](StructureDefinition-schedule-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "schedule-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara",
  "version" : "0.1.0",
  "name" : "ScheduleMangara",
  "title" : "Agenda Mangará",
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
  "description" : "Agenda de um serviço de saúde, de um profissional ou de um local no Mangará Digital. Define quem a agenda atende (serviço, profissional e local), o período coberto e o serviço oferecido. Segue o BR Core Schedule, exceto por aceitar profissional e local em `actor`.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "ical",
    "uri" : "http://ietf.org/rfc/2445",
    "name" : "iCalendar"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Schedule",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Schedule",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Schedule",
      "path" : "Schedule",
      "constraint" : [{
        "key" : "mangara-sch-servico",
        "severity" : "error",
        "human" : "A agenda tem HealthcareService, exceto o bloqueio de agenda do profissional (comment = 'Bloqueio de Agenda').",
        "expression" : "actor.where(reference.matches('(^|/)HealthcareService/')).exists() or comment = 'Bloqueio de Agenda'",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
      },
      {
        "key" : "mangara-sch-profissional",
        "severity" : "error",
        "human" : "Practitioner e PractitionerRole aparecem juntos no actor.",
        "expression" : "actor.where(reference.matches('(^|/)Practitioner/')).exists() = actor.where(reference.matches('(^|/)PractitionerRole/')).exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
      },
      {
        "key" : "mangara-sch-unicos",
        "severity" : "error",
        "human" : "No máximo um Practitioner, um PractitionerRole e um Location no actor.",
        "expression" : "actor.where(reference.matches('(^|/)Practitioner/')).count() <= 1 and actor.where(reference.matches('(^|/)PractitionerRole/')).count() <= 1 and actor.where(reference.matches('(^|/)Location/')).count() <= 1",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
      },
      {
        "key" : "mangara-sch-local",
        "severity" : "error",
        "human" : "A Location só aparece junto com o HealthcareService.",
        "expression" : "actor.where(reference.matches('(^|/)Location/')).exists() implies actor.where(reference.matches('(^|/)HealthcareService/')).exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
      },
      {
        "key" : "mangara-sch-categoria",
        "severity" : "error",
        "human" : "serviceCategory e serviceType são informados juntos.",
        "expression" : "serviceCategory.exists() = serviceType.exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
      }]
    },
    {
      "id" : "Schedule.active",
      "path" : "Schedule.active",
      "comment" : "Sempre informado. `false` indica agenda cancelada ou desativada. O fim da vigência é dado por `planningHorizon.end`: uma agenda vencida pode continuar com `active = true`.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Schedule.serviceCategory",
      "path" : "Schedule.serviceCategory",
      "short" : "Modalidade assistencial",
      "comment" : "Um código de `BRModalidadeAssistencial`, por exemplo `07` (Ambulatorial Especializada). Informado junto com `serviceType`.",
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRModalidadeAssistencial"
      }
    },
    {
      "id" : "Schedule.serviceType",
      "path" : "Schedule.serviceType",
      "short" : "Serviço oferecido pela agenda",
      "comment" : "Opcional. Quando informado, repete o `type` dos HealthcareService do `actor`: um `serviceType` por serviço, com o código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) ou da Tabela SUS (`BRTabelaSUS`) e o mesmo `display`.",
      "constraint" : [{
        "key" : "mangara-sch-servicetype-sistema",
        "severity" : "error",
        "human" : "O serviceType usa o CodeSystem Serviços Mangará ou a Tabela SUS.",
        "expression" : "coding.where(system = 'https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos' or system = 'https://terminologia.saude.gov.br/fhir/CodeSystem/BRTabelaSUS').exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Schedule.specialty",
      "path" : "Schedule.specialty",
      "comment" : "Não usado. A especialidade decorre do serviço e do papel do profissional.",
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BROcupacao"
      }
    },
    {
      "id" : "Schedule.actor",
      "path" : "Schedule.actor",
      "short" : "Serviço, profissional e local da agenda",
      "comment" : "Combinações aceitas: (1) agenda do profissional: HealthcareService + Practitioner + PractitionerRole; (2) agenda de grupo: só HealthcareService; (3) agenda do local: HealthcareService + Location; (4) bloqueio de agenda: Practitioner + PractitionerRole, sem HealthcareService, com `comment = 'Bloqueio de Agenda'`. Uma agenda pode ter mais de um HealthcareService (por exemplo, teleconsultoria e teleinterconsulta da mesma equipe), mas no máximo um Practitioner, um PractitionerRole e um Location. O PractitionerRole é do mesmo Practitioner e lista os HealthcareService da agenda; a Location é um local dos HealthcareService.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Schedule.actor.reference",
      "path" : "Schedule.actor.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Schedule.actor.display",
      "path" : "Schedule.actor.display",
      "comment" : "Opcional. Quando informado, é o nome do recurso referenciado.",
      "mustSupport" : true
    },
    {
      "id" : "Schedule.planningHorizon",
      "path" : "Schedule.planningHorizon",
      "short" : "Vigência da agenda",
      "comment" : "Início e fim da agenda, com hora e fuso horário (ex.: `2026-12-01T07:00:00-03:00`).",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Schedule.planningHorizon.start",
      "path" : "Schedule.planningHorizon.start",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Schedule.planningHorizon.end",
      "path" : "Schedule.planningHorizon.end",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Schedule.comment",
      "path" : "Schedule.comment",
      "short" : "Observação ou natureza da agenda",
      "comment" : "`Bloqueio de Agenda` identifica o bloqueio do profissional (sem HealthcareService). Nas demais agendas, texto livre, por exemplo o nome da agenda de grupo ou `Contingência`, `Reposição` e `Slot Extra`.",
      "mustSupport" : true
    }]
  }
}

```
