Profile: PatientMangara
Parent: $BRCorePatient
Id: patient-mangara
Title: "Paciente Mangará"
Description: "Paciente atendido no Mangará Digital. Especializa o BR Core Patient: exige CPF ou CNS, sexo administrativo e nome em texto; registra a identidade de gênero com o CodeSystem nacional BRIdentidadeGenero; e prevê como contatos a mãe e os contatos de emergência."
* ^status = #draft
* ^experimental = false

// Identificadores: CPF ou CNS (br-core-pat-2 do BR Core). Os slices são do BR Core;
// aqui só se acrescenta o formato do valor.
* identifier 1..* MS
* identifier ^short = "CPF ou CNS (ao menos um)"
* identifier ^comment = "Ao menos um identificador, que deve ser o CPF ou o CNS (invariante `br-core-pat-2` do BR Core)."
* identifier[cpf] MS
* identifier[cpf].value obeys mangara-cpf-formato
* identifier[cns] MS
* identifier[cns].value obeys mangara-cns-formato

// Documentos de estrangeiro: fatias do BR Core, complementares ao CPF/CNS.
* identifier[registroEstrangeiro] MS
* identifier[registroEstrangeiro] ^short = "RNE/CRNM do estrangeiro (complementar ao CPF/CNS)"
* identifier[registroEstrangeiro] ^comment = "Registro Nacional de Estrangeiro ou Carteira de Registro Nacional Migratório, para estrangeiros com residência no Brasil. `system = https://saude.gov.br/fhir/sid/rne`, `use = official` e `type = v2-0203#RNE`. Não substitui o CPF ou o CNS, que continuam obrigatórios."
* identifier[passaporte] MS
* identifier[passaporte] ^short = "Passaporte do estrangeiro (complementar ao CPF/CNS)"
* identifier[passaporte] ^comment = "Número do passaporte, para estrangeiros sem RNE/CRNM. `system = http://hl7.org/fhir/sid/passport-BRA`, `use = official` e `type = v2-0203#PPN`, conforme o BR Core. Não substitui o CPF ou o CNS, que continuam obrigatórios."

// Sexo: obrigatório (já 1..1 no BR Core). Sexo ao nascer é opcional.
* gender MS
* extension[sexoNascimento] MS
* extension[raca] MS
* extension[povoIndigena] MS

// Identidade de gênero: extensão do BR Core (identidade-genero-br-ips), cuja URL na
// instância é http://hl7.org/fhir/StructureDefinition/patient-genderIdentity.
* extension[identidadeGenero] MS
* extension[identidadeGenero] ^short = "Identidade de gênero (CodeSystem nacional BRIdentidadeGenero)"
* extension[identidadeGenero] ^comment = "URL na instância: `http://hl7.org/fhir/StructureDefinition/patient-genderIdentity`. Código do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRIdentidadeGenero` (mulher-cisgenero, homem-cisgenero, mulher-transgenero, homem-transgenero, nao-binario, travesti, nao_declarar), com `display` e `text` iguais ao display oficial. Ver a nota de conformidade com o BR Core na página do perfil."
* obeys mangara-pat-identidade-genero

// Nome: só o texto é obrigatório. O nome social vai num segundo nome com use = usual.
* name 1..* MS
* name.text 1..1 MS
* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use"
* name ^slicing.rules = #open
* name ^slicing.description = "Nome civil e nome social"
* name contains nomeCivil 0..1 MS and nomeSocial 0..1 MS
* name[nomeCivil].use = #official
* name[nomeCivil] ^short = "Nome civil"
* name[nomeSocial].use = #usual
* name[nomeSocial] ^short = "Nome social"
* name[nomeSocial] ^comment = "Sempre `use = usual`. Não usar `nickname`."

// Ativo: ausência de active é tratada como ativo.
* active MS
* active ^comment = "A ausência de `active` indica paciente ativo. `active = false` é usado apenas em cadastros desativados por duplicidade, sempre com `link` do tipo `replaced-by` apontando para o cadastro que permanece."

* birthDate MS

