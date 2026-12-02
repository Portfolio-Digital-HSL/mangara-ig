Profile: AppointmentMangara
Parent: Appointment
Id: appointment-mangara
Title: "Agendamento Mangará"
Description: "Agendamento de um atendimento no Mangará Digital: consulta individual, sessão de grupo, teleinterconsulta, teleconsultoria ou procedimento. Exige o serviço, a modalidade assistencial, o tipo de agendamento, o horário, o serviço de saúde e o paciente (exceto na teleconsultoria), o horário de agenda reservado e o motivo do cancelamento."
* ^status = #draft
* ^experimental = false

* obeys mangara-apt-periodo and mangara-apt-slot and mangara-apt-cancelamento and mangara-apt-motivo-so-cancelado and mangara-apt-servico and mangara-apt-paciente and mangara-apt-informacao-referencia

* identifier MS
* identifier ^short = "Identificadores externos do agendamento"
* identifier ^comment = "Opcional. Previstos: o id da reunião Zoom da teleconsulta (`https://mangara.hsl.org.br/fhir/sid/zoom-meeting-id`) e o número de acesso da lista de trabalho de exames (`https://mangara.hsl.org.br/fhir/NamingSystem/worklist-accession`, `type = v2-0203#ACSN`)."
* identifier.system 1..1 MS
* identifier.value 1..1 MS

* status MS
* status ^comment = "Ciclo de vida: `booked` (agendado) → `fulfilled` (atendido), `noshow` (paciente faltou) ou `cancelled` (cancelado). O agendamento com data passada não permanece `booked`. `entered-in-error` marca o agendamento registrado por engano. Os demais códigos do FHIR são aceitos, mas não são usados pelo Mangará Digital."

* cancelationReason MS
* cancelationReason from CancelamentoAgendamentoMangaraVS (extensible)
* cancelationReason ^short = "Motivo do cancelamento"
* cancelationReason ^comment = "Obrigatório quando `status = cancelled` e proibido nos demais status (invariantes `mangara-apt-cancelamento` e `mangara-apt-motivo-so-cancelado`). Pode ser um código do CodeSystem Motivo do Cancelamento (`https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele`), um texto livre em `text`, ou os dois."

* serviceCategory 1..1 MS
* serviceCategory from $BRModalidadeAssistencial (required)
* serviceCategory ^short = "Modalidade assistencial"
* serviceCategory ^comment = "A modalidade do serviço de saúde (`HealthcareService.category`), por exemplo `07` (Ambulatorial Especializada) ou `05` (Atenção Psicossocial)."

* serviceType 1..1 MS
* serviceType from ServicosMangaraVS (extensible)
* serviceType ^short = "Serviço"
* serviceType ^comment = "O serviço (`type`) do HealthcareService participante, com um único `coding`: um código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) ou, para procedimentos fora do catálogo, da Tabela SUS (`BRTabelaSUS`), por exemplo `0211040029` (Colposcopia)."
* serviceType.coding 1..1 MS
* serviceType.coding.system 1..1 MS
* serviceType.coding.code 1..1 MS

* specialty ^comment = "Não usado: a ocupação (CBO) é a do vínculo do profissional (`PractitionerRole.code`)."

* appointmentType 1..1 MS
* appointmentType from $v2-0276-vs (required)
* appointmentType ^comment = "Do CodeSystem `http://terminology.hl7.org/CodeSystem/v2-0276`: `ROUTINE` (primeira consulta ou rotina) ou `FOLLOWUP` (retorno)."

* reasonCode MS
* reasonCode from $BRCIAP2 (preferred)
* reasonCode ^short = "Motivo do agendamento"
* reasonCode ^comment = "Opcional. Problema ou motivo que levou ao agendamento, em geral na telessaúde: um código CIAP-2 (`BRCIAP2`) com o texto, ou só o texto."
* reasonReference ^comment = "Não usado."
* priority ^comment = "Não usado."
* requestedPeriod ^comment = "Não usado."

* description MS
* description ^comment = "Opcional. Resumo do agendamento exibido na agenda."
* comment MS
* comment ^comment = "Opcional. Observação sobre o agendamento, como remarcação ou retorno."

* start 1..1 MS
* start ^comment = "Com segundos e fuso horário (ex.: `2026-12-10T09:00:00-03:00`). Igual ao início do horário de agenda reservado."
* end 1..1 MS
* end ^comment = "Posterior a `start` (invariante `mangara-apt-periodo`). Igual ao fim do horário de agenda reservado."
* minutesDuration MS
* minutesDuration ^comment = "Opcional. Quando informado, é igual à diferença entre `end` e `start`, em minutos."

