# Horário de Agenda Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Horário de Agenda Mangará**

## Resource Profile: Horário de Agenda Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:SlotMangara |

 
Horário de uma agenda do Mangará Digital: vaga de atendimento (livre ou ocupada) ou bloqueio (feriado, ausência, outra demanda). Exige, fora dos bloqueios, o serviço do catálogo Mangará, a modalidade assistencial e o tipo de agendamento. 

### Escopo

Este perfil define como um horário de agenda do Mangará Digital é representado em FHIR. Cada horário pertence a uma agenda (`Schedule`) e é uma de duas coisas:

* **vaga de atendimento**: um intervalo em que o profissional ou o serviço atende, livre (`free`) ou ocupado por um agendamento (`busy`);
* **bloqueio**: um intervalo em que a agenda não atende, como feriado, ausência ou outra demanda (`busy-unavailable`).

O perfil deriva do recurso `Slot` do FHIR R4. Os vínculos de terminologia seguem o BR Core Slot 1.7.1, com a diferença descrita em [Conformidade com o BR Core](#conformidade-com-o-br-core).

### Regras

| | |
| :--- | :--- |
| `schedule` | Obrigatório: a agenda do horário, como`Schedule/{id}`. |
| `status` | `free`(vaga livre),`busy`(vaga ocupada),`busy-unavailable`(bloqueio) ou`entered-in-error`(horário excluído da agenda).`busy-tentative`não é usado. |
| `start`,`end` | Obrigatórios, com segundos e fuso horário.`end`é posterior a`start`(invariante`mangara-slot-periodo`). A vaga dura o tempo da consulta; o bloqueio pode cobrir um ou mais dias. |
| `serviceType` | Um código do CodeSystem[Serviços Mangará](CodeSystem-HSL-Servicos.md), entre os serviços do HealthcareService da agenda (binding**extensible**ao ValueSet`servicos-mangara`). Cada`serviceType`tem um único`coding`. Uma vaga pode atender mais de um serviço, como a teleconsultoria e a teleinterconsulta do mesmo programa: nesse caso, há um`serviceType`para cada serviço. |
| `serviceCategory` | A modalidade assistencial do serviço, do ValueSet`BRModalidadeAssistencial`(binding**required**). Por exemplo,`07`(Ambulatorial Especializada) ou`05`(Atenção Psicossocial). |
| `appointmentType` | Do ValueSet`v2-0276`(binding**required**). A consulta agendada usa`ROUTINE`. |
| `comment` | O motivo do bloqueio ou uma observação sobre a vaga. Não deve conter dados do paciente. |
| `specialty`,`overbooked` | Não são usados. A especialidade é a do vínculo do profissional na agenda, e cada vaga recebe um único agendamento ativo. |

Fora dos bloqueios, `serviceType`, `serviceCategory` e `appointmentType` são obrigatórios (invariante `mangara-slot-servico`). O bloqueio não tem serviço: leva só a agenda, o intervalo, o status `busy-unavailable` e, de preferência, o motivo em `comment`.

### Horário e agendamento

O agendamento (`Appointment`) aponta para o horário em `Appointment.slot`. O status do horário acompanha o do agendamento:

| | |
| :--- | :--- |
| Marcado (`booked`), realizado (`arrived`,`fulfilled`) ou com falta do paciente (`noshow`) | `busy` |
| Cancelado (`cancelled`) | volta a`free` |
| Nenhum agendamento ativo | `free`(ou`busy-unavailable`, no bloqueio) |

Cada horário tem no máximo um agendamento ativo. Um horário `busy` sempre tem um agendamento ativo.

### Conformidade com o BR Core

O BR Core Slot 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-slot`) restringe `schedule` a referências ao BR Core Schedule. As agendas do Mangará Digital registram também o profissional e o local, o que o BR Core Schedule não aceita (ver o perfil de agenda). Um perfil derivado não pode ampliar os tipos de referência do perfil pai, por isso este perfil deriva do `Slot` base.

Os demais elementos seguem o BR Core. `serviceCategory` usa o ValueSet `BRModalidadeAssistencial`, e `appointmentType`, o `v2-0276`; aqui os dois vínculos passam de **preferred** a **required**. Em `serviceType`, o BR Core sugere (binding **preferred**) a Forma de Organização da Tabela SUS; o Mangará Digital usa o código do serviço (`HealthcareService.type`).

**Usages:**

* Refer to this Profile: [Agendamento Mangará](StructureDefinition-appointment-mangara.md)
* Examples for this Profile: [Slot/horario-bloqueio-feriado](Slot-horario-bloqueio-feriado.md), [Slot/horario-grupo-terapeutico](Slot-horario-grupo-terapeutico.md), [Slot/horario-livre](Slot-horario-livre.md) and [Slot/horario-ocupado](Slot-horario-ocupado.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-slot-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-slot-mangara.csv), [Excel](StructureDefinition-slot-mangara.xlsx), [Schematron](StructureDefinition-slot-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "slot-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara",
  "version" : "0.1.0",
  "name" : "SlotMangara",
  "title" : "Horário de Agenda Mangará",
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
  "description" : "Horário de uma agenda do Mangará Digital: vaga de atendimento (livre ou ocupada) ou bloqueio (feriado, ausência, outra demanda). Exige, fora dos bloqueios, o serviço do catálogo Mangará, a modalidade assistencial e o tipo de agendamento.",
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
  "type" : "Slot",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Slot",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Slot",
      "path" : "Slot",
      "constraint" : [{
        "key" : "mangara-slot-servico",
        "severity" : "error",
        "human" : "Fora dos bloqueios (status busy-unavailable), o horário tem serviço, modalidade assistencial e tipo de agendamento.",
        "expression" : "status != 'busy-unavailable' implies (serviceType.exists() and serviceCategory.exists() and appointmentType.exists())",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"
      },
      {
        "key" : "mangara-slot-periodo",
        "severity" : "error",
        "human" : "O fim do horário é posterior ao início.",
        "expression" : "end > start",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"
      }]
    },
    {
      "id" : "Slot.serviceCategory",
      "path" : "Slot.serviceCategory",
      "short" : "Modalidade assistencial",
      "comment" : "A modalidade do HealthcareService da agenda (ex.: `07` Ambulatorial Especializada, `05` Atenção Psicossocial). Obrigatório fora dos bloqueios.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRModalidadeAssistencial"
      }
    },
    {
      "id" : "Slot.serviceType",
      "path" : "Slot.serviceType",
      "short" : "Serviço",
      "comment" : "Um código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`), entre os serviços (`type`) do HealthcareService da agenda. Uma vaga pode atender mais de um serviço: cada um é um `serviceType` com um único `coding`. Obrigatório fora dos bloqueios (invariante `mangara-slot-servico`).",
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara"
      }
    },
    {
      "id" : "Slot.serviceType.coding",
      "path" : "Slot.serviceType.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Slot.serviceType.coding.system",
      "path" : "Slot.serviceType.coding.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Slot.serviceType.coding.code",
      "path" : "Slot.serviceType.coding.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Slot.specialty",
      "path" : "Slot.specialty",
      "comment" : "Não usado: a especialidade (CBO) é a do vínculo do profissional (`PractitionerRole.code`) na agenda."
    },
    {
      "id" : "Slot.appointmentType",
      "path" : "Slot.appointmentType",
      "comment" : "Do CodeSystem `http://terminology.hl7.org/CodeSystem/v2-0276`; a consulta agendada usa `ROUTINE`. Obrigatório fora dos bloqueios.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://terminology.hl7.org/ValueSet/v2-0276|3.0.0"
      }
    },
    {
      "id" : "Slot.schedule",
      "path" : "Slot.schedule",
      "short" : "Agenda",
      "comment" : "A agenda (`Schedule`) a que o horário pertence, como `Schedule/{id}`.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Slot.status",
      "path" : "Slot.status",
      "comment" : "`free`: vaga livre. `busy`: vaga ocupada por um agendamento. `busy-unavailable`: bloqueio da agenda (feriado, ausência, outra demanda), sem serviço. `entered-in-error`: horário excluído da agenda. `busy-tentative` não é usado. Quando o agendamento é cancelado, a vaga volta a `free`; a falta do paciente (`noshow`) mantém `busy`.",
      "mustSupport" : true
    },
    {
      "id" : "Slot.start",
      "path" : "Slot.start",
      "comment" : "Com segundos e fuso horário (ex.: `2026-12-10T08:00:00-03:00`).",
      "mustSupport" : true
    },
    {
      "id" : "Slot.end",
      "path" : "Slot.end",
      "comment" : "Posterior a `start` (invariante `mangara-slot-periodo`). A vaga de atendimento dura o tempo da consulta (em geral de 30 a 120 minutos); o bloqueio pode cobrir um ou mais dias.",
      "mustSupport" : true
    },
    {
      "id" : "Slot.overbooked",
      "path" : "Slot.overbooked",
      "comment" : "Não usado: cada vaga recebe um único agendamento ativo."
    },
    {
      "id" : "Slot.comment",
      "path" : "Slot.comment",
      "comment" : "Motivo do bloqueio (`busy-unavailable`) ou observação sobre a vaga. Não deve conter dados do paciente.",
      "mustSupport" : true
    }]
  }
}

```
