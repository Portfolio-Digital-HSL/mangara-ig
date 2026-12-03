# Agendamento Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Agendamento Mangará**

## Resource Profile: Agendamento Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:AppointmentMangara |

 
Agendamento de um atendimento no Mangará Digital: consulta individual, sessão de grupo, teleinterconsulta, teleconsultoria ou procedimento. Exige o serviço, a modalidade assistencial, o tipo de agendamento, o horário, o serviço de saúde e o paciente (exceto na teleconsultoria), o horário de agenda reservado e o motivo do cancelamento. 

### Escopo

Este perfil define como um agendamento do Mangará Digital é representado em FHIR. Ele deriva do recurso `Appointment` do FHIR R4 e vale para todos os agendamentos: consultas individuais e sessões de grupo, teleinterconsultas (com o paciente), teleconsultorias (entre profissionais) e procedimentos.

Cada agendamento reserva um horário (`Slot`) de uma agenda (`Schedule`) e reúne o serviço de saúde agendado (`HealthcareService`), os profissionais e os pacientes. O atendimento realizado é um `Encounter` que aponta para o agendamento em `Encounter.appointment`.

### Regras

| | |
| :--- | :--- |
| `status` | Ciclo de vida:`booked`→`fulfilled`,`noshow`ou`cancelled`. O agendamento com data passada não permanece`booked`.`entered-in-error`marca o registro feito por engano. |
| `cancelationReason` | Obrigatório no agendamento cancelado e proibido nos demais (invariantes`mangara-apt-cancelamento`e`mangara-apt-motivo-so-cancelado`). Código do CodeSystem[Motivo do Cancelamento do Agendamento](CodeSystem-motivo-cancelamento-agendamento.md), texto livre ou os dois. |
| `serviceCategory` | Obrigatório: a modalidade assistencial (`BRModalidadeAssistencial`) do serviço de saúde. |
| `serviceType` | Obrigatório, com um único`coding`: o serviço do catálogo[Serviços Mangará](CodeSystem-HSL-Servicos.md)ou, para procedimentos fora do catálogo, da Tabela SUS. Igual ao`type`do`HealthcareService`participante. |
| `appointmentType` | Obrigatório:`ROUTINE`ou`FOLLOWUP`(retorno), do CodeSystem`v2-0276`. |
| `reasonCode` | Opcional: código CIAP-2 com o texto, ou só o texto. |
| `start`,`end` | Obrigatórios, com segundos e fuso horário;`end`posterior a`start`(invariante`mangara-apt-periodo`). Iguais ao início e ao fim do horário reservado. |
| `minutesDuration` | Opcional. Quando informado, é igual à diferença entre`end`e`start`, em minutos. |
| `slot` | No máximo um. Obrigatório nos status`booked`,`arrived`,`checked-in`,`fulfilled`e`noshow`(invariante`mangara-apt-slot`). O horário fica`busy`enquanto o agendamento está ativo e volta a`free`no cancelamento. Um horário tem no máximo um agendamento não cancelado. |
| `created` | Obrigatório: quando o agendamento foi feito, antes de`start`. |
| `patientInstruction` | Na teleconsulta, o link da sala virtual; nos procedimentos, as orientações de preparo. |
| `basedOn` | A solicitação (`ServiceRequest`) que originou o agendamento, na telessaúde e nos procedimentos. |
| `supportingInformation` | Documentos de apoio e, na troca do profissional principal, o agendamento anterior. Sempre com`reference`(invariante`mangara-apt-informacao-referencia`). |
| `identifier` | Opcional: id da reunião Zoom (`https://mangara.hsl.org.br/fhir/sid/zoom-meeting-id`) ou número de acesso da lista de trabalho de exames (`https://mangara.hsl.org.br/fhir/NamingSystem/worklist-accession`). |
| `specialty`,`priority`,`reasonReference`,`requestedPeriod` | Não usados. |

### Participantes