* slot 0..1 MS
* slot only Reference(SlotMangara)
* slot ^short = "Horário de agenda reservado"
* slot ^comment = "Um único `Slot`, que fica `busy` enquanto o agendamento está ativo. Obrigatório nos status `booked`, `arrived`, `checked-in`, `fulfilled` e `noshow` (invariante `mangara-apt-slot`). No cancelamento a referência pode ser mantida, e o horário volta a `free`. Um horário tem no máximo um agendamento não cancelado."

* created 1..1 MS
* created ^comment = "Data e hora em que o agendamento foi feito, anterior a `start`."

* patientInstruction MS
* patientInstruction ^short = "Instruções ao paciente e link da teleconsulta"
* patientInstruction ^comment = "Na teleconsulta, o link da sala virtual (ex.: `https://meet.google.com/...`). Nos procedimentos, as orientações de preparo."

* basedOn MS
* basedOn only Reference(ServiceRequest)
* basedOn ^comment = "A solicitação que originou o agendamento, quando houver (telessaúde e procedimentos)."

* supportingInformation MS
* supportingInformation ^comment = "Opcional. Documentos de apoio (`DocumentReference`) e, na troca do profissional principal, o agendamento anterior (`Appointment`). Sempre com `reference` (invariante `mangara-apt-informacao-referencia`): o link da sala vai em `patientInstruction`."

* participant MS
* participant ^comment = "Um participante `HealthcareService` (o serviço agendado); os pacientes (um, ou vários na sessão de grupo), exceto na teleconsultoria, que é entre profissionais; e os profissionais (`Practitioner`, acompanhado do seu vínculo `PractitionerRole`)."
* participant.actor 1..1 MS
* participant.actor only Reference(PatientMangara or PractitionerMangara or PractitionerRoleMangara or HealthcareServiceMangara)
* participant.type 0..1 MS
* participant.type from ParticipanteAgendamentoMangaraVS (required)
* participant.type ^short = "Papel do participante"
* participant.type ^comment = "Opcional. Paciente: `PCT` do CodeSystem `BRTipoParticipante`. Profissional: `atendimento` ou `solicitante` do CodeSystem `BRResponsabilidadeParticipante`, ou `TECSEC` (teleconsultor secundário) do CodeSystem Tipo de Participante Mangará."
* participant.required MS
* participant.required ^comment = "Opcional. Na telessaúde, o paciente da teleconsultoria pode ser `optional`."
* participant.status MS
* participant.status ^comment = "`accepted` para o serviço e os profissionais. O paciente fica `needs-action` até confirmar presença e `accepted` depois."

Invariant: mangara-apt-periodo
Description: "O fim do agendamento é posterior ao início."
Expression: "end > start"
Severity: #error

Invariant: mangara-apt-slot
Description: "O agendamento ativo, atendido ou com falta reserva um horário de agenda."
Expression: "(status = 'booked' or status = 'arrived' or status = 'checked-in' or status = 'fulfilled' or status = 'noshow') implies slot.exists()"
Severity: #error

Invariant: mangara-apt-cancelamento
Description: "O agendamento cancelado tem o motivo do cancelamento."
Expression: "status = 'cancelled' implies cancelationReason.exists()"
Severity: #error

Invariant: mangara-apt-motivo-so-cancelado
Description: "O motivo do cancelamento só é informado no agendamento cancelado."
Expression: "cancelationReason.exists() implies status = 'cancelled'"
Severity: #error

Invariant: mangara-apt-servico
Description: "O agendamento tem exatamente um participante HealthcareService."
Expression: "participant.actor.where(reference.matches('(^|/)HealthcareService/')).count() = 1"
Severity: #error

Invariant: mangara-apt-paciente
Description: "O agendamento tem ao menos um paciente participante, exceto na teleconsultoria."
Expression: "participant.actor.where(reference.matches('(^|/)Patient/')).exists() or serviceType.coding.where(system = 'https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos' and (code = 'TELCONSRAPS' or code = 'TELECONSACOLHE' or code = 'TELECONSTELENORDESTE' or code = 'TELECONSCED')).exists()"
Severity: #error

Invariant: mangara-apt-informacao-referencia
Description: "Toda informação de apoio é uma referência a outro recurso."
Expression: "supportingInformation.all(reference.exists())"
Severity: #error
