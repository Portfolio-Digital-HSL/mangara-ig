# Serviço de Saúde Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Serviço de Saúde Mangará**

## Resource Profile: Serviço de Saúde Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:HealthcareServiceMangara |

 
Serviço de saúde oferecido por uma organização do Mangará Digital, como uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Especializa o BR Core HealthcareService: exige a organização que presta o serviço, a situação, o nome, a modalidade assistencial e o tipo de serviço. 

### Escopo

Este perfil define um serviço de saúde oferecido no Mangará Digital: uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Ele especializa o BR Core HealthcareService 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-healthcareservice`).

O serviço é a base da agenda. O vínculo do profissional (`PractitionerRole.healthcareService`) diz quais serviços ele atende; a agenda (`Schedule.actor`) e o agendamento (`Appointment.participant.actor`) apontam para o serviço; e o tipo e a modalidade do serviço são copiados para o `serviceType` e o `serviceCategory` de Schedule, Slot e Appointment.

### Regras

| | |
| :--- | :--- |
| `providedBy` | Obrigatório: a[Organização Mangará](StructureDefinition-organization-mangara.md)que presta o serviço. O nome do serviço é único dentro da organização. |
| `identifier` | Opcional. Quando informado, é o CNES da organização em`providedBy`:`system = https://saude.gov.br/fhir/sid/cnes`, 7 dígitos,`use = official`e`type = v2-0203#PRN`. |
| `active` | Obrigatório. Desativar o serviço não cancela os agendamentos já feitos. |
| `name` | Obrigatório: o nome exibido no portal e na agenda. |
| `category` | Obrigatório: a modalidade assistencial, do ValueSet`BRModalidadeAssistencial`(por exemplo`07`, Ambulatorial Especializada, ou`05`, Atenção Psicossocial). |
| `type` | Obrigatório, com um único`coding`: um código do CodeSystem[Serviços Mangará](CodeSystem-HSL-Servicos.md). Procedimentos sem código no catálogo usam a Tabela SUS (`BRTabelaSUS`), por exemplo`0211040029`(Colposcopia). O serviço que reúne os procedimentos de uma forma de organização da Tabela SUS usa a forma (`BRFormaOrganizacaoTabelaSUS`), por exemplo`021104`(Diagnóstico em ginecologia-obstetrícia). O código não muda depois de criado: outro tipo é outro serviço. |
| `specialty` | Opcional: a ocupação (CBO) que atende no serviço, sempre com`code`. |
| `location` | Opcional. Os serviços de telessaúde não têm local; um serviço presencial pode ser oferecido em várias[Locations](StructureDefinition-location-mangara.md). |
| `telecom` | Opcional: e-mail, telefone ou página, com`use = work`. Telefone só com dígitos, com DDD. |
| `appointmentRequired`,`availableTime`,`notAvailable`,`availabilityExceptions` | Opcionais. |

### Serviços Mangará

O CodeSystem [Serviços Mangará](CodeSystem-HSL-Servicos.md) (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) reúne os atendimentos e grupos do APOST RAPS e do Acolhe Mais, os pares de teleconsultoria e teleinterconsulta (APOST RAPS, Acolhe Mais, Telenordeste e CED) e a navegação do cuidado. A teleconsultoria acontece sem o paciente na chamada; a teleinterconsulta, com o paciente. O ValueSet [Serviços Mangará](ValueSet-servicos-mangara.md) inclui todos esses códigos e é vinculado a `type` com força **extensible**.

### Conformidade com o BR Core

* O BR Core sugere (binding **preferred**) o ValueSet `BRTipoEstabelecimentoSaude` para `category`. Este perfil usa a modalidade assistencial (`BRModalidadeAssistencial`), que descreve o serviço e não o estabelecimento.
* O BR Core dá como exemplo (binding **example**) o ValueSet `BRServicoEspecializado` para `type`. Este perfil vincula `type` ao catálogo de Serviços Mangará.
* A URL do CodeSystem Serviços Mangará não segue o canonical do guia, porque é a URL gravada nos serviços e copiada para agendas, horários e agendamentos.

**Usages:**

