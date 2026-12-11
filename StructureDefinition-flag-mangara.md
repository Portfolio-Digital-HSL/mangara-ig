# Marcador Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Marcador Mangará**

## Resource Profile: Marcador Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:FlagMangara |

 
Marcador da jornada do paciente nos projetos do Mangará Digital: questionário respondido, elegibilidade, consulta ou grupo do serviço, pesquisa de satisfação pendente ou registro administrativo. Especializa o Flag do FHIR R4, pois o BR Core não define perfil de Flag. 

### Escopo

Este perfil define como um marcador da jornada do paciente nos projetos do Mangará Digital é representado em FHIR. O BR Core 1.7.1 não define perfil de Flag; este perfil especializa o recurso Flag do FHIR R4.

O marcador registra um fato da participação do paciente em um projeto, que o portal usa para conduzir o fluxo de atendimento. Não é usado para alertas clínicos. Há três famílias de marcador:

| | | |
| :--- | :--- | :--- |
| Questionário e elegibilidade | [Marcadores Mangará](CodeSystem-Mangara-Marcadores.md) | Triagem APOST respondida (`APOST-TRIAGEM`), questionários ESJ, elegibilidade para a AgSUS (`AGSUS-MIGRAR`). |
| Consulta e grupo | Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) | Um marcador por consulta agendada ou por participação em grupo, com o código do serviço. |
| Pesquisa e registro administrativo | [Tipos de Marcador Mangará](CodeSystem-Mangara-TipoMarcador.md) | Pesquisa de satisfação pendente (`NPS`) e registro de mau uso do projeto (`MAU-USO-PROJETO`). |

### Regras

| | |
| :--- | :--- |
| `status` | `active`enquanto o marcador vale;`inactive`quando é encerrado (consulta ou grupo cancelado ou encerrado, pesquisa respondida ou expirada), com`period.end`. |
| `category` | Obrigatório, com um`coding`: o projeto, do CodeSystem[Projetos Mangará](CodeSystem-Mangara-Projetos.md)(binding**extensible**). O registro`MAU-USO-PROJETO`usa`flag-category#admin`. |
| `code` | Obrigatório, com um único`coding`com`system`,`code`e`display`. O`system`é Marcadores Mangará, Tipos de Marcador Mangará ou Serviços Mangará (invariante`mangara-flag-code-sistema`); o ValueSet[Marcadores Mangará](ValueSet-marcadores-mangara.md)é vinculado com força**extensible**.`text`é livre: no`MAU-USO-PROJETO`, traz a justificativa do profissional. |
| `identifier` | O identificador-marcador repete o`code`(`system`= URL do CodeSystem,`value`= o código) e serve de chave de busca (invariante`mangara-flag-identificador-marcador`). Vínculos:`https://mangara.hsl.org.br/fhir/sid/appointment-id`(id lógico do Appointment, nas consultas),`.../sid/group-number`(número do grupo, 5 dígitos) e`.../sid/nps-token`(pesquisa NPS). Outros identificadores não são previstos (invariante`mangara-flag-identificador-sistemas`). |
| `subject` | O[Paciente Mangará](StructureDefinition-patient-mangara.md). Só a pesquisa NPS pode ter como`subject`o profissional solicitante (Practitioner), invariante`mangara-flag-subject`. |
| `period` | Obrigatório, com`start`. Início e fim com data, hora e fuso horário (`Z`ou`-03:00`), invariante`mangara-flag-periodo`. Questionário: início e fim do preenchimento. Elegibilidade: a partir de quando vale. Consulta: horário do agendamento. Grupo: primeiro e último encontro. Pesquisa: envio e encerramento. |
| `encounter` | Atendimento que originou a pesquisa NPS ou o registro`MAU-USO-PROJETO`. |
| `author` | Opcional: o profissional que registrou o marcador (Practitioner) ou a[Organização Mangará](StructureDefinition-organization-mangara.md)responsável (grupos). |
| extensão[Organização do autor](StructureDefinition-FlagAuthorOrganization.md) | Opcional: a Organização Mangará em nome da qual o marcador foi registrado, sempre com`reference`. |
| extensão[NPS expirada automaticamente](StructureDefinition-nps-flag-auto-expired.md) | Só no`NPS`com`status = inactive`, quando a pesquisa foi encerrada por prazo, sem resposta. |

### Terminologia

Os CodeSystems [Projetos Mangará](CodeSystem-Mangara-Projetos.md), [Marcadores Mangará](CodeSystem-Mangara-Marcadores.md) e [Tipos de Marcador Mangará](CodeSystem-Mangara-TipoMarcador.md) e as duas extensões mantêm as URLs em `https://mangara.hsl.org.br/fhir/`, que são as gravadas nos marcadores; por isso não seguem o canonical do guia.

