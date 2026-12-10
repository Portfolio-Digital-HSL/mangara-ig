Profile: PractitionerMangara
Parent: $BRCorePractitioner
Id: practitioner-mangara
Title: "Profissional Mangará"
Description: "Profissional de saúde ou de gestão que atua no Mangará Digital. Especializa o BR Core Practitioner: exige o CPF, o sexo, um telefone e um e-mail, define o formato do CNS, do registro no conselho profissional e da ocupação (CBO) e prevê o nome social."
* ^status = #draft
* ^experimental = false

// Identificadores: os slices são do BR Core (discriminados pelo system).
// Aqui se acrescentam a obrigatoriedade do CPF e o formato dos valores.
* identifier MS
* identifier ^short = "CPF (obrigatório), CNS e registro no conselho profissional"
* identifier ^comment = "O CPF é obrigatório. O CNS e o registro no conselho são opcionais. Todo identificador tem `use = official` e o `type` da fatia do BR Core. Outros identificadores não são previstos: o CPF com o system da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/cpf`) e o CNS com `https://saude.gov.br/sid/cns` não devem ser gravados. No registro no conselho, o `system` sempre traz a UF (ou a região) do registro, e o `value` é só o número de inscrição, com dígitos: sem máscara nem pontos, sem o código do conselho antes de uma barra (em `06/12345`, o número é `12345`) e sem sufixo de categoria (`12345-F` grava `12345`)."
* identifier[cpf] 1..1 MS
* identifier[cpf].value obeys mangara-cpf-formato
* identifier[cpf] ^comment = "11 dígitos, sem máscara, com dígitos verificadores válidos. `use = official` e `type = v2-0203#TAX`."
* identifier[cns] MS
* identifier[cns].value obeys mangara-cns-formato
* identifier[cns] ^comment = "15 dígitos, sem máscara (sem os espaços da exibição). `use = official` e `type = v2-0203#HC`."

// Conselho profissional: system = conselho + UF (ou região) do CodeSystem BRConselhoProfissional.
* obeys mangara-pra-conselho-system and mangara-pra-conselho-numero
* identifier[identificadorMedico] MS
* identifier[identificadorMedico] ^short = "Registro no CRM"
* identifier[identificadorMedico] ^comment = "`system` = `https://saude.gov.br/fhir/sid/crm-{uf}` (ex.: `crm-ba`), sempre com a UF do registro, `use = official`, `type = v2-0203#MD` e o número só com dígitos."
* identifier[identificadorEnfermeiro] MS
* identifier[identificadorEnfermeiro] ^short = "Registro no COREN"
* identifier[identificadorEnfermeiro] ^comment = "`system` = `https://saude.gov.br/fhir/sid/coren-{uf}`, `use = official`, `type = v2-0203#RN` e o número só com dígitos."
* identifier[identificadorOdontologo] MS
* identifier[identificadorOdontologo] ^short = "Registro no CRO"
* identifier[identificadorOdontologo] ^comment = "`system` = `https://saude.gov.br/fhir/sid/cro-{uf}`, `use = official`, `type = v2-0203#DDS` e o número só com dígitos."
* identifier[identificadorFarmaceutico] MS
* identifier[identificadorFarmaceutico] ^short = "Registro no CRF"
* identifier[identificadorFarmaceutico] ^comment = "`system` = `https://saude.gov.br/fhir/sid/crf-{uf}`, `use = official`, `type = v2-0203#RPH` e o número só com dígitos."
* identifier[identificadorOutrosProfissionais] MS
* identifier[identificadorOutrosProfissionais] ^short = "Registro em outro conselho (CRP, CRESS, CREFITO, CRN, CREFONO)"
* identifier[identificadorOutrosProfissionais] ^comment = "`system` do ValueSet `BROutrosProfissionais`. Alguns conselhos são regionais e o system nomeia a região, não a UF (ex.: `crn-pe-al-pb-rn`, `crefito-ro-ac`, `crp-am-rr`). `use = official`, `type = v2-0203#RI` e o número só com dígitos."

* active MS
* active ^comment = "Sempre informado (BR Core). O profissional inativo fica com `active = false` e perde o acesso ao portal."

