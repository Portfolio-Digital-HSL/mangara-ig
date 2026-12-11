# Local Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Local Mangará**

## Resource Profile: Local Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:LocationMangara |

 
Local físico de um estabelecimento de saúde do Mangará Digital. Especializa o BR Core Location: cada Organização Mangará tem exatamente uma Location, que repete o nome, o CNES, o endereço e a situação da organização. 

### Escopo

Este perfil define o local físico de um estabelecimento de saúde do Mangará Digital. Ele especializa o BR Core Location 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-location`).

Cada [Organização Mangará](StructureDefinition-organization-mangara.md) tem exatamente uma Location, criada e atualizada junto com ela. A Location repete o nome, o identificador, o endereço e a situação da organização.

### Regras

| | |
| :--- | :--- |
| `managingOrganization` | Obrigatório: a organização de que esta Location é o local. Uma Location por organização; a organização que ainda não tem Location ganha uma, com o nome, o endereço e as coordenadas do CNES. |
| `identifier` | Exatamente um: o CNES da organização, com`use = official`e`type = v2-0203#PRN`. Para DSEI ou Polo Base sem CNES, o código próprio da organização (`dsei`ou`polo-base`), com o mesmo`use`e`type`(invariante`mangara-loc-identificador`). |
| `status` | Espelha`Organization.active`:`active`ou`inactive`. |
| `name` | O mesmo`name`da organização. |
| `mode` | Sempre`instance`. |
| `physicalType` | Sempre`location-physical-type#bu`(Building). |
| `type` | Opcional. Só códigos do ValueSet`BRServicoEspecializado`, por exemplo`152`(Atenção à saúde de populações indígenas) no DSEI e no Polo Base. Procedimentos (SIGTAP) não são registrados em`Location.type`. |
| `address` | Obrigatório: o mesmo endereço da organização, com as mesmas regras de formato (sigla da UF, município pelo nome, CEP com 8 dígitos,`country = BR`). |
| `position` | Opcional: latitude e longitude (WGS84) do CNES, gravadas sempre que o CNES as tiver. |

**Usages:**