### Conformidade com o BR Core

O BR Core 1.7.1 não tem perfil de Flag. Este perfil deriva do Flag do FHIR R4 e usa os perfis Mangará derivados do BR Core em `subject` (Paciente) e `author` (Organização).

**Usages:**

* Examples for this Profile: [Flag/marcador-grupo-terapeutico](Flag-marcador-grupo-terapeutico.md), [Flag/marcador-nps-expirada](Flag-marcador-nps-expirada.md) and [Flag/marcador-triagem-apost](Flag-marcador-triagem-apost.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-flag-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-flag-mangara.csv), [Excel](StructureDefinition-flag-mangara.xlsx), [Schematron](StructureDefinition-flag-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "flag-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara",
  "version" : "0.1.0",
  "name" : "FlagMangara",
  "title" : "Marcador Mangará",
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
  "description" : "Marcador da jornada do paciente nos projetos do Mangará Digital: questionário respondido, elegibilidade, consulta ou grupo do serviço, pesquisa de satisfação pendente ou registro administrativo. Especializa o Flag do FHIR R4, pois o BR Core não define perfil de Flag.",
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
  "type" : "Flag",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Flag",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Flag",
      "path" : "Flag",
      "constraint" : [{
        "key" : "mangara-flag-identificador-marcador",
        "severity" : "error",
        "human" : "O identificador-marcador repete o system e o código do code.",
        "expression" : "identifier.where(system.contains('/fhir/CodeSystem/')).all(system = %resource.code.coding.first().system and value = %resource.code.coding.first().code)",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
      },
      {
        "key" : "mangara-flag-identificador-sistemas",
        "severity" : "error",
        "human" : "Só são previstos o identificador-marcador e os de appointment-id, group-number e nps-token.",
        "expression" : "identifier.all(system = %resource.code.coding.first().system or system = 'https://mangara.hsl.org.br/fhir/sid/appointment-id' or system = 'https://mangara.hsl.org.br/fhir/sid/group-number' or system = 'https://mangara.hsl.org.br/fhir/sid/nps-token')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
      },
      {
        "key" : "mangara-flag-subject",
        "severity" : "error",
        "human" : "O subject é um Patient; só a pesquisa NPS pode ter um Practitioner.",
        "expression" : "subject.reference.contains('Practitioner/') implies code.coding.where(code = 'NPS').exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
      }]
    },
    {
      "id" : "Flag.extension",
      "path" : "Flag.extension",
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
      "id" : "Flag.extension:organizacaoAutor",
      "path" : "Flag.extension",
      "sliceName" : "organizacaoAutor",
      "short" : "Organização do autor",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Flag.extension:npsExpirada",
      "path" : "Flag.extension",
      "sliceName" : "npsExpirada",
      "short" : "NPS encerrada por prazo",
      "comment" : "Só no marcador `NPS` com `status = inactive`.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Flag.identifier",
      "path" : "Flag.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "short" : "Marcador e vínculo (agendamento, grupo ou pesquisa)",
      "comment" : "O identificador-marcador repete o code: `system` = URL do CodeSystem do code e `value` = o código. Serve de chave de busca. Os demais vinculam o marcador ao agendamento (`appointment-id`), ao grupo (`group-number`) ou à pesquisa NPS (`nps-token`). Outros identificadores não são previstos.",
      "mustSupport" : true
    },
    {
      "id" : "Flag.identifier:agendamento",
      "path" : "Flag.identifier",
      "sliceName" : "agendamento",
      "short" : "Id lógico do Appointment",
      "comment" : "Nos marcadores de consulta: o id lógico do Appointment (numérico ou UUID).",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Flag.identifier:agendamento.system",
      "path" : "Flag.identifier.system",
      "min" : 1,
      "patternUri" : "https://mangara.hsl.org.br/fhir/sid/appointment-id"
    },
    {
      "id" : "Flag.identifier:agendamento.value",
      "path" : "Flag.identifier.value",
      "min" : 1
    },
    {
      "id" : "Flag.identifier:grupo",
      "path" : "Flag.identifier",
      "sliceName" : "grupo",
      "short" : "Número do grupo",
      "comment" : "Nos marcadores de grupo: o número do grupo, com 5 dígitos.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Flag.identifier:grupo.system",
      "path" : "Flag.identifier.system",
      "min" : 1,
      "patternUri" : "https://mangara.hsl.org.br/fhir/sid/group-number"
    },
    {
      "id" : "Flag.identifier:grupo.value",
      "path" : "Flag.identifier.value",
      "min" : 1,
      "constraint" : [{
        "key" : "mangara-flag-numero-grupo",
        "severity" : "error",
        "human" : "O número do grupo tem 5 dígitos.",
        "expression" : "matches('^[0-9]{5}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
      }]
    },
    {
      "id" : "Flag.identifier:pesquisaNps",
      "path" : "Flag.identifier",
      "sliceName" : "pesquisaNps",
      "short" : "Token da pesquisa NPS",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Flag.identifier:pesquisaNps.system",
      "path" : "Flag.identifier.system",
      "min" : 1,
      "patternUri" : "https://mangara.hsl.org.br/fhir/sid/nps-token"
    },
    {
      "id" : "Flag.identifier:pesquisaNps.value",
      "path" : "Flag.identifier.value",
      "min" : 1
    },
    {
      "id" : "Flag.status",
      "path" : "Flag.status",
      "comment" : "`active` enquanto o marcador vale (consulta ou grupo mantido, pesquisa pendente); `inactive` quando é encerrado (consulta ou grupo cancelado ou encerrado, pesquisa respondida ou expirada), com `period.end`.",
      "mustSupport" : true
    },
    {
      "id" : "Flag.category",
      "path" : "Flag.category",
      "short" : "Projeto",
      "comment" : "Um código do CodeSystem Projetos Mangará. O registro administrativo `MAU-USO-PROJETO` usa `flag-category#admin`.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/projetos-mangara"
      }
    },
    {
      "id" : "Flag.category.coding",
      "path" : "Flag.category.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Flag.category.coding.system",
      "path" : "Flag.category.coding.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Flag.category.coding.code",
      "path" : "Flag.category.coding.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Flag.code",
      "path" : "Flag.code",
      "short" : "Marcador",
      "comment" : "Um código de Marcadores Mangará, de Tipos de Marcador Mangará ou, nos marcadores de consulta e grupo, do catálogo Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`), com o `display` do CodeSystem.",
      "constraint" : [{
        "key" : "mangara-flag-code-sistema",
        "severity" : "error",
        "human" : "O code é de Marcadores Mangará, de Tipos de Marcador Mangará ou de Serviços Mangará.",
        "expression" : "coding.all(system = 'https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores' or system = 'https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador' or system = 'https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
      }],
      "mustSupport" : true,
      "binding" : {
        "strength" : "extensible",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/marcadores-mangara"
      }
    },
    {
      "id" : "Flag.code.coding",
      "path" : "Flag.code.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Flag.code.coding.system",
      "path" : "Flag.code.coding.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Flag.code.coding.code",
      "path" : "Flag.code.coding.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Flag.code.coding.display",
      "path" : "Flag.code.coding.display",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Flag.code.text",
      "path" : "Flag.code.text",
      "comment" : "Texto livre. No registro `MAU-USO-PROJETO`, traz a justificativa escrita pelo profissional.",
      "mustSupport" : true
    },
    {
      "id" : "Flag.subject",
      "path" : "Flag.subject",
      "short" : "Paciente (ou o profissional solicitante, na pesquisa NPS)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Flag.period",
      "path" : "Flag.period",
      "comment" : "Data e hora com fuso. Questionário: início e fim do preenchimento. Elegibilidade: a partir de quando vale. Consulta: horário do agendamento. Grupo: primeiro e último encontro. Pesquisa NPS: envio e encerramento.",
      "min" : 1,
      "constraint" : [{
        "key" : "mangara-flag-periodo",
        "severity" : "error",
        "human" : "Início e fim com data, hora e fuso horário.",
        "expression" : "start.exists() and start.toString().matches('^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}(:[0-9]{2}([.][0-9]+)?)?(Z|[+-][0-9]{2}:[0-9]{2})$') and (end.exists() implies end.toString().matches('^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}(:[0-9]{2}([.][0-9]+)?)?(Z|[+-][0-9]{2}:[0-9]{2})$'))",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Flag.period.start",
      "path" : "Flag.period.start",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Flag.period.end",
      "path" : "Flag.period.end",
      "mustSupport" : true
    },
    {
      "id" : "Flag.encounter",
      "path" : "Flag.encounter",
      "comment" : "Atendimento que originou a pesquisa NPS ou o registro `MAU-USO-PROJETO`.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Flag.author",
      "path" : "Flag.author",
      "comment" : "Profissional que registrou o marcador ou organização responsável (grupos). Opcional nos marcadores gerados pelo sistema.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara",
        "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
      }],
      "mustSupport" : true
    }]
  }
}

```
