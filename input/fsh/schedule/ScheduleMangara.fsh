Profile: ScheduleMangara
Parent: Schedule
Id: schedule-mangara
Title: "Agenda Mangará"
Description: "Agenda de um serviço de saúde, de um profissional ou de um local no Mangará Digital. Define quem a agenda atende (serviço, profissional e local), o período coberto e o serviço oferecido. Segue o BR Core Schedule, exceto por aceitar profissional e local em `actor`."
* ^status = #draft
* ^experimental = false

* active 1..1 MS
* active ^comment = "Sempre informado. `false` indica agenda cancelada ou desativada. O fim da vigência é dado por `planningHorizon.end`: uma agenda vencida pode continuar com `active = true`."

// Serviço oferecido: o mesmo do HealthcareService da agenda.
* serviceCategory 0..1 MS
* serviceCategory from $BRModalidadeAssistencial (preferred)
* serviceCategory ^short = "Modalidade assistencial"
* serviceCategory ^comment = "Um código de `BRModalidadeAssistencial`, por exemplo `07` (Ambulatorial Especializada). Informado junto com `serviceType`."
* serviceType MS
* serviceType obeys mangara-sch-servicetype-sistema
* serviceType ^short = "Serviço oferecido pela agenda"
* serviceType ^comment = "Opcional. Quando informado, repete o `type` dos HealthcareService do `actor`: um `serviceType` por serviço, com o código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) ou da Tabela SUS (`BRTabelaSUS`) e o mesmo `display`."
* specialty from $BROcupacao (preferred)
* specialty ^comment = "Não usado. A especialidade decorre do serviço e do papel do profissional."

// Participantes da agenda.
* actor 1..* MS
* actor only Reference($BRCoreHealthcareService or $BRCorePractitioner or $BRCorePractitionerRole or LocationMangara)
* actor ^short = "Serviço, profissional e local da agenda"
* actor ^comment = "Combinações aceitas: (1) agenda do profissional: HealthcareService + Practitioner + PractitionerRole; (2) agenda de grupo: só HealthcareService; (3) agenda do local: HealthcareService + Location; (4) bloqueio de agenda: Practitioner + PractitionerRole, sem HealthcareService, com `comment = 'Bloqueio de Agenda'`. Uma agenda pode ter mais de um HealthcareService (por exemplo, teleconsultoria e teleinterconsulta da mesma equipe), mas no máximo um Practitioner, um PractitionerRole e um Location. O PractitionerRole é do mesmo Practitioner e lista os HealthcareService da agenda; a Location é um local dos HealthcareService."
* actor.reference 1..1 MS
* actor.display MS
* actor.display ^comment = "Opcional. Quando informado, é o nome do recurso referenciado."
* obeys mangara-sch-servico and mangara-sch-profissional and mangara-sch-unicos and mangara-sch-local and mangara-sch-categoria

* planningHorizon 1..1 MS
* planningHorizon ^short = "Vigência da agenda"
* planningHorizon.start 1..1 MS
* planningHorizon.end 1..1 MS
* planningHorizon ^comment = "Início e fim da agenda, com hora e fuso horário (ex.: `2026-12-01T07:00:00-03:00`)."

* comment MS
* comment ^short = "Observação ou natureza da agenda"
* comment ^comment = "`Bloqueio de Agenda` identifica o bloqueio do profissional (sem HealthcareService). Nas demais agendas, texto livre, por exemplo o nome da agenda de grupo ou `Contingência`, `Reposição` e `Slot Extra`."

Invariant: mangara-sch-servico
Description: "A agenda tem HealthcareService, exceto o bloqueio de agenda do profissional (comment = 'Bloqueio de Agenda')."
Expression: "actor.where(reference.matches('(^|/)HealthcareService/')).exists() or comment = 'Bloqueio de Agenda'"
Severity: #error

Invariant: mangara-sch-profissional
Description: "Practitioner e PractitionerRole aparecem juntos no actor."
Expression: "actor.where(reference.matches('(^|/)Practitioner/')).exists() = actor.where(reference.matches('(^|/)PractitionerRole/')).exists()"
Severity: #error

Invariant: mangara-sch-unicos
Description: "No máximo um Practitioner, um PractitionerRole e um Location no actor."
Expression: "actor.where(reference.matches('(^|/)Practitioner/')).count() <= 1 and actor.where(reference.matches('(^|/)PractitionerRole/')).count() <= 1 and actor.where(reference.matches('(^|/)Location/')).count() <= 1"
Severity: #error

Invariant: mangara-sch-local
Description: "A Location só aparece junto com o HealthcareService."
Expression: "actor.where(reference.matches('(^|/)Location/')).exists() implies actor.where(reference.matches('(^|/)HealthcareService/')).exists()"
Severity: #error

Invariant: mangara-sch-categoria
Description: "serviceCategory e serviceType são informados juntos."
Expression: "serviceCategory.exists() = serviceType.exists()"
Severity: #error

Invariant: mangara-sch-servicetype-sistema
Description: "O serviceType usa o CodeSystem Serviços Mangará ou a Tabela SUS."
Expression: "coding.where(system = 'https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos' or system = 'https://terminologia.saude.gov.br/fhir/CodeSystem/BRTabelaSUS').exists()"
Severity: #error