| | |
| :--- | :--- |
| `HealthcareService` | Exatamente um (invariante`mangara-apt-servico`): o serviço agendado.`status = accepted`. |
| `Patient`([Paciente Mangará](StructureDefinition-patient-mangara.md)) | Ao menos um; vários na sessão de grupo (invariante`mangara-apt-paciente`). A teleconsultoria (`TELCONSRAPS`,`TELECONSACOLHE`,`TELECONSTELENORDESTE`,`TELECONSCED`) é entre profissionais e pode não ter paciente. O paciente fica`needs-action`até confirmar presença e`accepted`depois. |
| `Practitioner` | O profissional que atende e, na telessaúde, o que solicitou.`status = accepted`. |
| `PractitionerRole` | O vínculo do profissional que participa, ao lado do`Practitioner`. |

`participant.type` é opcional. Quando informado, o paciente usa `PCT` do `BRTipoParticipante`; os profissionais usam `atendimento` ou `solicitante` do `BRResponsabilidadeParticipante`, ou `TECSEC` (teleconsultor secundário) do CodeSystem [Tipo de Participante Mangará](CodeSystem-tipo-participante.md).

### Conformidade com o BR Core

O perfil não deriva do BR Core Appointment 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-appointment`), porque ele só aceita `Patient`, `Practitioner` e `HealthcareService` em `participant.actor`, e os agendamentos do Mangará Digital trazem o vínculo do profissional (`PractitionerRole`). Nos demais elementos o perfil segue o BR Core: `serviceCategory` usa o `BRModalidadeAssistencial` e `participant.type` usa os códigos nacionais.

A invariante `app-4` do FHIR R4 compara o status com `no-show`, código que não existe no ValueSet `appointmentstatus` (o código é `noshow`). Por isso o motivo de cancelamento só é aceito no status `cancelled`.

**Usages:**

* Refer to this Profile: [Atendimento Mangará](StructureDefinition-encounter-mangara.md)
* Examples for this Profile: [Appointment/agendamento-cancelado](Appointment-agendamento-cancelado.md), [Appointment/agendamento-grupo-terapeutico](Appointment-agendamento-grupo-terapeutico.md) and [Appointment/agendamento-teleinterconsulta](Appointment-agendamento-teleinterconsulta.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-appointment-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-appointment-mangara.csv), [Excel](StructureDefinition-appointment-mangara.xlsx), [Schematron](StructureDefinition-appointment-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "appointment-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara",
  "version" : "0.1.0",
  "name" : "AppointmentMangara",
  "title" : "Agendamento Mangará",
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
  "description" : "Agendamento de um atendimento no Mangará Digital: consulta individual, sessão de grupo, teleinterconsulta, teleconsultoria ou procedimento. Exige o serviço, a modalidade assistencial, o tipo de agendamento, o horário, o serviço de saúde e o paciente (exceto na teleconsultoria), o horário de agenda reservado e o motivo do cancelamento.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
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
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Appointment",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Appointment",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Appointment",
      "path" : "Appointment",
      "constraint" : [{
        "key" : "mangara-apt-periodo",
        "severity" : "error",
        "human" : "O fim do agendamento é posterior ao início.",
        "expression" : "end > start",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      },
      {
        "key" : "mangara-apt-slot",
        "severity" : "error",
        "human" : "O agendamento ativo, atendido ou com falta reserva um horário de agenda.",
        "expression" : "(status = 'booked' or status = 'arrived' or status = 'checked-in' or status = 'fulfilled' or status = 'noshow') implies slot.exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      },
      {
        "key" : "mangara-apt-cancelamento",
        "severity" : "error",
        "human" : "O agendamento cancelado tem o motivo do cancelamento.",
        "expression" : "status = 'cancelled' implies cancelationReason.exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      },
      {
        "key" : "mangara-apt-motivo-so-cancelado",
        "severity" : "error",
        "human" : "O motivo do cancelamento só é informado no agendamento cancelado.",
        "expression" : "cancelationReason.exists() implies status = 'cancelled'",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      },
      {
        "key" : "mangara-apt-servico",
        "severity" : "error",
        "human" : "O agendamento tem exatamente um participante HealthcareService.",
        "expression" : "participant.actor.where(reference.matches('(^|/)HealthcareService/')).count() = 1",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      },
      {
        "key" : "mangara-apt-paciente",
        "severity" : "error",
        "human" : "O agendamento tem ao menos um paciente participante, exceto na teleconsultoria.",
        "expression" : "participant.actor.where(reference.matches('(^|/)Patient/')).exists() or serviceType.coding.where(system = 'https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos' and (code = 'TELCONSRAPS' or code = 'TELECONSACOLHE' or code = 'TELECONSTELENORDESTE' or code = 'TELECONSCED')).exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      },
      {
        "key" : "mangara-apt-informacao-referencia",
        "severity" : "error",
        "human" : "Toda informação de apoio é uma referência a outro recurso.",
        "expression" : "supportingInformation.all(reference.exists())",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
      }]
    },
    {
      "id" : "Appointment.identifier",
      "path" : "Appointment.identifier",
      "short" : "Identificadores externos do agendamento",
      "comment" : "Opcional. Previstos: o id da reunião Zoom da teleconsulta (`https://mangara.hsl.org.br/fhir/sid/zoom-meeting-id`) e o número de acesso da lista de trabalho de exames (`https://mangara.hsl.org.br/fhir/NamingSystem/worklist-accession`, `type = v2-0203#ACSN`).",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.identifier.system",
      "path" : "Appointment.identifier.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.identifier.value",
      "path" : "Appointment.identifier.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.status",
      "path" : "Appointment.status",
      "comment" : "Ciclo de vida: `booked` (agendado) → `fulfilled` (atendido), `noshow` (paciente faltou) ou `cancelled` (cancelado). O agendamento com data passada não permanece `booked`. `entered-in-error` marca o agendamento registrado por engano. Os demais códigos do FHIR são aceitos, mas não são usados pelo Mangará Digital.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.cancelationReason",
      "path" : "Appointment.cancelationReason",
      "short" : "Motivo do cancelamento",
      "comment" : "Obrigatório quando `status = cancelled` e proibido nos demais status (invariantes `mangara-apt-cancelamento` e `mangara-apt-motivo-so-cancelado`). Pode ser um código do CodeSystem Motivo do Cancelamento (`https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele`), um texto livre em `text`, ou os dois.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/motivo-cancelamento-agendamento"
      }
    },
    {
      "id" : "Appointment.serviceCategory",
      "path" : "Appointment.serviceCategory",
      "short" : "Modalidade assistencial",
      "comment" : "A modalidade do serviço de saúde (`HealthcareService.category`), por exemplo `07` (Ambulatorial Especializada) ou `05` (Atenção Psicossocial).",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRModalidadeAssistencial"
      }
    },
    {
      "id" : "Appointment.serviceType",
      "path" : "Appointment.serviceType",
      "short" : "Serviço",
      "comment" : "O serviço (`type`) do HealthcareService participante, com um único `coding`: um código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) ou, para procedimentos fora do catálogo, da Tabela SUS (`BRTabelaSUS`), por exemplo `0211040029` (Colposcopia).",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara"
      }
    },
    {
      "id" : "Appointment.serviceType.coding",
      "path" : "Appointment.serviceType.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.serviceType.coding.system",
      "path" : "Appointment.serviceType.coding.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.serviceType.coding.code",
      "path" : "Appointment.serviceType.coding.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.specialty",
      "path" : "Appointment.specialty",
      "comment" : "Não usado: a ocupação (CBO) é a do vínculo do profissional (`PractitionerRole.code`)."
    },
    {
      "id" : "Appointment.appointmentType",
      "path" : "Appointment.appointmentType",
      "comment" : "Do CodeSystem `http://terminology.hl7.org/CodeSystem/v2-0276`: `ROUTINE` (primeira consulta ou rotina) ou `FOLLOWUP` (retorno).",
      "min" : 1,
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://terminology.hl7.org/ValueSet/v2-0276|3.0.0"
      }
    },
    {
      "id" : "Appointment.reasonCode",
      "path" : "Appointment.reasonCode",
      "short" : "Motivo do agendamento",
      "comment" : "Opcional. Problema ou motivo que levou ao agendamento, em geral na telessaúde: um código CIAP-2 (`BRCIAP2`) com o texto, ou só o texto.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRCIAP2"
      }
    },
    {
      "id" : "Appointment.reasonReference",
      "path" : "Appointment.reasonReference",
      "comment" : "Não usado."
    },
    {
      "id" : "Appointment.priority",
      "path" : "Appointment.priority",
      "comment" : "Não usado."
    },
    {
      "id" : "Appointment.description",
      "path" : "Appointment.description",
      "comment" : "Opcional. Resumo do agendamento exibido na agenda.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.supportingInformation",
      "path" : "Appointment.supportingInformation",
      "comment" : "Opcional. Documentos de apoio (`DocumentReference`) e, na troca do profissional principal, o agendamento anterior (`Appointment`). Sempre com `reference` (invariante `mangara-apt-informacao-referencia`): o link da sala vai em `patientInstruction`.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.start",
      "path" : "Appointment.start",
      "comment" : "Com segundos e fuso horário (ex.: `2026-12-10T09:00:00-03:00`). Igual ao início do horário de agenda reservado.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.end",
      "path" : "Appointment.end",
      "comment" : "Posterior a `start` (invariante `mangara-apt-periodo`). Igual ao fim do horário de agenda reservado.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.minutesDuration",
      "path" : "Appointment.minutesDuration",
      "comment" : "Opcional. Quando informado, é igual à diferença entre `end` e `start`, em minutos.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.slot",
      "path" : "Appointment.slot",
      "short" : "Horário de agenda reservado",
      "comment" : "Um único `Slot`, que fica `busy` enquanto o agendamento está ativo. Obrigatório nos status `booked`, `arrived`, `checked-in`, `fulfilled` e `noshow` (invariante `mangara-apt-slot`). No cancelamento a referência pode ser mantida, e o horário volta a `free`. Um horário tem no máximo um agendamento não cancelado.",
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Appointment.created",
      "path" : "Appointment.created",
      "comment" : "Data e hora em que o agendamento foi feito, anterior a `start`.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Appointment.comment",
      "path" : "Appointment.comment",
      "comment" : "Opcional. Observação sobre o agendamento, como remarcação ou retorno.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.patientInstruction",
      "path" : "Appointment.patientInstruction",
      "short" : "Instruções ao paciente e link da teleconsulta",
      "comment" : "Na teleconsulta, o link da sala virtual (ex.: `https://meet.google.com/...`). Nos procedimentos, as orientações de preparo.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.basedOn",
      "path" : "Appointment.basedOn",
      "comment" : "A solicitação que originou o agendamento, quando houver (telessaúde e procedimentos).",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.participant",
      "path" : "Appointment.participant",
      "comment" : "Um participante `HealthcareService` (o serviço agendado); os pacientes (um, ou vários na sessão de grupo), exceto na teleconsultoria, que é entre profissionais; e os profissionais (`Practitioner`, acompanhado do seu vínculo `PractitionerRole`).",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.participant.type",
      "path" : "Appointment.participant.type",
      "short" : "Papel do participante",
      "comment" : "Opcional. Paciente: `PCT` do CodeSystem `BRTipoParticipante`. Profissional: `atendimento` ou `solicitante` do CodeSystem `BRResponsabilidadeParticipante`, ou `TECSEC` (teleconsultor secundário) do CodeSystem Tipo de Participante Mangará.",
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/participante-agendamento-mangara"
      }
    },
    {
      "id" : "Appointment.participant.actor",
      "path" : "Appointment.participant.actor",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Appointment.participant.required",
      "path" : "Appointment.participant.required",
      "comment" : "Opcional. Na telessaúde, o paciente da teleconsultoria pode ser `optional`.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.participant.status",
      "path" : "Appointment.participant.status",
      "comment" : "`accepted` para o serviço e os profissionais. O paciente fica `needs-action` até confirmar presença e `accepted` depois.",
      "mustSupport" : true
    },
    {
      "id" : "Appointment.requestedPeriod",
      "path" : "Appointment.requestedPeriod",
      "comment" : "Não usado."
    }]
  }
}

```
