# Organização Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Organização Mangará**

## Resource Profile: Organização Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:OrganizationMangara |

 
Estabelecimento de saúde ou unidade de gestão da saúde indígena (DSEI e Polo Base) no Mangará Digital. Especializa o BR Core Organization: exige o CNES (ou, no DSEI e no Polo Base, o código próprio), o tipo de estabelecimento e a situação, e define os vínculos da saúde indígena. 

### Escopo

Este perfil define como um estabelecimento de saúde do Mangará Digital é representado em FHIR. Ele especializa o BR Core Organization 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization`). Vale para os estabelecimentos com CNES e para as unidades de gestão da saúde indígena: o Distrito Sanitário Especial Indígena (DSEI) e o Polo Base.

Cada organização tem exatamente uma [Location](StructureDefinition-location-mangara.md), que é o seu local físico.

### Fonte dos dados

O cadastro segue o CNES. Nome fantasia, razão social, tipo de estabelecimento, CNPJ, endereço, telefone e e-mail são os que constam no CNES; a Location recebe do CNES as coordenadas (latitude e longitude), quando ele as tiver. O DSEI e o Polo Base sem CNES são cadastrados com os dados da gestão da saúde indígena.

Um CNES identifica uma única organização. Quando duas organizações têm o mesmo CNES, permanece ativa a que confere com o CNES. Antes de inativar a outra (`active = false`):

* todas as referências a ela passam para a que permanece: `Encounter.serviceProvider`, `Location.managingOrganization`, `PractitionerRole.organization`, `Patient.managingOrganization`, `memberOf` e as demais; a referência por `identifier` leva o CNES da que permanece;
* a sua Location passa para a que permanece, se esta não tiver Location; senão, fica com `status = inactive` e as referências a ela passam para a Location da que permanece.

### Regras

| | |
| :--- | :--- |
| `identifier` | CNES obrigatório, com 7 dígitos (zeros à esquerda),`use = official`e`type = v2-0203#PRN`. Só o DSEI e o Polo Base podem não ter CNES: nesse caso são identificados pelo código próprio (invariante`mangara-org-identificador`). CNPJ opcional, com 14 dígitos e`type = v2-0203#TAX`. Cada identificador aparece uma vez, só com o system de`saude.gov.br`. Outros identificadores não são previstos: os do NamingSystem da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/...`), gravados por integrações antigas, não são usados (invariante`mangara-org-sem-rnds`, de aviso). |
| `active` | Obrigatório. A organização inativa fica com`active = false`. |
| `type` | Obrigatório: o tipo de estabelecimento do CNES, um código do ValueSet`BRTipoEstabelecimentoSaude`com o`display`oficial (em maiúsculas e sem acento). DSEI e Polo Base sem CNES usam`72`(UNIDADE DE ATENCAO A SAUDE INDIGENA). |
| `name` | Nome fantasia do CNES. |
| `alias` | Razão social do CNES (ou da mantenedora). Obrigatório (BR Core). O Polo Base sem razão social própria repete o nome. |
| `telecom` | `use = work`. Telefone só com dígitos e com DDD (10 ou 11 dígitos). Telefone e e-mail do CNES. A invariante`mangara-telefone`é um aviso: as cargas trouxeram telefones incompletos, que se corrigem pelo CNES. |
| `address` | Obrigatório (BR Core): o endereço do CNES, com`use = work`e`type = physical`.`state`com a sigla da UF,`city`com o nome do município (código IBGE na extensão`br-core-address-municipio`),`postalCode`com 8 dígitos e`country = BR`. |
| `contact` | No máximo um: o responsável administrativo, com`purpose = contactentity-type#ADMIN`(`display = Administrative`) e nome. |

### Saúde indígena

A rede da saúde indígena é uma hierarquia de três níveis: DSEI, Polo Base e unidade de saúde indígena.

| | | | |
| :--- | :--- | :--- | :--- |
| DSEI | `DSEI` | `https://saude.gov.br/fhir/sid/dsei`(obrigatório) | — |
| Polo Base | `PoloBase` | `https://saude.gov.br/fhir/sid/polo-base`(obrigatório) | extensão`br-core-organization-memberof`para o DSEI (exatamente uma) |
| Unidade indígena (UBSI, posto, CASAI) | sem subtipo | — | extensão`br-core-organization-memberof`para o Polo Base, uma por Polo Base; nunca direto para o DSEI |

