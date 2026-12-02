Profile: EncounterMangara
Parent: $BRCoreEncounter
Id: encounter-mangara
Title: "Atendimento Mangará"
Description: "Atendimento (contato assistencial) realizado no Mangará Digital: teleconsulta, teleinterconsulta, teleconsultoria, sessão de grupo terapêutico ou atendimento psicossocial acompanhado pela equipe. Especializa o BR Core Encounter: fixa a modalidade assistencial em `class`, a modalidade do atendimento em `type`, o serviço do catálogo Mangará em `serviceType` e a conduta ao final do atendimento."
* ^status = #draft
* ^experimental = false

* obeys mangara-enc-fim and mangara-enc-grupo

* identifier ^comment = "Opcional. Quando o atendimento foi registrado em outro sistema, o identificador de origem pode ser informado com o `system` desse sistema."

* status MS
* status ^comment = "`finished` para o atendimento realizado, `cancelled` para o atendimento desmarcado ou não realizado e `in-progress` enquanto o atendimento está aberto."

// Modalidade assistencial (class), modalidade do atendimento (type) e serviço (serviceType).
* class MS
* class from $BRModalidadeAssistencial (required)
* class ^short = "Modalidade assistencial"
* class ^comment = "Código do ValueSet nacional `BRModalidadeAssistencial`, com o `system` `https://terminologia.saude.gov.br/fhir/CodeSystem/BRModalidadeAssistencial`. Os atendimentos de saúde mental usam `05` (Atenção Psicossocial); os de especialidade por telessaúde, `07` (Ambulatorial Especializada)."

* type 1..1 MS
* type from TipoAtendimentoMangaraVS (required)
* type ^short = "Modalidade do atendimento"
* type ^comment = "Atendimento remoto: código do ValueSet nacional `BRModalidadeTelessaude` (`Teleconsulta`, `Teleinterconsulta`, `teleconsultoria-sincrona`, `Teleconsultoria-assincrona` etc.). Atendimento não remoto: código do ValueSet nacional `BRAtendimentoPrestado`."

* serviceType 1..1 MS
* serviceType from ServicoAtendimentoMangaraVS (required)
* serviceType ^short = "Serviço do catálogo Mangará"
* serviceType ^comment = "O serviço que originou o atendimento, com o mesmo código do `HealthcareService`, da agenda e do agendamento (CodeSystem `HSL_Servicos`). O atendimento psicossocial fora do catálogo usa o código do ValueSet nacional `BRServicoEspecializado`."

* priority MS
* priority from $BRCaraterAtendimento (required)
* priority ^short = "Caráter do atendimento"
* priority ^comment = "Código do ValueSet nacional `BRCaraterAtendimento`. O atendimento agendado usa `03` (Consulta agendada)."

// Paciente ou grupo.
* subject only Reference(PatientMangara or Group)
* subject MS
* subject ^short = "Paciente (ou grupo, na sessão de grupo)"
* subject ^comment = "O paciente atendido. Na sessão de grupo, o atendimento da sessão aponta para o `Group` dos participantes e cada participante tem o seu próprio atendimento, com `subject` para o paciente e `partOf` para o atendimento da sessão (invariante `mangara-enc-grupo`)."
* partOf MS
* partOf only Reference(EncounterMangara)
* partOf ^short = "Atendimento da sessão de grupo ou atendimento principal"
* partOf ^comment = "No atendimento de cada participante de um grupo, aponta para o atendimento da sessão. Na teleinterconsulta derivada de outro atendimento, aponta para o atendimento de origem."

// Profissionais.
* participant MS
* participant ^comment = "Os profissionais do atendimento, cada um com o seu papel."
* participant.type 1..1 MS
* participant.type from ParticipanteAtendimentoMangaraVS (required)
* participant.type ^comment = "Papel do profissional: código do ValueSet nacional `BRResponsabilidadeParticipante` (`atendimento`, `solicitante`, `alta`...) ou `TECSEC` (teleconsultor secundário) do CodeSystem `TipoParticipante`."
* participant.individual 1..1 MS
* participant.individual only Reference(PractitionerMangara or PractitionerRoleMangara)

* appointment MS
* appointment only Reference(AppointmentMangara)
* appointment ^comment = "O agendamento que originou o atendimento, quando houver."
* basedOn MS
* basedOn only Reference($BRCoreServiceRequest)
* basedOn ^comment = "A solicitação (por exemplo, o pedido de teleinterconsulta) que originou o atendimento, quando houver."

* period MS
* period.start 1..1 MS
* period.start ^comment = "Data e hora com fuso horário."
* period.end MS
* period.end ^comment = "Obrigatório no atendimento encerrado (`status = finished`). A invariante `mangara-enc-fim` é um aviso."

// Motivo e diagnóstico.
* reasonCode MS
* reasonCode from $BRCIAP2 (preferred)
* reasonCode ^comment = "Motivo do atendimento em CIAP-2 (ValueSet nacional `BRCIAP2`)."
* diagnosis MS
* diagnosis.condition MS
* diagnosis.use MS
* diagnosis.use ^comment = "Código do CodeSystem `http://terminology.hl7.org/CodeSystem/diagnosis-role`. As condições registradas durante o atendimento usam `CM` (comorbidade)."

// Procedência e conduta.
* hospitalization MS
* hospitalization ^short = "Procedência e conduta"
* hospitalization ^comment = "No Mangará Digital, guarda a procedência do paciente (`admitSource`) e a conduta ao final do atendimento (`dischargeDisposition`). Não indica internação."
* hospitalization.admitSource MS
* hospitalization.admitSource from $BRProcedencia (required)
* hospitalization.admitSource ^comment = "Código do ValueSet nacional `BRProcedencia`: `09` (Demanda espontânea) ou `12` (Demanda referenciada)."
* hospitalization.dischargeDisposition MS
* hospitalization.dischargeDisposition from CondutaAtendimentoMangaraVS (required)
* hospitalization.dischargeDisposition ^short = "Conduta"
* hospitalization.dischargeDisposition ^comment = "Na consulta e no grupo, código do ValueSet nacional `BRMotivoDesfecho` (ex.: `08` Retorno, `03` Encaminhamento, `01` Alta clínica). Na teleconsultoria, código do ValueSet nacional `BRCondutaTeleconsultoria`. Na teleinterconsulta, código do CodeSystem `conduta-teleinterconsulta`."

* serviceProvider MS
* serviceProvider only Reference(OrganizationMangara)
* serviceProvider ^comment = "O estabelecimento responsável pelo atendimento."
* location.location only Reference(LocationMangara)

Invariant: mangara-enc-fim
Description: "O atendimento encerrado tem a data e hora de fim."
Expression: "status = 'finished' implies period.end.exists()"
Severity: #warning

Invariant: mangara-enc-grupo
Description: "O atendimento que faz parte de outro (partOf) é de um paciente, não de um grupo."
Expression: "partOf.exists() implies subject.reference.startsWith('Group/').not()"
Severity: #error