// Nome: só o texto é obrigatório. O nome social vai num segundo nome com use = usual.
* name 1..* MS
* name.text 1..1 MS
* name.given MS
* name.family MS
* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use"
* name ^slicing.rules = #open
* name ^slicing.description = "Nome civil e nome social"
* name contains nomeCivil 1..1 MS and nomeSocial 0..1 MS
* name[nomeCivil].use 1..1
* name[nomeCivil].use = #official
* name[nomeCivil] ^short = "Nome civil"
* name[nomeCivil] ^comment = "`text` com o nome completo. Quando informados, `given` tem os prenomes e `family` o último sobrenome."
* name[nomeSocial].use 1..1
* name[nomeSocial].use = #usual
* name[nomeSocial] ^short = "Nome social"
* name[nomeSocial] ^comment = "Sempre `use = usual`. Não usar `nickname`."

// Contato: telefone e e-mail obrigatórios.
* telecom 2..* MS
* telecom obeys mangara-telefone
* telecom ^comment = "`use = work`. Ao menos um telefone e um e-mail; o telefone só com dígitos e com DDD (10 ou 11 dígitos)."
* telecom ^slicing.discriminator.type = #value
* telecom ^slicing.discriminator.path = "system"
* telecom ^slicing.rules = #open
* telecom ^slicing.description = "Telefone e e-mail"
* telecom contains telefone 1..* MS and email 1..* MS
* telecom[telefone].system 1..1
* telecom[telefone].system = #phone
* telecom[telefone].value 1..1 MS
* telecom[telefone] ^short = "Telefone (obrigatório)"
* telecom[email].system 1..1
* telecom[email].system = #email
* telecom[email].value 1..1 MS
* telecom[email] ^short = "E-mail (obrigatório)"

* gender 1..1 MS
* gender ^comment = "Obrigatório. Quando o profissional não informa, o sexo pode ser obtido no CADSUS pelo CPF."
* birthDate MS

// Endereço: como nos demais perfis — UF na sigla, município pelo nome.
* address MS
* address ^comment = "Endereço profissional, `use = work`. Opcional."
* address.extension[municipio] MS
* address.city ^comment = "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`."
* address.city obeys mangara-end-cidade-nome
* address.state ^comment = "Sigla da UF com 2 letras maiúsculas (ex.: BA)."
* address.state obeys mangara-end-uf
* address.postalCode obeys mangara-end-cep
* address.country ^comment = "Código ISO 3166 do país. Usar `BR`."
* address.country obeys mangara-end-pais

// Ocupação: o CBO em qualification. O conselho não vai aqui: fica em identifier.
* qualification 0..1 MS
* qualification ^short = "Ocupação principal (CBO)"
* qualification ^comment = "Opcional; quando informada, é uma só (o BR Core admite no máximo uma), com a ocupação principal do profissional. A ocupação exercida em cada estabelecimento é obrigatória no vínculo (`PractitionerRole.code`). O registro no conselho fica em `identifier`, não em `qualification`."
* qualification.code 1..1 MS
* qualification.code.coding 1..1 MS
* qualification.code.coding.system 1..1 MS
* qualification.code.coding.system = "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO" (exactly)
* qualification.code.coding.code 1..1 MS
* qualification.code.coding.display MS
* qualification.code.coding ^comment = "Código CBO com 6 dígitos e o `display` oficial da CBO."
* qualification.code.coding.code obeys mangara-cbo-formato

* communication MS
* communication ^comment = "Idioma de atendimento: `urn:ietf:bcp:47#pt-BR`."

Invariant: mangara-pra-conselho-system
Description: "O registro no conselho usa o system do CodeSystem BRConselhoProfissional: conselho e UF (ou região), sempre com a UF."
Expression: "identifier.where(system.startsWith('https://saude.gov.br/fhir/sid/') and system != 'https://saude.gov.br/fhir/sid/cpf' and system != 'https://saude.gov.br/fhir/sid/cns').all(system.matches('^https://saude\\\\.gov\\\\.br/fhir/sid/(crm|crf|cro|coren|cress|crp|crefito|crn|crefono)(-[a-z]{2})+$'))"
Severity: #error

Invariant: mangara-pra-conselho-numero
Description: "O número do registro no conselho tem só dígitos: sem máscara, sem o código do conselho antes de uma barra e sem sufixo de categoria."
Expression: "identifier.where(system.startsWith('https://saude.gov.br/fhir/sid/') and system != 'https://saude.gov.br/fhir/sid/cpf' and system != 'https://saude.gov.br/fhir/sid/cns').all(value.matches('^[0-9]+$'))"
Severity: #error