O subtipo usa o ValueSet [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.md) (binding **required**), com os códigos `DSEI` e `PoloBase` do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento`. Todo vínculo da hierarquia usa a extensão `memberOf`: a unidade pertence ao Polo Base, e o Polo Base pertence ao DSEI. O `memberOf` do Polo Base aponta para uma organização com o identificador `dsei`, e o da unidade para uma com o identificador `polo-base`. As invariantes `mangara-org-dsei` e `mangara-org-polo-base` exigem o identificador próprio, o `memberOf` único no Polo Base e nenhum `memberOf` no DSEI. `partOf` não é usado.

### Conformidade com o BR Core

O BR Core 1.7.1 vincula o subtipo ao ValueSet `SubtipoEstabelecimento` (binding **preferred**), e nem esse ValueSet nem o CodeSystem de mesmo nome estão publicados no pacote de terminologia 1.1.0. Por isso, este perfil vincula o subtipo ao ValueSet próprio [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.md), que restringe os códigos a `DSEI` e `PoloBase`. Instâncias com subtipo acusam aviso de código não verificado até a publicação do CodeSystem nacional.

**Usages:**

* Refer to this Profile: [Organização do autor do marcador](StructureDefinition-FlagAuthorOrganization.md), [Atendimento Mangará](StructureDefinition-encounter-mangara.md), [Marcador Mangará](StructureDefinition-flag-mangara.md), [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.md)... Show 2 more, [Local Mangará](StructureDefinition-location-mangara.md) and [Vínculo do Profissional Mangará](StructureDefinition-practitioner-role-mangara.md)
* Examples for this Profile: [DSEI RIO VERDE](Organization-organizacao-dsei.md), [POLO BASE SAO JERONIMO](Organization-organizacao-polo-base.md), [UBS CENTRO](Organization-organizacao-ubs.md) and [UBSI ALDEIA BOA ESPERANCA](Organization-organizacao-ubsi.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-organization-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-organization-mangara.csv), [Excel](StructureDefinition-organization-mangara.xlsx), [Schematron](StructureDefinition-organization-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "organization-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara",
  "version" : "0.1.0",
  "name" : "OrganizationMangara",
  "title" : "Organização Mangará",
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
  "description" : "Estabelecimento de saúde ou unidade de gestão da saúde indígena (DSEI e Polo Base) no Mangará Digital. Especializa o BR Core Organization: exige o CNES (ou, no DSEI e no Polo Base, o código próprio), o tipo de estabelecimento e a situação, e define os vínculos da saúde indígena.",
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
  "type" : "Organization",
  "baseDefinition" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Organization",
      "path" : "Organization",
      "constraint" : [{
        "key" : "mangara-org-identificador",
        "severity" : "error",
        "human" : "O estabelecimento tem CNES. Só o DSEI e o Polo Base podem não ter CNES.",
        "expression" : "identifier.where(system = 'https://saude.gov.br/fhir/sid/cnes').exists() or extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype').value.ofType(CodeableConcept).coding.where(code = 'DSEI' or code = 'PoloBase').exists()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      },
      {
        "key" : "mangara-org-sem-rnds",
        "severity" : "warning",
        "human" : "Os identificadores usam os systems de saude.gov.br, não os do NamingSystem da RNDS.",
        "expression" : "identifier.where(system.startsWith('http://rnds.saude.gov.br/')).empty()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      },
      {
        "key" : "mangara-org-dsei",
        "severity" : "error",
        "human" : "O DSEI tem o identificador dsei e não tem memberOf.",
        "expression" : "extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype').value.ofType(CodeableConcept).coding.where(code = 'DSEI').exists() implies (identifier.where(system = 'https://saude.gov.br/fhir/sid/dsei').exists() and extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-memberof').empty())",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      },
      {
        "key" : "mangara-org-polo-base",
        "severity" : "error",
        "human" : "O Polo Base tem o identificador polo-base e exatamente um memberOf, para o DSEI.",
        "expression" : "extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype').value.ofType(CodeableConcept).coding.where(code = 'PoloBase').exists() implies (identifier.where(system = 'https://saude.gov.br/fhir/sid/polo-base').exists() and extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-memberof').count() = 1)",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.extension:subType",
      "path" : "Organization.extension",
      "sliceName" : "subType",
      "short" : "Subtipo: DSEI ou PoloBase",
      "comment" : "Só para o Distrito Sanitário Especial Indígena (`DSEI`) e o Polo-base (`PoloBase`), do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento`. Os demais estabelecimentos não têm subtipo.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.extension:subType.value[x]",
      "path" : "Organization.extension.value[x]",
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://mangaradigital.org/fhir/mangara/ValueSet/subtipo-estabelecimento-mangara"
      }
    },
    {
      "id" : "Organization.extension:memberOf",
      "path" : "Organization.extension",
      "sliceName" : "memberOf",
      "short" : "DSEI do Polo Base; Polo Base da unidade indígena",
      "comment" : "Hierarquia da saúde indígena: a unidade (UBSI, posto, CASAI) pertence a um Polo Base, e o Polo Base pertence a um DSEI. No Polo Base, exatamente uma, para a organização do DSEI (que tem o identificador `dsei`). Na unidade de saúde indígena, uma por Polo Base a que ela está vinculada, sempre para uma organização com o identificador `polo-base`; a unidade não aponta direto para o DSEI. Não é usada no DSEI.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier",
      "path" : "Organization.identifier",
      "short" : "CNES (ou código do DSEI / Polo Base)",
      "comment" : "Todo estabelecimento tem o CNES. DSEI e Polo Base sem CNES são identificados pelo código próprio (`dsei` ou `polo-base`). Outros identificadores não são previstos. Cada identificador aparece uma vez, só com o system de `saude.gov.br`: os do NamingSystem da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/cnes` e `.../cnpj`), gravados por integrações antigas, não são usados (invariante `mangara-org-sem-rnds`, de aviso). Um CNES identifica uma única organização.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:cnes",
      "path" : "Organization.identifier",
      "sliceName" : "cnes",
      "comment" : "7 dígitos, sem máscara e com zeros à esquerda. `use = official` e `type = v2-0203#PRN`.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:cnes.type",
      "path" : "Organization.identifier.type",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:cnes.value",
      "path" : "Organization.identifier.value",
      "constraint" : [{
        "key" : "mangara-cnes-formato",
        "severity" : "error",
        "human" : "O CNES tem exatamente 7 dígitos.",
        "expression" : "matches('^[0-9]{7}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.identifier:cpf",
      "path" : "Organization.identifier",
      "sliceName" : "cpf",
      "max" : "0"
    },
    {
      "id" : "Organization.identifier:cnpj",
      "path" : "Organization.identifier",
      "sliceName" : "cnpj",
      "comment" : "14 dígitos, sem máscara. `use = official` e `type = v2-0203#TAX`. Opcional; quando informado, é o CNPJ que consta no CNES.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:cnpj.type",
      "path" : "Organization.identifier.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code" : "TAX"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:cnpj.value",
      "path" : "Organization.identifier.value",
      "constraint" : [{
        "key" : "mangara-org-cnpj-formato",
        "severity" : "error",
        "human" : "O CNPJ tem exatamente 14 dígitos, sem máscara.",
        "expression" : "matches('^[0-9]{14}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.identifier:dsei",
      "path" : "Organization.identifier",
      "sliceName" : "dsei",
      "comment" : "Código do DSEI, só dígitos. Obrigatório quando o subtipo é `DSEI`. `use = official` e `type = v2-0203#PRN`.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:dsei.type",
      "path" : "Organization.identifier.type",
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
      "id" : "Organization.identifier:dsei.value",
      "path" : "Organization.identifier.value",
      "constraint" : [{
        "key" : "mangara-org-codigo-numerico",
        "severity" : "error",
        "human" : "O código tem só dígitos.",
        "expression" : "matches('^[0-9]+$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.identifier:poloBase",
      "path" : "Organization.identifier",
      "sliceName" : "poloBase",
      "comment" : "Código do Polo Base, só dígitos. Obrigatório quando o subtipo é `PoloBase`. `use = official` e `type = v2-0203#PRN`.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:poloBase.type",
      "path" : "Organization.identifier.type",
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
      "id" : "Organization.identifier:poloBase.value",
      "path" : "Organization.identifier.value",
      "constraint" : [{
        "key" : "mangara-org-codigo-numerico",
        "severity" : "error",
        "human" : "O código tem só dígitos.",
        "expression" : "matches('^[0-9]+$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.active",
      "path" : "Organization.active",
      "comment" : "Sempre informado. A organização inativa continua no cadastro com `active = false`; sua Location fica com `status = inactive`. Quando duas organizações têm o mesmo CNES, permanece ativa a que confere com o CNES. Antes de inativar a outra, todas as referências a ela (`Encounter.serviceProvider`, `Location.managingOrganization`, `PractitionerRole.organization`, `Patient.managingOrganization`, `memberOf` e as demais) passam para a que permanece, e a referência por `identifier` leva o CNES da que permanece. A Location da inativada passa para a que permanece, se esta não tiver Location; senão, fica com `status = inactive` e as referências a ela passam para a Location da que permanece.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Organization.type",
      "path" : "Organization.type",
      "short" : "Tipo de estabelecimento (CNES)",
      "comment" : "O tipo de estabelecimento que consta no CNES: um código do ValueSet `BRTipoEstabelecimentoSaude`, com o `display` oficial (em maiúsculas e sem acento, como no ValueSet). DSEI e Polo Base sem CNES usam `72` (UNIDADE DE ATENCAO A SAUDE INDIGENA).",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRTipoEstabelecimentoSaude"
      }
    },
    {
      "id" : "Organization.name",
      "path" : "Organization.name",
      "short" : "Nome fantasia",
      "comment" : "O nome fantasia que consta no CNES.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.alias",
      "path" : "Organization.alias",
      "short" : "Razão social",
      "comment" : "A razão social que consta no CNES (ou, na falta dela, a da mantenedora). Obrigatória (BR Core). O Polo Base sem razão social própria repete o nome.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.telecom",
      "path" : "Organization.telecom",
      "comment" : "`use = work`. Telefone e e-mail do CNES. Telefone só com dígitos, com DDD (10 ou 11 dígitos). A regra é um aviso, não um erro: as cargas trouxeram telefones incompletos (sem DDD ou com dígitos a menos), que se corrigem pelo CNES.",
      "constraint" : [{
        "key" : "mangara-telefone",
        "severity" : "warning",
        "human" : "O telefone tem só dígitos, com DDD (10 ou 11 dígitos).",
        "expression" : "system = 'phone' implies value.matches('^[0-9]{10,11}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Organization.address",
      "path" : "Organization.address",
      "comment" : "Endereço físico do estabelecimento, como consta no CNES: `use = work` e `type = physical`. É o mesmo endereço da Location.",
      "mustSupport" : true
    },
    {
      "id" : "Organization.address.extension:municipio",
      "path" : "Organization.address.extension",
      "sliceName" : "municipio",
      "mustSupport" : true
    },
    {
      "id" : "Organization.address.city",
      "path" : "Organization.address.city",
      "comment" : "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`.",
      "constraint" : [{
        "key" : "mangara-end-cidade-nome",
        "severity" : "error",
        "human" : "O município é informado pelo nome, não pelo código IBGE.",
        "expression" : "matches('^[0-9]+$').not()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Organization.address.state",
      "path" : "Organization.address.state",
      "comment" : "Sigla da UF com 2 letras maiúsculas (ex.: AM).",
      "constraint" : [{
        "key" : "mangara-end-uf",
        "severity" : "error",
        "human" : "A UF é a sigla com 2 letras maiúsculas.",
        "expression" : "matches('^[A-Z]{2}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Organization.address.postalCode",
      "path" : "Organization.address.postalCode",
      "constraint" : [{
        "key" : "mangara-end-cep",
        "severity" : "error",
        "human" : "O CEP tem exatamente 8 dígitos, sem máscara.",
        "expression" : "matches('^[0-9]{8}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.address.country",
      "path" : "Organization.address.country",
      "comment" : "Código ISO 3166 do país. Usar `BR`.",
      "constraint" : [{
        "key" : "mangara-end-pais",
        "severity" : "error",
        "human" : "O país é o código ISO 3166 (2 ou 3 letras maiúsculas).",
        "expression" : "matches('^[A-Z]{2,3}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
      }]
    },
    {
      "id" : "Organization.partOf",
      "path" : "Organization.partOf",
      "comment" : "Não usado. O vínculo do Polo Base com o DSEI é a extensão `memberOf`.",
      "max" : "0"
    },
    {
      "id" : "Organization.contact",
      "path" : "Organization.contact",
      "short" : "Responsável administrativo",
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Organization.contact.purpose",
      "path" : "Organization.contact.purpose",
      "comment" : "`contactentity-type#ADMIN`, com `display = Administrative`.",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/contactentity-type",
          "code" : "ADMIN"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Organization.contact.name",
      "path" : "Organization.contact.name",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Organization.contact.name.text",
      "path" : "Organization.contact.name.text",
      "min" : 1,
      "mustSupport" : true
    }]
  }
}

```
