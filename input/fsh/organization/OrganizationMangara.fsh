Profile: OrganizationMangara
Parent: $BRCoreOrganization
Id: organization-mangara
Title: "Organização Mangará"
Description: "Estabelecimento de saúde ou unidade de gestão da saúde indígena (DSEI e Polo Base) no Mangará Digital. Especializa o BR Core Organization: exige o CNES (ou, no DSEI e no Polo Base, o código próprio), o tipo de estabelecimento e a situação, e define os vínculos da saúde indígena."
* ^status = #draft
* ^experimental = false

// Identificadores: os slices são do BR Core; aqui se acrescentam o tipo e o formato.
* obeys mangara-org-identificador and mangara-org-sem-rnds
* identifier MS
* identifier ^short = "CNES (ou código do DSEI / Polo Base)"
* identifier ^comment = "Todo estabelecimento tem o CNES. DSEI e Polo Base sem CNES são identificados pelo código próprio (`dsei` ou `polo-base`). Outros identificadores não são previstos. Cada identificador aparece uma vez, só com o system de `saude.gov.br`: os do NamingSystem da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/cnes` e `.../cnpj`), gravados por integrações antigas, não são usados (invariante `mangara-org-sem-rnds`, de aviso). Um CNES identifica uma única organização."
* identifier[cnes] MS
* identifier[cnes].type 1..1 MS
* identifier[cnes].value obeys mangara-cnes-formato
* identifier[cnes] ^comment = "7 dígitos, sem máscara e com zeros à esquerda. `use = official` e `type = v2-0203#PRN`."
* identifier[cpf] 0..0
* identifier[cnpj] MS
* identifier[cnpj].type 1..1 MS
* identifier[cnpj].type = $v2-0203#TAX
* identifier[cnpj].value obeys mangara-org-cnpj-formato
* identifier[cnpj] ^comment = "14 dígitos, sem máscara. `use = official` e `type = v2-0203#TAX`. Opcional; quando informado, é o CNPJ que consta no CNES."
* identifier[dsei] MS
* identifier[dsei].type 1..1 MS
* identifier[dsei].type = $v2-0203#PRN
* identifier[dsei].value obeys mangara-org-codigo-numerico
* identifier[dsei] ^comment = "Código do DSEI, só dígitos. Obrigatório quando o subtipo é `DSEI`. `use = official` e `type = v2-0203#PRN`."
* identifier[poloBase] MS
* identifier[poloBase].type 1..1 MS
* identifier[poloBase].type = $v2-0203#PRN
* identifier[poloBase].value obeys mangara-org-codigo-numerico
* identifier[poloBase] ^comment = "Código do Polo Base, só dígitos. Obrigatório quando o subtipo é `PoloBase`. `use = official` e `type = v2-0203#PRN`."

* active 1..1 MS
* active ^comment = "Sempre informado. A organização inativa continua no cadastro com `active = false`; sua Location fica com `status = inactive`. Quando duas organizações têm o mesmo CNES, permanece ativa a que confere com o CNES. Antes de inativar a outra, todas as referências a ela (`Encounter.serviceProvider`, `Location.managingOrganization`, `PractitionerRole.organization`, `Patient.managingOrganization`, `memberOf` e as demais) passam para a que permanece, e a referência por `identifier` leva o CNES da que permanece. A Location da inativada passa para a que permanece, se esta não tiver Location; senão, fica com `status = inactive` e as referências a ela passam para a Location da que permanece."

* type 1..1 MS
* type from $BRTipoEstabelecimentoSaude (required)
* type ^short = "Tipo de estabelecimento (CNES)"
* type ^comment = "O tipo de estabelecimento que consta no CNES: um código do ValueSet `BRTipoEstabelecimentoSaude`, com o `display` oficial (em maiúsculas e sem acento, como no ValueSet). DSEI e Polo Base sem CNES usam `72` (UNIDADE DE ATENCAO A SAUDE INDIGENA)."

* name MS
* name ^short = "Nome fantasia"
* name ^comment = "O nome fantasia que consta no CNES."
* alias MS
* alias ^short = "Razão social"
* alias ^comment = "A razão social que consta no CNES (ou, na falta dela, a da mantenedora). Obrigatória (BR Core). O Polo Base sem razão social própria repete o nome."

