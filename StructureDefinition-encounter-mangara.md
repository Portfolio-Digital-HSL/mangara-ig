# Atendimento Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Atendimento Mangará**

## Resource Profile: Atendimento Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:EncounterMangara |

 
Atendimento (contato assistencial) realizado no Mangará Digital: teleconsulta, teleinterconsulta, teleconsultoria, sessão de grupo terapêutico ou atendimento psicossocial acompanhado pela equipe. Especializa o BR Core Encounter: fixa a modalidade assistencial em `class`, a modalidade do atendimento em `type`, o serviço do catálogo Mangará em `serviceType` e a conduta ao final do atendimento. 

### Escopo

Este perfil define como um atendimento (contato assistencial) do Mangará Digital é representado em FHIR. Ele especializa o BR Core Encounter 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-encounter`).

Vale para:

* os atendimentos de telessaúde: teleconsulta, teleinterconsulta e teleconsultoria (síncrona ou assíncrona);
* as sessões de grupo terapêutico, com um atendimento para a sessão e um para cada participante;
* o atendimento psicossocial não remoto, registrado com o tipo de atendimento prestado.

O atendimento é ligado ao paciente ([Paciente Mangará](StructureDefinition-patient-mangara.md)), ao estabelecimento responsável ([Organização Mangará](StructureDefinition-organization-mangara.md)), aos profissionais e, quando houver, ao agendamento e à solicitação que o originaram.

### Regras

| | |
| :--- | :--- |
| `status` | `finished`(realizado),`cancelled`(desmarcado ou não realizado) ou`in-progress`(em aberto). |
| `class` | Modalidade assistencial, do ValueSet nacional`BRModalidadeAssistencial`(binding**required**). Saúde mental usa`05`(Atenção Psicossocial); especialidade por telessaúde,`07`(Ambulatorial Especializada). |
| `type` | Obrigatório, um só. Atendimento remoto: código de`BRModalidadeTelessaude`(`Teleconsulta`,`Teleinterconsulta`,`teleconsultoria-sincrona`,`Teleconsultoria-assincrona`…). Atendimento não remoto: código de`BRAtendimentoPrestado`. ValueSet[Modalidade do Atendimento Mangará](ValueSet-tipo-atendimento-mangara.md). |
| `serviceType` | Obrigatório. O serviço do catálogo Mangará (CodeSystem`HSL_Servicos`), o mesmo do`HealthcareService`, da agenda e do agendamento. O atendimento psicossocial fora do catálogo usa`BRServicoEspecializado`. ValueSet[Serviço do Atendimento Mangará](ValueSet-servico-atendimento-mangara.md). |
| `priority` | Obrigatório (BR Core), do ValueSet nacional`BRCaraterAtendimento`. O atendimento agendado usa`03`(Consulta agendada). |
| `subject` | Obrigatório (BR Core). O paciente; na sessão de grupo, o`Group`dos participantes. |
| `partOf` | No atendimento de cada participante de um grupo, aponta para o atendimento da sessão; na teleinterconsulta derivada de outro atendimento, aponta para o atendimento de origem. O atendimento com`partOf`é sempre de um paciente (invariante`mangara-enc-grupo`). |
| `participant` | Cada profissional com o seu papel (`type`, obrigatório no BR Core):`atendimento`,`solicitante`,`alta`… de`BRResponsabilidadeParticipante`, ou`TECSEC`(teleconsultor secundário) do CodeSystem[Tipo de Participante Mangará](CodeSystem-tipo-participante.md).`individual`aponta para`Practitioner`ou`PractitionerRole`. |
| `appointment`/`basedOn` | O agendamento e a solicitação (por exemplo, o pedido de teleinterconsulta) que originaram o atendimento, quando houver. |
| `period` | Obrigatório (BR Core).`start`obrigatório, com fuso horário.`end`obrigatório no atendimento encerrado: a invariante`mangara-enc-fim`é um aviso. |
| `reasonCode` | Motivo do atendimento em CIAP-2 (`BRCIAP2`). |
| `diagnosis` | Condições registradas no atendimento, com`use`obrigatório (BR Core) do CodeSystem`diagnosis-role`(`CM`para comorbidade). |
| `hospitalization` | Procedência e conduta; não indica internação.`admitSource`de`BRProcedencia`(`09`Demanda espontânea ou`12`Demanda referenciada).`dischargeDisposition`é a conduta: ValueSet[Conduta do Atendimento Mangará](ValueSet-conduta-atendimento-mangara.md). |
| `serviceProvider` | Obrigatório (BR Core). O estabelecimento responsável pelo atendimento. |

### Conduta

A conduta (`hospitalization.dischargeDisposition`) depende da modalidade do atendimento:

| | |
| :--- | :--- |
| Teleconsulta e grupo | `BRMotivoDesfecho`(ex.:`08`Retorno,`03`Encaminhamento,`01`Alta clínica) |
| Teleconsultoria | `BRCondutaTeleconsultoria` |
| Teleinterconsulta | [Conduta da Teleinterconsulta](CodeSystem-conduta-teleinterconsulta.md) |

### Sessão de grupo

| | | | |
| :--- | :--- | :--- | :--- |
| Sessão | `Group`dos participantes | — | Como em qualquer atendimento. |
| Participante | `Patient` | Atendimento da sessão | Como em qualquer atendimento, incluindo`priority`e`serviceProvider`;`status = cancelled`quando o paciente faltou. |

### Conformidade com o BR Core

* **`class`**: o BR Core vincula `class` ao ValueSet `ActEncounterCode` do HL7 (binding **extensible**), com `BRModalidadeAssistencial` como binding adicional. Este perfil exige a modalidade assistencial nacional, e o validador pode apontar que o código não pertence ao `ActEncounterCode`.
* **`hospitalization`**: o BR Core exige `admitSource` e `dischargeDisposition` quando `hospitalization` é informado. Por isso, o atendimento em aberto ou cancelado sem conduta não envia `hospitalization`.
* **Terminologias nacionais**: os CodeSystems nacionais usados aqui não trazem os conceitos no pacote de terminologia 1.1.0. O validador confere os códigos pelos ValueSets nacionais.

**Usages:**

* Refer to this Profile: [Atendimento Mangará](StructureDefinition-encounter-mangara.md) and [Marcador Mangará](StructureDefinition-flag-mangara.md)
* Examples for this Profile: [Encounter/atendimento-grupo-participante](Encounter-atendimento-grupo-participante.md), [Encounter/atendimento-grupo-sessao](Encounter-atendimento-grupo-sessao.md) and [Encounter/atendimento-teleinterconsulta](Encounter-atendimento-teleinterconsulta.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-encounter-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-encounter-mangara.csv), [Excel](StructureDefinition-encounter-mangara.xlsx), [Schematron](StructureDefinition-encounter-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "encounter-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara",
  "version" : "0.1.0",
  "name" : "EncounterMangara",
  "title" : "Atendimento Mangará",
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
  "description" : "Atendimento (contato assistencial) realizado no Mangará Digital: teleconsulta, teleinterconsulta, teleconsultoria, sessão de grupo terapêutico ou atendimento psicossocial acompanhado pela equipe. Especializa o BR Core Encounter: fixa a modalidade assistencial em `class`, a modalidade do atendimento em `type`, o serviço do catálogo Mangará em `serviceType` e a conduta ao final do atendimento.",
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
  "type" : "Encounter",
  "baseDefinition" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-encounter",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter",
      "path" : "Encounter",
      "constraint" : [{
        "key" : "mangara-enc-fim",
        "severity" : "warning",
        "human" : "O atendimento encerrado tem a data e hora de fim.",
        "expression" : "status = 'finished' implies period.end.exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"
      },
      {
        "key" : "mangara-enc-grupo",
        "severity" : "error",
        "human" : "O atendimento que faz parte de outro (partOf) é de um paciente, não de um grupo.",
        "expression" : "partOf.exists() implies subject.reference.startsWith('Group/').not()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"
      }]
    },
    {
      "id" : "Encounter.identifier",
      "path" : "Encounter.identifier",
      "comment" : "Opcional. Quando o atendimento foi registrado em outro sistema, o identificador de origem pode ser informado com o `system` desse sistema."
    },
    {
      "id" : "Encounter.status",
      "path" : "Encounter.status",
      "comment" : "`finished` para o atendimento realizado, `cancelled` para o atendimento desmarcado ou não realizado e `in-progress` enquanto o atendimento está aberto.",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "short" : "Modalidade assistencial",
      "comment" : "Código do ValueSet nacional `BRModalidadeAssistencial`, com o `system` `https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial`. Os atendimentos de saúde mental usam `05` (Atenção Psicossocial); os de especialidade por telessaúde, `07` (Ambulatorial Especializada).",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRModalidadeAssistencial"
      }
    },
    {
      "id" : "Encounter.type",
      "path" : "Encounter.type",
      "short" : "Modalidade do atendimento",
      "comment" : "Atendimento remoto: código do ValueSet nacional `BRModalidadeTelessaude` (`Teleconsulta`, `Teleinterconsulta`, `teleconsultoria-sincrona`, `Teleconsultoria-assincrona` etc.). Atendimento não remoto: código do ValueSet nacional `BRAtendimentoPrestado`.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/tipo-atendimento-mangara"
      }
    },
    {
      "id" : "Encounter.serviceType",
      "path" : "Encounter.serviceType",
      "short" : "Serviço do catálogo Mangará",
      "comment" : "O serviço que originou o atendimento, com o mesmo código do `HealthcareService`, da agenda e do agendamento (CodeSystem `HSL_Servicos`). O atendimento psicossocial fora do catálogo usa o código do ValueSet nacional `BRServicoEspecializado`.",
      "min" : 1,
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/servico-atendimento-mangara"
      }
    },
    {
      "id" : "Encounter.priority",
      "path" : "Encounter.priority",
      "short" : "Caráter do atendimento",
      "comment" : "Código do ValueSet nacional `BRCaraterAtendimento`. O atendimento agendado usa `03` (Consulta agendada).",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRCaraterAtendimento"
      }
    },
    {
      "id" : "Encounter.subject",
      "path" : "Encounter.subject",
      "short" : "Paciente (ou grupo, na sessão de grupo)",
      "comment" : "O paciente atendido. Na sessão de grupo, o atendimento da sessão aponta para o `Group` dos participantes e cada participante tem o seu próprio atendimento, com `subject` para o paciente e `partOf` para o atendimento da sessão (invariante `mangara-enc-grupo`).",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara",
        "http://hl7.org/fhir/StructureDefinition/Group"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.basedOn",
      "path" : "Encounter.basedOn",
      "comment" : "A solicitação (por exemplo, o pedido de teleinterconsulta) que originou o atendimento, quando houver.",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.participant",
      "path" : "Encounter.participant",
      "comment" : "Os profissionais do atendimento, cada um com o seu papel.",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.participant.type",
      "path" : "Encounter.participant.type",
      "comment" : "Papel do profissional: código do ValueSet nacional `BRResponsabilidadeParticipante` (`atendimento`, `solicitante`, `alta`...) ou `TECSEC` (teleconsultor secundário) do CodeSystem `TipoParticipante`.",
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/participante-atendimento-mangara"
      }
    },
    {
      "id" : "Encounter.participant.individual",
      "path" : "Encounter.participant.individual",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.appointment",
      "path" : "Encounter.appointment",
      "comment" : "O agendamento que originou o atendimento, quando houver.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.period",
      "path" : "Encounter.period",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.period.start",
      "path" : "Encounter.period.start",
      "comment" : "Data e hora com fuso horário.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.period.end",
      "path" : "Encounter.period.end",
      "comment" : "Obrigatório no atendimento encerrado (`status = finished`). A invariante `mangara-enc-fim` é um aviso.",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.reasonCode",
      "path" : "Encounter.reasonCode",
      "comment" : "Motivo do atendimento em CIAP-2 (ValueSet nacional `BRCIAP2`).",
      "mustSupport" : true,
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRCIAP2"
      }
    },
    {
      "id" : "Encounter.diagnosis",
      "path" : "Encounter.diagnosis",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.diagnosis.condition",
      "path" : "Encounter.diagnosis.condition",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.diagnosis.use",
      "path" : "Encounter.diagnosis.use",
      "comment" : "Código do CodeSystem `http://terminology.hl7.org/CodeSystem/diagnosis-role`. As condições registradas durante o atendimento usam `CM` (comorbidade).",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.hospitalization",
      "path" : "Encounter.hospitalization",
      "short" : "Procedência e conduta",
      "comment" : "No Mangará Digital, guarda a procedência do paciente (`admitSource`) e a conduta ao final do atendimento (`dischargeDisposition`). Não indica internação.",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.hospitalization.admitSource",
      "path" : "Encounter.hospitalization.admitSource",
      "comment" : "Código do ValueSet nacional `BRProcedencia`: `09` (Demanda espontânea) ou `12` (Demanda referenciada).",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRProcedencia"
      }
    },
    {
      "id" : "Encounter.hospitalization.dischargeDisposition",
      "path" : "Encounter.hospitalization.dischargeDisposition",
      "short" : "Conduta",
      "comment" : "Na consulta e no grupo, código do ValueSet nacional `BRMotivoDesfecho` (ex.: `08` Retorno, `03` Encaminhamento, `01` Alta clínica). Na teleconsultoria, código do ValueSet nacional `BRCondutaTeleconsultoria`. Na teleinterconsulta, código do CodeSystem `conduta-teleinterconsulta`.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/conduta-atendimento-mangara"
      }
    },
    {
      "id" : "Encounter.location.location",
      "path" : "Encounter.location.location",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"]
      }]
    },
    {
      "id" : "Encounter.serviceProvider",
      "path" : "Encounter.serviceProvider",
      "comment" : "O estabelecimento responsável pelo atendimento.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.partOf",
      "path" : "Encounter.partOf",
      "short" : "Atendimento da sessão de grupo ou atendimento principal",
      "comment" : "No atendimento de cada participante de um grupo, aponta para o atendimento da sessão. Na teleinterconsulta derivada de outro atendimento, aponta para o atendimento de origem.",
      "type" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-hierarchy",
          "valueBoolean" : true
        }],
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"]
      }],
      "mustSupport" : true
    }]
  }
}

```