* Refer to this Profile: [Agendamento Mangará](StructureDefinition-appointment-mangara.md) and [Agenda Mangará](StructureDefinition-schedule-mangara.md)
* Examples for this Profile: [Colposcopia](HealthcareService-servico-colposcopia.md), [Grupo Terapêutico - Terça](HealthcareService-servico-grupo-terapeutico.md) and [Teleinterconsulta APOST RAPS](HealthcareService-servico-teleinterconsulta.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-healthcareservice-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-healthcareservice-mangara.csv), [Excel](StructureDefinition-healthcareservice-mangara.xlsx), [Schematron](StructureDefinition-healthcareservice-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "healthcareservice-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara",
  "version" : "0.1.0",
  "name" : "HealthcareServiceMangara",
  "title" : "Serviço de Saúde Mangará",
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
  "description" : "Serviço de saúde oferecido por uma organização do Mangará Digital, como uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Especializa o BR Core HealthcareService: exige a organização que presta o serviço, a situação, o nome, a modalidade assistencial e o tipo de serviço.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "HealthcareService",
  "baseDefinition" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-healthcareservice",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "HealthcareService",
      "path" : "HealthcareService"
    },
    {
      "id" : "HealthcareService.identifier",
      "path" : "HealthcareService.identifier",
      "short" : "CNES da organização que presta o serviço",
      "comment" : "Opcional. Quando informado, é o mesmo CNES da organização em `providedBy`, com `use = official` e `type = v2-0203#PRN`. O NamingSystem da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/cnes`) não deve ser usado.",
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.identifier.use",
      "path" : "HealthcareService.identifier.use",
      "min" : 1,
      "patternCode" : "official",
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.identifier.type",
      "path" : "HealthcareService.identifier.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "PRN"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.identifier.system",
      "path" : "HealthcareService.identifier.system",
      "min" : 1,
      "patternUri" : "https://saude.gov.br/fhir/sid/cnes",
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.identifier.value",
      "path" : "HealthcareService.identifier.value",
      "min" : 1,
      "constraint" : [{
        "key" : "mangara-cnes-formato",
        "severity" : "error",
        "human" : "O CNES tem exatamente 7 dígitos.",
        "expression" : "matches('^[0-9]{7}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.active",
      "path" : "HealthcareService.active",
      "comment" : "Sempre informado. O serviço desativado continua no cadastro com `active = false`; os agendamentos já feitos não são cancelados.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.providedBy",
      "path" : "HealthcareService.providedBy",
      "short" : "Organização que presta o serviço",
      "comment" : "Obrigatório. O nome do serviço é único dentro da mesma organização.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.category",
      "path" : "HealthcareService.category",
      "short" : "Modalidade assistencial",
      "comment" : "Um código do ValueSet `BRModalidadeAssistencial`, por exemplo `07` (Ambulatorial Especializada) ou `05` (Atenção Psicossocial). É copiado para `serviceCategory` de Schedule e Slot.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRModalidadeAssistencial"
      }
    },
    {
      "id" : "HealthcareService.type",
      "path" : "HealthcareService.type",
      "comment" : "Um código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`). Procedimentos sem código no catálogo usam a Tabela SUS (`BRTabelaSUS`), por exemplo `0211040029` (Colposcopia). O serviço que reúne os procedimentos de uma forma de organização da Tabela SUS usa a forma (`BRFormaOrganizacaoTabelaSUS`), por exemplo `021104` (Diagnóstico em ginecologia-obstetrícia). O código não muda depois de criado: outro tipo é outro serviço. É copiado para o `serviceType` de Schedule, Slot e Appointment.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara"
      }
    },
    {
      "id" : "HealthcareService.type.coding",
      "path" : "HealthcareService.type.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.type.coding.system",
      "path" : "HealthcareService.type.coding.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.type.coding.code",
      "path" : "HealthcareService.type.coding.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.specialty",
      "path" : "HealthcareService.specialty",
      "short" : "Ocupação (CBO) que atende no serviço",
      "comment" : "Opcional. Código CBO do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`, sempre com `code`.",
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.specialty.coding.code",
      "path" : "HealthcareService.specialty.coding.code",
      "min" : 1
    },
    {
      "id" : "HealthcareService.location",
      "path" : "HealthcareService.location",
      "short" : "Locais onde o serviço é prestado",
      "comment" : "Opcional. Serviços de telessaúde não têm local. Um serviço presencial pode ser oferecido em vários locais.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.name",
      "path" : "HealthcareService.name",
      "comment" : "Nome exibido no portal e na agenda.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.telecom",
      "path" : "HealthcareService.telecom",
      "comment" : "E-mail, telefone ou página do serviço, com `use = work`. Telefone só com dígitos, com DDD (10 ou 11 dígitos).",
      "constraint" : [{
        "key" : "mangara-telefone",
        "severity" : "warning",
        "human" : "O telefone tem só dígitos, com DDD (10 ou 11 dígitos).",
        "expression" : "system = 'phone' implies value.matches('^[0-9]{10,11}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.telecom.use",
      "path" : "HealthcareService.telecom.use",
      "min" : 1,
      "patternCode" : "work",
      "mustSupport" : true
    },
    {
      "id" : "HealthcareService.appointmentRequired",
      "path" : "HealthcareService.appointmentRequired",
      "comment" : "Opcional. Indica se o atendimento exige agendamento.",
      "mustSupport" : true
    }]
  }
}

```