// Saúde indígena: subtipo e vínculos.
* extension[subType] MS
* extension[subType] ^short = "Subtipo: DSEI ou PoloBase"
* extension[subType].value[x] from SubtipoEstabelecimentoMangara (required)
* extension[subType] ^comment = "Só para o Distrito Sanitário Especial Indígena (`DSEI`) e o Polo-base (`PoloBase`), do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento`. Os demais estabelecimentos não têm subtipo."
* obeys mangara-org-dsei and mangara-org-polo-base
* partOf 0..0
* partOf ^comment = "Não usado. O vínculo do Polo Base com o DSEI é a extensão `memberOf`."
* extension[memberOf] MS
* extension[memberOf] ^short = "DSEI do Polo Base; Polo Base da unidade indígena"
* extension[memberOf] ^comment = "Hierarquia da saúde indígena: a unidade (UBSI, posto, CASAI) pertence a um Polo Base, e o Polo Base pertence a um DSEI. No Polo Base, exatamente uma, para a organização do DSEI (que tem o identificador `dsei`). Na unidade de saúde indígena, uma por Polo Base a que ela está vinculada, sempre para uma organização com o identificador `polo-base`; a unidade não aponta direto para o DSEI. Não é usada no DSEI."

* telecom MS
* telecom obeys mangara-telefone
* telecom ^comment = "`use = work`. Telefone e e-mail do CNES. Telefone só com dígitos, com DDD (10 ou 11 dígitos). A regra é um aviso, não um erro: as cargas trouxeram telefones incompletos (sem DDD ou com dígitos a menos), que se corrigem pelo CNES."

// Endereço: como no Patient — UF na sigla, município pelo nome, código IBGE na extensão.
* address MS
* address ^comment = "Endereço físico do estabelecimento, como consta no CNES: `use = work` e `type = physical`. É o mesmo endereço da Location."
* address.extension[municipio] MS
* address.city MS
* address.city ^comment = "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`."
* address.city obeys mangara-end-cidade-nome
* address.state MS
* address.state ^comment = "Sigla da UF com 2 letras maiúsculas (ex.: AM)."
* address.state obeys mangara-end-uf
* address.postalCode obeys mangara-end-cep
* address.country ^comment = "Código ISO 3166 do país. Usar `BR`."
* address.country obeys mangara-end-pais

// Contato: o responsável administrativo (diretor) da unidade.
* contact 0..1 MS
* contact ^short = "Responsável administrativo"
* contact.purpose 1..1 MS
* contact.purpose = $contactentity-type#ADMIN
* contact.purpose ^comment = "`contactentity-type#ADMIN`, com `display = Administrative`."
* contact.name 1..1 MS
* contact.name.text 1..1 MS

Invariant: mangara-org-identificador
Description: "O estabelecimento tem CNES. Só o DSEI e o Polo Base podem não ter CNES."
Expression: "identifier.where(system = 'https://saude.gov.br/fhir/sid/cnes').exists() or extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype').value.ofType(CodeableConcept).coding.where(code = 'DSEI' or code = 'PoloBase').exists()"
Severity: #error

Invariant: mangara-org-sem-rnds
Description: "Os identificadores usam os systems de saude.gov.br, não os do NamingSystem da RNDS."
Expression: "identifier.where(system.startsWith('http://rnds.saude.gov.br/')).empty()"
Severity: #warning

Invariant: mangara-org-dsei
Description: "O DSEI tem o identificador dsei e não tem memberOf."
Expression: "extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype').value.ofType(CodeableConcept).coding.where(code = 'DSEI').exists() implies (identifier.where(system = 'https://saude.gov.br/fhir/sid/dsei').exists() and extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-memberof').empty())"
Severity: #error

Invariant: mangara-org-polo-base
Description: "O Polo Base tem o identificador polo-base e exatamente um memberOf, para o DSEI."
Expression: "extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-subtype').value.ofType(CodeableConcept).coding.where(code = 'PoloBase').exists() implies (identifier.where(system = 'https://saude.gov.br/fhir/sid/polo-base').exists() and extension.where(url = 'https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-organization-memberof').count() = 1)"
Severity: #error

Invariant: mangara-org-cnpj-formato
Description: "O CNPJ tem exatamente 14 dígitos, sem máscara."
Expression: "matches('^[0-9]{14}$')"
Severity: #error

Invariant: mangara-org-codigo-numerico
Description: "O código tem só dígitos."
Expression: "matches('^[0-9]+$')"
Severity: #error

ValueSet: SubtipoEstabelecimentoMangara
Id: subtipo-estabelecimento-mangara
Title: "Subtipo de Estabelecimento Mangará"
Description: "Subtipos de estabelecimento usados no Mangará Digital: o Distrito Sanitário Especial Indígena e o Polo-base, do CodeSystem nacional SubtipoEstabelecimento."
* ^status = #draft
* ^experimental = false
* https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento#DSEI "Distrito Sanitário Especial Indígena"
* https://terminologia.saude.gov.br/fhir/CodeSystem/SubtipoEstabelecimento#PoloBase "Polo-base Saúde Indígena"
