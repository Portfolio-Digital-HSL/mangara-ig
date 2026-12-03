Profile: SlotMangara
Parent: Slot
Id: slot-mangara
Title: "Horário de Agenda Mangará"
Description: "Horário de uma agenda do Mangará Digital: vaga de atendimento (livre ou ocupada) ou bloqueio (feriado, ausência, outra demanda). Exige, fora dos bloqueios, o serviço do catálogo Mangará, a modalidade assistencial e o tipo de agendamento."
* ^status = #draft
* ^experimental = false

* obeys mangara-slot-servico and mangara-slot-periodo

* schedule MS
* schedule only Reference(ScheduleMangara)
* schedule ^short = "Agenda"
* schedule ^comment = "A agenda (`Schedule`) a que o horário pertence, como `Schedule/{id}`."

* status MS
* status ^comment = "`free`: vaga livre. `busy`: vaga ocupada por um agendamento. `busy-unavailable`: bloqueio da agenda (feriado, ausência, outra demanda), sem serviço. `entered-in-error`: horário excluído da agenda. `busy-tentative` não é usado. Quando o agendamento é cancelado, a vaga volta a `free`; a falta do paciente (`noshow`) mantém `busy`."

* start MS
* start ^comment = "Com segundos e fuso horário (ex.: `2026-12-10T08:00:00-03:00`)."
* end MS
* end ^comment = "Posterior a `start` (invariante `mangara-slot-periodo`). A vaga de atendimento dura o tempo da consulta (em geral de 30 a 120 minutos); o bloqueio pode cobrir um ou mais dias."

* serviceType MS
* serviceType from ServicosMangaraVS (extensible)
* serviceType ^short = "Serviço"
* serviceType ^comment = "Um código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`), entre os serviços (`type`) do HealthcareService da agenda. Uma vaga pode atender mais de um serviço: cada um é um `serviceType` com um único `coding`. Obrigatório fora dos bloqueios (invariante `mangara-slot-servico`)."
* serviceType.coding 1..1 MS
* serviceType.coding.system 1..1 MS
* serviceType.coding.code 1..1 MS

* serviceCategory MS
* serviceCategory from $BRModalidadeAssistencial (required)
* serviceCategory ^short = "Modalidade assistencial"
* serviceCategory ^comment = "A modalidade do HealthcareService da agenda (ex.: `07` Ambulatorial Especializada, `05` Atenção Psicossocial). Obrigatório fora dos bloqueios."

* appointmentType MS
* appointmentType from $v2-0276-vs (required)
* appointmentType ^comment = "Do CodeSystem `http://terminology.hl7.org/CodeSystem/v2-0276`; a consulta agendada usa `ROUTINE`. Obrigatório fora dos bloqueios."

* comment MS
* comment ^comment = "Motivo do bloqueio (`busy-unavailable`) ou observação sobre a vaga. Não deve conter dados do paciente."

* specialty ^comment = "Não usado: a especialidade (CBO) é a do vínculo do profissional (`PractitionerRole.code`) na agenda."
* overbooked ^comment = "Não usado: cada vaga recebe um único agendamento ativo."

Invariant: mangara-slot-servico
Description: "Fora dos bloqueios (status busy-unavailable), o horário tem serviço, modalidade assistencial e tipo de agendamento."
Expression: "status != 'busy-unavailable' implies (serviceType.exists() and serviceCategory.exists() and appointmentType.exists())"
Severity: #error

Invariant: mangara-slot-periodo
Description: "O fim do horário é posterior ao início."
Expression: "end > start"
Severity: #error
