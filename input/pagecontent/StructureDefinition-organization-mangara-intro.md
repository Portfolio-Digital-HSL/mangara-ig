### Escopo

Este perfil define como um estabelecimento de saúde do Mangará Digital é representado em FHIR. Ele especializa o BR Core Organization 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization`). Vale para os estabelecimentos com CNES e para as unidades de gestão da saúde indígena: o Distrito Sanitário Especial Indígena (DSEI) e o Polo Base.

Cada organização tem exatamente uma [Location](StructureDefinition-location-mangara.html), que é o seu local físico.

### Fonte dos dados

O cadastro segue o CNES. Nome fantasia, razão social, tipo de estabelecimento, CNPJ, endereço, telefone e e-mail são os que constam no CNES; a Location recebe do CNES as coordenadas (latitude e longitude), quando ele as tiver. O DSEI e o Polo Base sem CNES são cadastrados com os dados da gestão da saúde indígena.

Um CNES identifica uma única organização. Quando duas organizações têm o mesmo CNES, permanece ativa a que confere com o CNES. Antes de inativar a outra (`active = false`):

- todas as referências a ela passam para a que permanece: `Encounter.serviceProvider`, `Location.managingOrganization`, `PractitionerRole.organization`, `Patient.managingOrganization`, `memberOf` e as demais; a referência por `identifier` leva o CNES da que permanece;
- a sua Location passa para a que permanece, se esta não tiver Location; senão, fica com `status = inactive` e as referências a ela passam para a Location da que permanece.

### Regras

| Elemento | Regra |
|---|---|
| `identifier` | CNES obrigatório, com 7 dígitos (zeros à esquerda), `use = official` e `type = v2-0203#PRN`. Só o DSEI e o Polo Base podem não ter CNES: nesse caso são identificados pelo código próprio (invariante `mangara-org-identificador`). CNPJ opcional, com 14 dígitos e `type = v2-0203#TAX`. Cada identificador aparece uma vez, só com o system de `saude.gov.br`. Outros identificadores não são previstos: os do NamingSystem da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/...`), gravados por integrações antigas, não são usados (invariante `mangara-org-sem-rnds`, de aviso). |
| `active` | Obrigatório. A organização inativa fica com `active = false`. |
| `type` | Obrigatório: o tipo de estabelecimento do CNES, um código do ValueSet `BRTipoEstabelecimentoSaude` com o `display` oficial (em maiúsculas e sem acento). DSEI e Polo Base sem CNES usam `72` (UNIDADE DE ATENCAO A SAUDE INDIGENA). |
| `name` | Nome fantasia do CNES. |
| `alias` | Razão social do CNES (ou da mantenedora). Obrigatório (BR Core). O Polo Base sem razão social própria repete o nome. |
| `telecom` | `use = work`. Telefone só com dígitos e com DDD (10 ou 11 dígitos). Telefone e e-mail do CNES. A invariante `mangara-telefone` é um aviso: as cargas trouxeram telefones incompletos, que se corrigem pelo CNES. |
| `address` | Obrigatório (BR Core): o endereço do CNES, com `use = work` e `type = physical`. `state` com a sigla da UF, `city` com o nome do município (código IBGE na extensão `br-core-address-municipio`), `postalCode` com 8 dígitos e `country = BR`. |
| `contact` | No máximo um: o responsável administrativo, com `purpose = contactentity-type#ADMIN` (`display = Administrative`) e nome. |

### Saúde indígena

A rede da saúde indígena é uma hierarquia de três níveis: DSEI, Polo Base e unidade de saúde indígena.

| Nível | Subtipo (`br-core-organization-subtype`) | Identificador próprio | Vínculo |
|---|---|---|---|
| DSEI | `DSEI` | `https://saude.gov.br/fhir/sid/dsei` (obrigatório) | — |
| Polo Base | `PoloBase` | `https://saude.gov.br/fhir/sid/polo-base` (obrigatório) | extensão `br-core-organization-memberof` para o DSEI (exatamente uma) |
| Unidade indígena (UBSI, posto, CASAI) | sem subtipo | — | extensão `br-core-organization-memberof` para o Polo Base, uma por Polo Base; nunca direto para o DSEI |

O subtipo usa o ValueSet [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.html) (binding *required*), com os códigos `DSEI` e `PoloBase` do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento`. Todo vínculo da hierarquia usa a extensão `memberOf`: a unidade pertence ao Polo Base, e o Polo Base pertence ao DSEI. O `memberOf` do Polo Base aponta para uma organização com o identificador `dsei`, e o da unidade para uma com o identificador `polo-base`. As invariantes `mangara-org-dsei` e `mangara-org-polo-base` exigem o identificador próprio, o `memberOf` único no Polo Base e nenhum `memberOf` no DSEI. `partOf` não é usado.

### Conformidade com o BR Core

O BR Core 1.7.1 vincula o subtipo ao ValueSet `SubtipoEstabelecimento` (binding *preferred*), e nem esse ValueSet nem o CodeSystem de mesmo nome estão publicados no pacote de terminologia 1.1.0. Por isso, este perfil vincula o subtipo ao ValueSet próprio [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.html), que restringe os códigos a `DSEI` e `PoloBase`. Instâncias com subtipo acusam aviso de código não verificado até a publicação do CodeSystem nacional.
