# Profissional Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Profissional Mangará**

## Resource Profile: Profissional Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:PractitionerMangara |

 
Profissional de saúde ou de gestão que atua no Mangará Digital. Especializa o BR Core Practitioner: exige o CPF, o sexo, a ocupação (CBO), um telefone e um e-mail, define o formato do CNS e do registro no conselho profissional e prevê o nome social. 

### Escopo

Este perfil define como um profissional que atua no Mangará Digital é representado em FHIR. Ele especializa o BR Core Practitioner 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-practitioner`). Vale para os profissionais de saúde, como médicos, enfermeiros e psicólogos, e também para os profissionais de gestão e apoio, que não têm registro em conselho.

O vínculo do profissional com um estabelecimento, a ocupação nesse vínculo e a agenda ficam no [PractitionerRole](StructureDefinition-practitioner-role-mangara.md), não neste recurso.

### Regras

| | |
| :--- | :--- |
| `identifier` | O CPF é obrigatório: 11 dígitos, sem máscara,`use = official`e`type = v2-0203#TAX`. O CNS é opcional: 15 dígitos, sem os espaços da exibição, e`type = v2-0203#HC`. Não são previstos outros identificadores além do CPF, do CNS e do registro no conselho. |
| `identifier`(conselho) | Opcional. O`system`vem do CodeSystem`BRConselhoProfissional`e nomeia o conselho e a UF, por exemplo`https://saude.gov.br/fhir/sid/crm-ba`e`https://saude.gov.br/fhir/sid/coren-am`. Nos conselhos regionais, o`system`nomeia a região, por exemplo`crn-pe-al-pb-rn`. O número tem só dígitos, sem máscara nem sufixo.`use = official`, e o`type`é o da fatia do BR Core (tabela abaixo). |
| `active` | Obrigatório (BR Core). O profissional inativo fica com`active = false`. |
| `name` | Um nome civil (`use = official`) com`text`, que é obrigatório. Quando informados,`given`tem os prenomes e`family`o último sobrenome. O nome social, quando houver, vai num segundo nome com`use = usual`. |
| `telecom` | Obrigatório: ao menos um telefone (`system = phone`) e um e-mail (`system = email`), com`use = work`. O telefone tem só dígitos e o DDD (10 ou 11 dígitos). A invariante`mangara-telefone`é um aviso. |
| `gender` | Obrigatório. |
| `birthDate` | Opcional. |
| `address` | Opcional. Endereço profissional com`use = work`.`state`tem a sigla da UF,`city`o nome do município (o código IBGE vai na extensão`br-core-address-municipio`),`postalCode`8 dígitos e`country = BR`. |
| `qualification` | Obrigatória, exatamente uma (o BR Core admite no máximo uma). Traz a ocupação principal: um código CBO de 6 dígitos no CodeSystem`https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`, com o`display`oficial. O registro no conselho não vai em`qualification`. |
| `communication` | Idioma de atendimento:`urn:ietf:bcp:47#pt-BR`. |

### Conselho profissional

| | | | |
| :--- | :--- | :--- | :--- |
| CRM | `identificadorMedico` | `v2-0203#MD` | `BRCRM` |
| COREN | `identificadorEnfermeiro` | `v2-0203#RN` | `BRCOREN` |
| CRO | `identificadorOdontologo` | `v2-0203#DDS` | `BRCRO` |
| CRF | `identificadorFarmaceutico` | `v2-0203#RPH` | `BRCRF` |
| CRP, CRESS, CREFITO, CRN, CREFONO | `identificadorOutrosProfissionais` | `v2-0203#RI` | `BROutrosProfissionais` |

Duas invariantes completam as fatias do BR Core:

* `mangara-pra-conselho-system`: o `system` traz o conselho e a UF (ou a região). Um `system` sem UF, como `https://saude.gov.br/fhir/sid/crm`, ou com códigos numéricos não é aceito.
* `mangara-pra-conselho-numero`: o número tem só dígitos.

### Conformidade com o BR Core

