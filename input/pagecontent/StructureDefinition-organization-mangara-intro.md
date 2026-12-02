### Escopo

Este perfil define como um estabelecimento de saúde do Mangará Digital é representado em FHIR. Ele especializa o BR Core Organization 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization`). Vale para os estabelecimentos com CNES e para as unidades de gestão da saúde indígena: o Distrito Sanitário Especial Indígena (DSEI) e o Polo Base.

Cada organização tem exatamente uma [Location](StructureDefinition-location-mangara.html), que é o seu local físico.

### Regras

| Elemento | Regra |
|---|---|
| `identifier` | CNES obrigatório, com 7 dígitos (zeros à esquerda), `use = official` e `type = v2-0203#PRN`. Só o DSEI e o Polo Base podem não ter CNES: nesse caso são identificados pelo código próprio (invariante `mangara-org-identificador`). CNPJ opcional, com 14 dígitos e `type = v2-0203#TAX`. Outros identificadores não são previstos: os do NamingSystem da RNDS, gravados por integrações antigas, são mantidos ao lado dos de `saude.gov.br`, mas não devem ser criados. |
| `active` | Obrigatório. A organização inativa fica com `active = false`. |
| `type` | Obrigatório: um código do ValueSet `BRTipoEstabelecimentoSaude` com o `display` oficial. DSEI, Polo Base e unidades indígenas usam `72` (Unidade de Atenção à Saúde Indígena). |
| `name` | Nome fantasia. |
| `alias` | Razão social. Obrigatório (BR Core). |
| `telecom` | `use = work`. Telefone só com dígitos e com DDD (10 ou 11 dígitos). A invariante `mangara-telefone` é um aviso: as cargas trouxeram telefones incompletos do CNES, que não têm correção automática. |
| `address` | Obrigatório (BR Core), com `use = work` e `type = physical`. `state` com a sigla da UF, `city` com o nome do município (código IBGE na extensão `br-core-address-municipio`), `postalCode` com 8 dígitos e `country = BR`. |
| `contact` | No máximo um: o responsável administrativo, com `purpose = contactentity-type#ADMIN` e nome. |

### Saúde indígena

A rede da saúde indígena é uma hierarquia de três níveis: DSEI, Polo Base e unidade de saúde indígena.

| Nível | Subtipo (`br-core-organization-subtype`) | Identificador próprio | Vínculo |
|---|---|---|---|
| DSEI | `DSEI` | `https://saude.gov.br/fhir/sid/dsei` (obrigatório) | — |
| Polo Base | `PoloBase` | `https://saude.gov.br/fhir/sid/polo-base` (obrigatório) | `partOf` para o DSEI (obrigatório) |
| Unidade indígena (UBSI, posto, CASAI) | sem subtipo | — | extensão `br-core-organization-memberof` para o Polo Base, uma por Polo Base |

O subtipo usa o ValueSet [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.html) (binding *required*), com os códigos `DSEI` e `PoloBase` do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento`. As invariantes `mangara-org-dsei` e `mangara-org-polo-base` exigem o identificador próprio e, no Polo Base, o `partOf`. Os demais estabelecimentos não têm subtipo nem `partOf`.

### Conformidade com o BR Core

O BR Core 1.7.1 vincula o subtipo ao ValueSet `SubtipoEstabelecimento` (binding *preferred*), e nem esse ValueSet nem o CodeSystem de mesmo nome estão publicados no pacote de terminologia 1.1.0. Por isso, este perfil vincula o subtipo ao ValueSet próprio [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.html), que restringe os códigos a `DSEI` e `PoloBase`. Instâncias com subtipo acusam aviso de código não verificado até a publicação do CodeSystem nacional.