* Refer to this Profile: [Atendimento Mangará](StructureDefinition-encounter-mangara.md), [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.md), [Vínculo do Profissional Mangará](StructureDefinition-practitioner-role-mangara.md) and [Agenda Mangará](StructureDefinition-schedule-mangara.md)
* Examples for this Profile: [DSEI RIO VERDE](Location-local-dsei.md), [POLO BASE SAO JERONIMO](Location-local-polo-base.md), [UBS CENTRO](Location-local-ubs.md) and [UBSI ALDEIA BOA ESPERANCA](Location-local-ubsi.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.mangaradigital.fhir.mangara|current/StructureDefinition/StructureDefinition-location-mangara.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-location-mangara.csv), [Excel](StructureDefinition-location-mangara.xlsx), [Schematron](StructureDefinition-location-mangara.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "location-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara",
  "version" : "0.1.0",
  "name" : "LocationMangara",
  "title" : "Local Mangará",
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
  "description" : "Local físico de um estabelecimento de saúde do Mangará Digital. Especializa o BR Core Location: cada Organização Mangará tem exatamente uma Location, que repete o nome, o CNES, o endereço e a situação da organização.",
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
  "type" : "Location",
  "baseDefinition" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-location",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Location",
      "path" : "Location",
      "constraint" : [{
        "key" : "mangara-loc-identificador",
        "severity" : "error",
        "human" : "O identificador é o CNES (7 dígitos) ou, sem CNES, o código do DSEI ou do Polo Base.",
        "expression" : "identifier.where(system = 'https://saude.gov.br/fhir/sid/cnes').all(value.matches('^[0-9]{7}$')) and identifier.all(system = 'https://saude.gov.br/fhir/sid/cnes' or system = 'https://saude.gov.br/fhir/sid/dsei' or system = 'https://saude.gov.br/fhir/sid/polo-base')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
      }]
    },
    {
      "id" : "Location.identifier",
      "path" : "Location.identifier",
      "short" : "CNES do estabelecimento",
      "comment" : "O mesmo CNES da organização em `managingOrganization`. Para DSEI e Polo Base sem CNES, usa-se o identificador próprio da organização (`dsei` ou `polo-base`).",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Location.identifier.use",
      "path" : "Location.identifier.use",
      "min" : 1,
      "patternCode" : "official",
      "mustSupport" : true
    },
    {
      "id" : "Location.identifier.type",
      "path" : "Location.identifier.type",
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
      "id" : "Location.identifier.system",
      "path" : "Location.identifier.system",
      "comment" : "`https://saude.gov.br/fhir/sid/cnes`, ou `https://saude.gov.br/fhir/sid/dsei` / `https://saude.gov.br/fhir/sid/polo-base` quando a organização não tem CNES.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Location.identifier.value",
      "path" : "Location.identifier.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Location.status",
      "path" : "Location.status",
      "comment" : "Espelha `Organization.active`: `active` para organização ativa e `inactive` para organização inativa.",
      "mustSupport" : true
    },
    {
      "id" : "Location.name",
      "path" : "Location.name",
      "comment" : "O mesmo `name` da organização.",
      "mustSupport" : true
    },
    {
      "id" : "Location.alias",
      "path" : "Location.alias",
      "mustSupport" : true
    },
    {
      "id" : "Location.mode",
      "path" : "Location.mode",
      "min" : 1,
      "patternCode" : "instance",
      "mustSupport" : true
    },
    {
      "id" : "Location.type",
      "path" : "Location.type",
      "short" : "Serviço especializado oferecido",
      "comment" : "Opcional. Só códigos do ValueSet `BRServicoEspecializado` (ex.: `152`, Atenção à saúde de populações indígenas). Procedimentos (SIGTAP) não são registrados aqui.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://terminologia.saude.gov.br/fhir/ValueSet/BRServicoEspecializado"
      }
    },
    {
      "id" : "Location.telecom",
      "path" : "Location.telecom",
      "mustSupport" : true
    },
    {
      "id" : "Location.address",
      "path" : "Location.address",
      "comment" : "O mesmo endereço da organização: `use = work` e `type = physical`.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Location.address.city",
      "path" : "Location.address.city",
      "comment" : "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`.",
      "constraint" : [{
        "key" : "mangara-end-cidade-nome",
        "severity" : "error",
        "human" : "O município é informado pelo nome, não pelo código IBGE.",
        "expression" : "matches('^[0-9]+$').not()",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Location.address.state",
      "path" : "Location.address.state",
      "comment" : "Sigla da UF com 2 letras maiúsculas (ex.: AM).",
      "constraint" : [{
        "key" : "mangara-end-uf",
        "severity" : "error",
        "human" : "A UF é a sigla com 2 letras maiúsculas.",
        "expression" : "matches('^[A-Z]{2}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Location.address.postalCode",
      "path" : "Location.address.postalCode",
      "constraint" : [{
        "key" : "mangara-end-cep",
        "severity" : "error",
        "human" : "O CEP tem exatamente 8 dígitos, sem máscara.",
        "expression" : "matches('^[0-9]{8}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
      }]
    },
    {
      "id" : "Location.address.country",
      "path" : "Location.address.country",
      "comment" : "Código ISO 3166 do país. Usar `BR`.",
      "constraint" : [{
        "key" : "mangara-end-pais",
        "severity" : "error",
        "human" : "O país é o código ISO 3166 (2 ou 3 letras maiúsculas).",
        "expression" : "matches('^[A-Z]{2,3}$')",
        "source" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
      }]
    },
    {
      "id" : "Location.physicalType",
      "path" : "Location.physicalType",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/location-physical-type",
          "code" : "bu",
          "display" : "Building"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Location.position",
      "path" : "Location.position",
      "comment" : "Latitude e longitude do estabelecimento (WGS84), como constam no CNES. Opcional: gravado sempre que o CNES tiver as coordenadas.",
      "mustSupport" : true
    },
    {
      "id" : "Location.managingOrganization",
      "path" : "Location.managingOrganization",
      "short" : "Organização do local",
      "comment" : "A organização de que esta Location é o local físico. Cada organização tem uma única Location; a organização que ainda não tem Location ganha uma, com o nome, o endereço e as coordenadas do CNES.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"]
      }],
      "mustSupport" : true
    }]
  }
}

```
