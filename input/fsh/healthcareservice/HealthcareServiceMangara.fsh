Profile: HealthcareServiceMangara
Parent: $BRCoreHealthcareService
Id: healthcareservice-mangara
Title: "Serviço de Saúde Mangará"
Description: "Serviço de saúde oferecido por uma organização do Mangará Digital, como uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Especializa o BR Core HealthcareService: exige a organização que presta o serviço, a situação, o nome, a modalidade assistencial e o tipo de serviço."
* ^status = #draft
* ^experimental = false

// Identificador: o CNES da organização que presta o serviço.
* identifier 0..1 MS
* identifier ^short = "CNES da organização que presta o serviço"
* identifier ^comment = "Opcional. Quando informado, é o mesmo CNES da organização em `providedBy`, com `use = official` e `type = v2-0203#PRN`. O NamingSystem da RNDS (`http://rnds.saude.gov.br/fhir/r4/NamingSystem/cnes`) não deve ser usado."
* identifier.use 1..1 MS
* identifier.use = #official
* identifier.type 1..1 MS
* identifier.type = $v2-0203#PRN
* identifier.system 1..1 MS
* identifier.system = "https://saude.gov.br/fhir/sid/cnes"
* identifier.value 1..1 MS
* identifier.value obeys mangara-cnes-formato

* active 1..1 MS
* active ^comment = "Sempre informado. O serviço desativado continua no cadastro com `active = false`; os agendamentos já feitos não são cancelados."

* providedBy 1..1 MS
* providedBy only Reference(OrganizationMangara)
* providedBy ^short = "Organização que presta o serviço"
* providedBy ^comment = "Obrigatório. O nome do serviço é único dentro da mesma organização."

* category 1..1 MS
* category from $BRModalidadeAssistencial (required)
* category ^short = "Modalidade assistencial"
* category ^comment = "Um código do ValueSet `BRModalidadeAssistencial`, por exemplo `07` (Ambulatorial Especializada) ou `05` (Atenção Psicossocial). É copiado para `serviceCategory` de Schedule e Slot."

* type 1..1 MS
* type from ServicosMangaraVS (extensible)
* type ^short = "Tipo de serviço"
* type ^comment = "Um código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`). Procedimentos sem código no catálogo usam a Tabela SUS (`BRTabelaSUS`), por exemplo `0211040029` (Colposcopia). O serviço que reúne os procedimentos de uma forma de organização da Tabela SUS usa a forma (`BRFormaOrganizacaoTabelaSUS`), por exemplo `021104` (Diagnóstico em ginecologia-obstetrícia). O código não muda depois de criado: outro tipo é outro serviço. É copiado para o `serviceType` de Schedule, Slot e Appointment."
* type.coding 1..1 MS
* type.coding.system 1..1 MS
* type.coding.code 1..1 MS

* specialty MS
* specialty ^short = "Ocupação (CBO) que atende no serviço"
* specialty ^comment = "Opcional. Código CBO do CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`, sempre com `code`."
* specialty.coding.code 1..1

* name 1..1 MS
* name ^short = "Nome do serviço"
* name ^comment = "Nome exibido no portal e na agenda."

* location MS
* location only Reference(LocationMangara)
* location ^short = "Locais onde o serviço é prestado"
* location ^comment = "Opcional. Serviços de telessaúde não têm local. Um serviço presencial pode ser oferecido em vários locais."

* telecom MS
* telecom obeys mangara-telefone
* telecom.use 1..1 MS
* telecom.use = #work
* telecom ^comment = "E-mail, telefone ou página do serviço, com `use = work`. Telefone só com dígitos, com DDD (10 ou 11 dígitos)."

* appointmentRequired MS
* appointmentRequired ^comment = "Opcional. Indica se o atendimento exige agendamento."
