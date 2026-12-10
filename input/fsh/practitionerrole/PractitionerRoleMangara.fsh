Profile: PractitionerRoleMangara
Parent: $BRCorePractitionerRole
Id: practitioner-role-mangara
Title: "Vínculo do Profissional Mangará"
Description: "Vínculo de um profissional com um estabelecimento no Mangará Digital: a ocupação (CBO) exercida, os serviços que presta (obrigatórios) e, quando houver, a agenda de atendimento. Especializa o BR Core PractitionerRole."
* ^status = #draft
* ^experimental = false

* active MS
* active ^comment = "Sempre informado (BR Core). O vínculo encerrado fica com `active = false` e `period.end`."
* obeys mangara-prr-inativo-com-fim

* period MS
* period.start 1..1 MS
* period.start ^comment = "Data de início do vínculo. Obrigatória (BR Core). Quando a data de início não for conhecida, usa-se a data de criação do vínculo no Mangará Digital."
* period.end MS
* period.end ^comment = "Data de encerramento. Obrigatória quando `active = false`."

* practitioner MS
* practitioner only Reference(PractitionerMangara)
* practitioner.reference 1..1 MS
* organization MS
* organization only Reference(OrganizationMangara)
* organization.reference 1..1 MS
* organization ^comment = "Estabelecimento do vínculo. O `display` traz o nome da organização."

// Ocupação: o CBO do profissional neste vínculo (code 1..1 no BR Core).
* code MS
* code ^short = "Ocupação (CBO) no vínculo"
* code ^comment = "Obrigatório (BR Core). Exatamente um código CBO com 6 dígitos e o `display` oficial, no CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`: a ocupação que o profissional exerce neste vínculo. Quando o vínculo não informa outra, usa-se a ocupação principal do profissional (`Practitioner.qualification`). Vale também para os vínculos com agenda."
* code.coding 1..1 MS
* code.coding.system 1..1 MS
* code.coding.system = "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO" (exactly)
* code.coding.code 1..1 MS
* code.coding.code obeys mangara-cbo-formato
* code.coding.display MS

* healthcareService 1..* MS
* healthcareService ^short = "Serviços que o profissional presta no vínculo (obrigatório)"
* healthcareService ^comment = "Ao menos uma referência a um HealthcareService que o profissional presta ou de que participa no vínculo. Pode ser um serviço do próprio estabelecimento ou de outra organização: nos serviços de telessaúde (Teleconsultoria e Teleinterconsulta), o profissional do estabelecimento solicitante aponta para o serviço da organização que presta a telessaúde. Vale também para os vínculos com agenda."

* location MS
* location only Reference(LocationMangara)
* location ^comment = "Local de atendimento da agenda, quando houver (por exemplo, o local do DSEI)."

// Agenda de atendimento: opcional, presente nos vínculos com agenda.
* extension contains DuracaoConsultaMangara named duracaoConsulta 0..1 MS
* extension[duracaoConsulta] ^short = "Duração padrão da consulta, em minutos"
* availableTime MS
* availableTime ^comment = "Horários da agenda por dia da semana: `daysOfWeek`, `availableStartTime` e `availableEndTime`. As horas têm os segundos (`HH:MM:SS`, ex.: `08:00:00`), como exige o tipo `time` do FHIR."
* availableTime.daysOfWeek MS
* availableTime.availableStartTime MS
* availableTime.availableEndTime MS
* notAvailable MS
* notAvailable ^comment = "Bloqueios da agenda (feriados, pausas, ausências), com `description` e `during`."
* notAvailable.during MS
* notAvailable.during.start MS
* notAvailable.during.end MS
* notAvailable.during ^comment = "Datas e horas com o fuso horário (ex.: `2026-12-25T08:00:00-03:00`), como exige o tipo `dateTime` do FHIR."

Invariant: mangara-prr-inativo-com-fim
Description: "O vínculo inativo tem a data de encerramento (period.end)."
Expression: "active = false implies period.end.exists()"
Severity: #error