// Vigência do contato e do endereço: nada é sobrescrito nem removido; a entrada
// alterada ou apagada é encerrada em period.end e o novo valor entra com
// period.start. Vigente é a entrada sem period.end.
* telecom MS
* telecom ^comment = "Telefone e e-mail com vigência em `period`. A entrada nasce com `period.start` (data do cadastro). Ao ser alterada ou apagada, não é sobrescrita nem removida: recebe `period.end` (data da atualização), e o novo valor entra numa nova entrada com `period.start` nesse mesmo instante. Vigente é a entrada sem `period.end`, e é a única exibida pelo Mangará Digital. As vigentes vêm antes das encerradas."
* telecom.period MS
* telecom.period ^short = "Vigência: início = cadastro; fim = atualização"

// Endereço: como sugere o BR Core — UF na sigla, município por nome em city e,
// opcionalmente, o código IBGE na extensão br-core-address-municipio.
* address MS
* address ^comment = "Endereço com vigência em `period`, como o `telecom`: o vigente (sem `period.end`) vem primeiro; qualquer mudança encerra o vigente com `period.end` (data da atualização) e grava um novo endereço completo com `period.start`."
* address.period MS
* address.period ^short = "Vigência: início = cadastro; fim = atualização"
* address.extension[municipio] MS
* address.city ^comment = "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`."
* address.city obeys mangara-end-cidade-nome
* address.state ^comment = "Sigla da UF com 2 letras maiúsculas (ex.: SP)."
* address.state obeys mangara-end-uf
* address.postalCode obeys mangara-end-cep
* address.country ^comment = "Código ISO 3166 do país. Usar `BR`."
* address.country obeys mangara-end-pais

// Contato: a mãe (no máximo uma) e os contatos de emergência (vários).
// Um contato de emergência pode ser a própria mãe: por isso a separação é feita
// por invariante (presença de v2-0131#C), não por fatias de `relationship`.
* contact 0..* MS
* contact ^short = "Mãe do paciente e contatos de emergência"
* contact ^comment = "Dois tipos de contato. **Mãe:** `relationship = v3-RoleCode#MTH`, sem `v2-0131#C`, no máximo uma; também registrada como `RelatedPerson` com `relationship = v3-RoleCode#MTH`. **Contato de emergência:** um `relationship` com `v2-0131#C` e, opcionalmente, um segundo `relationship` com o parentesco em `v3-RoleCode`; nome e telefone obrigatórios. O responsável legal não é registrado aqui: é um `RelatedPerson` com `relationship = v3-RoleCode#GUARD` e o parentesco."
* contact obeys mangara-pat-contato-tipo and mangara-pat-contato-emergencia-telefone
* obeys mangara-pat-mae-unica
* contact.relationship 1..* MS
* contact.relationship ^comment = "Mãe: `v3-RoleCode#MTH`. Contato de emergência: `v2-0131#C` e, se informado, o parentesco em `v3-RoleCode` num segundo `relationship`."
* contact.name 1..1 MS
* contact.telecom MS

* managingOrganization MS
* link MS

Invariant: mangara-pat-identidade-genero
Description: "A identidade de gênero usa o CodeSystem nacional BRIdentidadeGenero."
Expression: "extension.where(url = 'http://hl7.org/fhir/StructureDefinition/patient-genderIdentity').all(value.ofType(CodeableConcept).coding.all(system = 'https://terminologia.saude.gov.br/fhir/CodeSystem/BRIdentidadeGenero'))"
Severity: #error

Invariant: mangara-pat-contato-tipo
Description: "Todo contato é a mãe (v3-RoleCode#MTH) ou um contato de emergência (v2-0131#C)."
Expression: "relationship.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0131' and code = 'C').exists() or relationship.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v3-RoleCode' and code = 'MTH').exists()"
Severity: #error

Invariant: mangara-pat-contato-emergencia-telefone
Description: "O contato de emergência tem ao menos um telefone."
Expression: "relationship.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0131' and code = 'C').exists() implies telecom.where(system = 'phone' and value.exists()).exists()"
Severity: #error

Invariant: mangara-pat-mae-unica
Description: "No máximo um contato é a mãe (MTH sem v2-0131#C)."
Expression: "contact.where(relationship.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0131' and code = 'C').exists().not()).count() <= 1"
Severity: #error
