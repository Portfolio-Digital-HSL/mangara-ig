// Terminologias do Agendamento Mangará. A URL do CodeSystem de motivos é a usada pelo
// portal; por isso não segue o canonical do guia.

CodeSystem: MotivoCancelamentoMangara
Id: motivo-cancelamento-agendamento
Title: "Motivo do Cancelamento do Agendamento"
Description: "Motivos de cancelamento de um agendamento no Mangará Digital."
* ^url = "https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele"
* ^name = "ReasonAusenciaTele"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #AG_INC "Agendamento incorreto" "O agendamento foi feito por engano (paciente, serviço, profissional ou horário errado)."
* #PROB_TEC "Problemas Técnicos na Localidade" "Problema técnico no local do paciente ou do profissional impediu o atendimento."
* #OUT_MOT "Outros motivos" "Outro motivo, descrito em `cancelationReason.text`."

ValueSet: CancelamentoAgendamentoMangaraVS
Id: motivo-cancelamento-agendamento
Title: "Motivo do Cancelamento do Agendamento"
Description: "Todos os códigos do CodeSystem Motivo do Cancelamento do Agendamento (`ReasonAusenciaTele`)."
* ^status = #draft
* ^experimental = false
* include codes from system MotivoCancelamentoMangara

ValueSet: ParticipanteAgendamentoMangaraVS
Id: participante-agendamento-mangara
Title: "Papel do Participante do Agendamento Mangará"
Description: "Papel do participante no agendamento: `PCT` (paciente) do `BRTipoParticipante`, os papéis de profissional do `BRResponsabilidadeParticipante` e os do CodeSystem Tipo de Participante Mangará."
* ^status = #draft
* ^experimental = false
* $BRTipoParticipanteCS#PCT "Paciente"
* include codes from valueset $BRResponsabilidadeParticipante
* include codes from system TipoParticipanteMangara
