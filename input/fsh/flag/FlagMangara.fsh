Profile: FlagMangara
Parent: Flag
Id: flag-mangara
Title: "Marcador Mangará"
Description: "Marcador da jornada do paciente nos projetos do Mangará Digital: questionário respondido, elegibilidade, consulta ou grupo do serviço, pesquisa de satisfação pendente ou registro administrativo. Especializa o Flag do FHIR R4, pois o BR Core não define perfil de Flag."
* ^status = #draft
* ^experimental = false

* extension contains
    FlagAuthorOrganization named organizacaoAutor 0..1 MS and
    NpsExpiradaAutomaticamente named npsExpirada 0..1 MS
* extension[organizacaoAutor] ^short = "Organização do autor"
* extension[npsExpirada] ^short = "NPS encerrada por prazo"
* extension[npsExpirada] ^comment = "Só no marcador `NPS` com `status = inactive`."

// Identificadores: o marcador repete o code; os demais ligam o marcador ao agendamento, ao grupo ou à pesquisa.
* obeys mangara-flag-identificador-marcador and mangara-flag-identificador-sistemas
* identifier MS
* identifier ^short = "Marcador e vínculo (agendamento, grupo ou pesquisa)"
* identifier ^comment = "O identificador-marcador repete o code: `system` = URL do CodeSystem do code e `value` = o código. Serve de chave de busca. Os demais vinculam o marcador ao agendamento (`appointment-id`), ao grupo (`group-number`) ou à pesquisa NPS (`nps-token`). Outros identificadores não são previstos."
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    agendamento 0..1 MS and
    grupo 0..1 MS and
    pesquisaNps 0..1 MS
* identifier[agendamento].system 1..1
* identifier[agendamento].system = "https://mangara.hsl.org.br/fhir/sid/appointment-id"
* identifier[agendamento].value 1..1
* identifier[agendamento] ^short = "Id lógico do Appointment"
* identifier[agendamento] ^comment = "Nos marcadores de consulta: o id lógico do Appointment (numérico ou UUID)."
* identifier[grupo].system 1..1
* identifier[grupo].system = "https://mangara.hsl.org.br/fhir/sid/group-number"
* identifier[grupo].value 1..1
* identifier[grupo].value obeys mangara-flag-numero-grupo
* identifier[grupo] ^short = "Número do grupo"
* identifier[grupo] ^comment = "Nos marcadores de grupo: o número do grupo, com 5 dígitos."
* identifier[pesquisaNps].system 1..1
* identifier[pesquisaNps].system = "https://mangara.hsl.org.br/fhir/sid/nps-token"
* identifier[pesquisaNps].value 1..1
* identifier[pesquisaNps] ^short = "Token da pesquisa NPS"

* status MS
* status ^comment = "`active` enquanto o marcador vale (consulta ou grupo mantido, pesquisa pendente); `inactive` quando é encerrado (consulta ou grupo cancelado ou encerrado, pesquisa respondida ou expirada), com `period.end`."

* category 1..1 MS
* category from ProjetosMangaraVS (extensible)
* category ^short = "Projeto"
* category ^comment = "Um código do CodeSystem Projetos Mangará. O registro administrativo `MAU-USO-PROJETO` usa `flag-category#admin`."
* category.coding 1..1 MS
* category.coding.system 1..1 MS
* category.coding.code 1..1 MS

* code MS
* code from MarcadoresMangaraVS (extensible)
* code obeys mangara-flag-code-sistema
* code ^short = "Marcador"
* code ^comment = "Um código de Marcadores Mangará, de Tipos de Marcador Mangará ou, nos marcadores de consulta e grupo, do catálogo Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`), com o `display` do CodeSystem."
* code.coding 1..1 MS
* code.coding.system 1..1 MS
* code.coding.code 1..1 MS
* code.coding.display 1..1 MS
* code.text MS
* code.text ^comment = "Texto livre. No registro `MAU-USO-PROJETO`, traz a justificativa escrita pelo profissional."

* obeys mangara-flag-subject
* subject only Reference(PatientMangara or PractitionerMangara)
* subject MS
* subject ^short = "Paciente (ou o profissional solicitante, na pesquisa NPS)"

* period 1..1 MS
* period obeys mangara-flag-periodo
* period.start 1..1 MS
* period.end MS
* period ^comment = "Data e hora com fuso. Questionário: início e fim do preenchimento. Elegibilidade: a partir de quando vale. Consulta: horário do agendamento. Grupo: primeiro e último encontro. Pesquisa NPS: envio e encerramento."

* encounter MS
* encounter only Reference(EncounterMangara)
* encounter ^comment = "Atendimento que originou a pesquisa NPS ou o registro `MAU-USO-PROJETO`."

* author MS
* author only Reference(PractitionerMangara or OrganizationMangara)
* author ^comment = "Profissional que registrou o marcador ou organização responsável (grupos). Opcional nos marcadores gerados pelo sistema."

Invariant: mangara-flag-code-sistema
Description: "O code é de Marcadores Mangará, de Tipos de Marcador Mangará ou de Serviços Mangará."
Expression: "coding.all(system = 'https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores' or system = 'https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador' or system = 'https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos')"
Severity: #error

Invariant: mangara-flag-identificador-marcador
Description: "O identificador-marcador repete o system e o código do code."
Expression: "identifier.where(system.contains('/fhir/CodeSystem/')).all(system = %resource.code.coding.first().system and value = %resource.code.coding.first().code)"
Severity: #error

Invariant: mangara-flag-identificador-sistemas
Description: "Só são previstos o identificador-marcador e os de appointment-id, group-number e nps-token."
Expression: "identifier.all(system = %resource.code.coding.first().system or system = 'https://mangara.hsl.org.br/fhir/sid/appointment-id' or system = 'https://mangara.hsl.org.br/fhir/sid/group-number' or system = 'https://mangara.hsl.org.br/fhir/sid/nps-token')"
Severity: #error

Invariant: mangara-flag-numero-grupo
Description: "O número do grupo tem 5 dígitos."
Expression: "matches('^[0-9]{5}$')"
Severity: #error

Invariant: mangara-flag-subject
Description: "O subject é um Patient; só a pesquisa NPS pode ter um Practitioner."
Expression: "subject.reference.contains('Practitioner/') implies code.coding.where(code = 'NPS').exists()"
Severity: #error

Invariant: mangara-flag-periodo
Description: "Início e fim com data, hora e fuso horário."
Expression: "start.exists() and start.toString().matches('^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}(:[0-9]{2}([.][0-9]+)?)?(Z|[+-][0-9]{2}:[0-9]{2})$') and (end.exists() implies end.toString().matches('^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}(:[0-9]{2}([.][0-9]+)?)?(Z|[+-][0-9]{2}:[0-9]{2})$'))"
Severity: #error