O CodeSystem `BRCBO` está no pacote de terminologia 1.1.0 sem os conceitos (`content = not-present`), e o ValueSet `BROcupacao` lista só parte da CBO. Por isso, o código e o `display` da ocupação não são verificados na validação.

**Usages:**

* Refer to this Profile: [Agendamento Mangará](StructureDefinition-appointment-mangara.md), [Atendimento Mangará](StructureDefinition-encounter-mangara.md), [Marcador Mangará](StructureDefinition-flag-mangara.md), [Vínculo do Profissional Mangará](StructureDefinition-practitioner-role-mangara.md) and [Agenda Mangará](StructureDefinition-schedule-mangara.md)
* Examples for this Profile: [Practitioner/profissional-enfermeira-nome-social](Practitioner-profissional-enfermeira-nome-social.md), [Practitioner/profissional-gestor-inativo](Practitioner-profissional-gestor-inativo.md) and [Practitioner/profissional-medico](Practitioner-profissional-medico.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-practitioner-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-practitioner-mangara.csv), [Excel](StructureDefinition-practitioner-mangara.xlsx), [Schematron](StructureDefinition-practitioner-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "practitioner-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara",
  "version" : "0.1.0",
  "name" : "PractitionerMangara",
  "title" : "Profissional Mangará",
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
  "description" : "Profissional de saúde ou de gestão que atua no Mangará Digital. Especializa o BR Core Practitioner: exige o CPF, o sexo, a ocupação (CBO), um telefone e um e-mail, define o formato do CNS e do registro no conselho profissional e prevê o nome social.",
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
  "type" : "Practitioner",
  "baseDefinition" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-practitioner",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Practitioner",
      "path" : "Practitioner",
      "constraint" : [{
        "key" : "mangara-pra-conselho-system",
        "severity" : "error",
        "human" : "O registro no conselho usa o system do CodeSystem BRConselhoProfissional: conselho e UF (ou região).",
        "expression" : "identifier.where(system.startsWith('https://saude.gov.br/fhir/sid/') and system != 'https://saude.gov.br/fhir/sid/cpf' and system != 'https://saude.gov.br/fhir/sid/cns').all(system.matches('^https://saude\\\\.gov\\\\.br/fhir/sid/(crm|crf|cro|coren|cress|crp|crefito|crn|crefono)(-[a-z]{2})+$'))",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      },
      {
        "key" : "mangara-pra-conselho-numero",
        "severity" : "error",
        "human" : "O número do registro no conselho tem só dígitos, sem máscara nem sufixo.",
        "expression" : "identifier.where(system.startsWith('https://saude.gov.br/fhir/sid/') and system != 'https://saude.gov.br/fhir/sid/cpf' and system != 'https://saude.gov.br/fhir/sid/cns').all(value.matches('^[0-9]+$'))",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.identifier",
      "path" : "Practitioner.identifier",
      "short" : "CPF (obrigatório), CNS e registro no conselho profissional",
      "comment" : "O CPF é obrigatório. O CNS e o registro no conselho são opcionais. Todo identificador tem `use = official` e o `type` da fatia do BR Core. Outros identificadores não são previstos: o CPF com o system da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/cpf`) e o CNS com `https://saude.gov.br/sid/cns` não devem ser gravados.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:cns",
      "path" : "Practitioner.identifier",
      "sliceName" : "cns",
      "comment" : "15 dígitos, sem máscara (sem os espaços da exibição). `use = official` e `type = v2-0203#HC`.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:cns.value",
      "path" : "Practitioner.identifier.value",
      "constraint" : [{
        "key" : "mangara-cns-formato",
        "severity" : "error",
        "human" : "O CNS tem exatamente 15 dígitos, sem máscara.",
        "expression" : "matches('^[0-9]{15}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.identifier:cpf",
      "path" : "Practitioner.identifier",
      "sliceName" : "cpf",
      "comment" : "11 dígitos, sem máscara, com dígitos verificadores válidos. `use = official` e `type = v2-0203#TAX`.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:cpf.value",
      "path" : "Practitioner.identifier.value",
      "constraint" : [{
        "key" : "mangara-cpf-formato",
        "severity" : "error",
        "human" : "O CPF tem exatamente 11 dígitos, sem máscara.",
        "expression" : "matches('^[0-9]{11}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.identifier:identificadorMedico",
      "path" : "Practitioner.identifier",
      "sliceName" : "identificadorMedico",
      "short" : "Registro no CRM",
      "comment" : "`system` = `https://saude.gov.br/fhir/sid/crm-{uf}` (ex.: `crm-ba`), `use = official`, `type = v2-0203#MD` e o número só com dígitos.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:identificadorFarmaceutico",
      "path" : "Practitioner.identifier",
      "sliceName" : "identificadorFarmaceutico",
      "short" : "Registro no CRF",
      "comment" : "`system` = `https://saude.gov.br/fhir/sid/crf-{uf}`, `use = official`, `type = v2-0203#RPH` e o número só com dígitos.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:identificadorOdontologo",
      "path" : "Practitioner.identifier",
      "sliceName" : "identificadorOdontologo",
      "short" : "Registro no CRO",
      "comment" : "`system` = `https://saude.gov.br/fhir/sid/cro-{uf}`, `use = official`, `type = v2-0203#DDS` e o número só com dígitos.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:identificadorEnfermeiro",
      "path" : "Practitioner.identifier",
      "sliceName" : "identificadorEnfermeiro",
      "short" : "Registro no COREN",
      "comment" : "`system` = `https://saude.gov.br/fhir/sid/coren-{uf}`, `use = official`, `type = v2-0203#RN` e o número só com dígitos.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.identifier:identificadorOutrosProfissionais",
      "path" : "Practitioner.identifier",
      "sliceName" : "identificadorOutrosProfissionais",
      "short" : "Registro em outro conselho (CRP, CRESS, CREFITO, CRN, CREFONO)",
      "comment" : "`system` do ValueSet `BROutrosProfissionais`. Alguns conselhos são regionais e o system nomeia a região, não a UF (ex.: `crn-pe-al-pb-rn`, `crefito-ro-ac`, `crp-am-rr`). `use = official`, `type = v2-0203#RI` e o número só com dígitos.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.active",
      "path" : "Practitioner.active",
      "comment" : "Sempre informado (BR Core). O profissional inativo fica com `active = false` e perde o acesso ao portal.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name",
      "path" : "Practitioner.name",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "use"
        }],
        "description" : "Nome civil e nome social",
        "rules" : "open"
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name.text",
      "path" : "Practitioner.name.text",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name.family",
      "path" : "Practitioner.name.family",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name.given",
      "path" : "Practitioner.name.given",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name:nomeCivil",
      "path" : "Practitioner.name",
      "sliceName" : "nomeCivil",
      "short" : "Nome civil",
      "comment" : "`text` com o nome completo. Quando informados, `given` tem os prenomes e `family` o último sobrenome.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name:nomeCivil.use",
      "path" : "Practitioner.name.use",
      "min" : 1,
      "patternCode" : "official"
    },
    {
      "id" : "Practitioner.name:nomeSocial",
      "path" : "Practitioner.name",
      "sliceName" : "nomeSocial",
      "short" : "Nome social",
      "comment" : "Sempre `use = usual`. Não usar `nickname`.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.name:nomeSocial.use",
      "path" : "Practitioner.name.use",
      "min" : 1,
      "patternCode" : "usual"
    },
    {
      "id" : "Practitioner.telecom",
      "path" : "Practitioner.telecom",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Telefone e e-mail",
        "rules" : "open"
      },
      "comment" : "`use = work`. Ao menos um telefone e um e-mail; o telefone só com dígitos e com DDD (10 ou 11 dígitos).",
      "min" : 2,
      "constraint" : [{
        "key" : "mangara-telefone",
        "severity" : "warning",
        "human" : "O telefone tem só dígitos, com DDD (10 ou 11 dígitos).",
        "expression" : "system = 'phone' implies value.matches('^[0-9]{10,11}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.telecom:telefone",
      "path" : "Practitioner.telecom",
      "sliceName" : "telefone",
      "short" : "Telefone (obrigatório)",
      "min" : 1,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.telecom:telefone.system",
      "path" : "Practitioner.telecom.system",
      "min" : 1,
      "patternCode" : "phone"
    },
    {
      "id" : "Practitioner.telecom:telefone.value",
      "path" : "Practitioner.telecom.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.telecom:email",
      "path" : "Practitioner.telecom",
      "sliceName" : "email",
      "short" : "E-mail (obrigatório)",
      "min" : 1,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.telecom:email.system",
      "path" : "Practitioner.telecom.system",
      "min" : 1,
      "patternCode" : "email"
    },
    {
      "id" : "Practitioner.telecom:email.value",
      "path" : "Practitioner.telecom.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.address",
      "path" : "Practitioner.address",
      "comment" : "Endereço profissional, `use = work`. Opcional.",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.address.extension:municipio",
      "path" : "Practitioner.address.extension",
      "sliceName" : "municipio",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.address.city",
      "path" : "Practitioner.address.city",
      "comment" : "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`.",
      "constraint" : [{
        "key" : "mangara-end-cidade-nome",
        "severity" : "error",
        "human" : "O município é informado pelo nome, não pelo código IBGE.",
        "expression" : "matches('^[0-9]+$').not()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.address.state",
      "path" : "Practitioner.address.state",
      "comment" : "Sigla da UF com 2 letras maiúsculas (ex.: BA).",
      "constraint" : [{
        "key" : "mangara-end-uf",
        "severity" : "error",
        "human" : "A UF é a sigla com 2 letras maiúsculas.",
        "expression" : "matches('^[A-Z]{2}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.address.postalCode",
      "path" : "Practitioner.address.postalCode",
      "constraint" : [{
        "key" : "mangara-end-cep",
        "severity" : "error",
        "human" : "O CEP tem exatamente 8 dígitos, sem máscara.",
        "expression" : "matches('^[0-9]{8}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.address.country",
      "path" : "Practitioner.address.country",
      "comment" : "Código ISO 3166 do país. Usar `BR`.",
      "constraint" : [{
        "key" : "mangara-end-pais",
        "severity" : "error",
        "human" : "O país é o código ISO 3166 (2 ou 3 letras maiúsculas).",
        "expression" : "matches('^[A-Z]{2,3}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }]
    },
    {
      "id" : "Practitioner.gender",
      "path" : "Practitioner.gender",
      "comment" : "Obrigatório.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.birthDate",
      "path" : "Practitioner.birthDate",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.qualification",
      "path" : "Practitioner.qualification",
      "short" : "Ocupação (CBO), obrigatória",
      "comment" : "Exatamente uma (o BR Core admite no máximo uma), com a ocupação principal do profissional. O registro no conselho fica em `identifier`, não em `qualification`.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.qualification.code",
      "path" : "Practitioner.qualification.code",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.qualification.code.coding",
      "path" : "Practitioner.qualification.code.coding",
      "comment" : "Código CBO com 6 dígitos e o `display` oficial da CBO.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.qualification.code.coding.system",
      "path" : "Practitioner.qualification.code.coding.system",
      "min" : 1,
      "fixedUri" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.qualification.code.coding.code",
      "path" : "Practitioner.qualification.code.coding.code",
      "min" : 1,
      "constraint" : [{
        "key" : "mangara-cbo-formato",
        "severity" : "error",
        "human" : "O código CBO tem exatamente 6 dígitos.",
        "expression" : "matches('^[0-9]{6}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.qualification.code.coding.display",
      "path" : "Practitioner.qualification.code.coding.display",
      "mustSupport" : true
    },
    {
      "id" : "Practitioner.communication",
      "path" : "Practitioner.communication",
      "comment" : "Idioma de atendimento: `urn:ietf:bcp:47#pt-BR`.",
      "mustSupport" : true
    }]
  }
}

```
