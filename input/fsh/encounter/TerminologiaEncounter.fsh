// Terminologias do Atendimento Mangará. O CodeSystem TipoParticipanteMangara fica em comum/.

CodeSystem: CondutaTeleinterconsultaMangara
Id: conduta-teleinterconsulta
Title: "Conduta da Teleinterconsulta"
Description: "Conduta definida pelo especialista ao final de uma teleinterconsulta."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #retorno-teleinterconsulta "Retorno para teleinterconsulta com especialista" "O paciente volta para nova teleinterconsulta com o especialista."
* #retorno-referencia "Retorno para consulta presencial com profissional de referência" "O paciente segue o cuidado com o profissional de referência que solicitou a teleinterconsulta."
* #encaminhamento-especialista "Encaminhamento para consulta presencial com o especialista" "O paciente é encaminhado para consulta presencial com o especialista."
* #transferencia "Transferência" "O paciente é transferido para outro serviço."
* #alta "Alta clínica" "Alta do acompanhamento pela teleinterconsulta."

ValueSet: TipoAtendimentoMangaraVS
Id: tipo-atendimento-mangara
Title: "Modalidade do Atendimento Mangará"
Description: "Modalidade do atendimento: as modalidades de telessaúde (`BRModalidadeTelessaude`) e os tipos de atendimento prestado (`BRAtendimentoPrestado`)."
* ^status = #draft
* ^experimental = false
* include codes from valueset $BRModalidadeTelessaude
* include codes from valueset $BRAtendimentoPrestado

ValueSet: ServicoAtendimentoMangaraVS
Id: servico-atendimento-mangara
Title: "Serviço do Atendimento Mangará"
Description: "Serviço do atendimento: o catálogo de serviços Mangará e os serviços especializados nacionais (`BRServicoEspecializado`)."
* ^status = #draft
* ^experimental = false
* include codes from valueset $ServicosMangaraVS
* include codes from valueset $BRServicoEspecializado

ValueSet: ParticipanteAtendimentoMangaraVS
Id: participante-atendimento-mangara
Title: "Papel do Participante do Atendimento Mangará"
Description: "Papel do profissional no atendimento: os códigos nacionais (`BRResponsabilidadeParticipante`) e os do CodeSystem Tipo de Participante Mangará."
* ^status = #draft
* ^experimental = false
* include codes from valueset $BRResponsabilidadeParticipante
* include codes from system TipoParticipanteMangara

ValueSet: CondutaAtendimentoMangaraVS
Id: conduta-atendimento-mangara
Title: "Conduta do Atendimento Mangará"
Description: "Conduta ao final do atendimento: o motivo de desfecho nacional (`BRMotivoDesfecho`), a conduta da teleconsultoria (`BRCondutaTeleconsultoria`) e a conduta da teleinterconsulta."
* ^status = #draft
* ^experimental = false
* include codes from valueset $BRMotivoDesfecho
* include codes from valueset $BRCondutaTeleconsultoria
* include codes from system CondutaTeleinterconsultaMangara
