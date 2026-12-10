// Catálogo de serviços do Mangará Digital. A URL do CodeSystem é a usada pelo portal
// e copiada para Schedule, Slot, Appointment e Encounter; por isso não segue o canonical do guia.

CodeSystem: ServicosMangara
Id: HSL-Servicos
Title: "Serviços Mangará"
Description: "Serviços oferecidos no Mangará Digital: atendimentos e grupos do APOST RAPS e do Acolhe Mais, telessaúde e navegação do cuidado. Usado em `HealthcareService.type` e copiado para o `serviceType` de Schedule, Slot e Appointment."
* ^url = "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos"
* ^name = "HSL_Servicos"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #APOSTRI "Triagem APOST RAPS" "Triagem inicial do programa APOST RAPS."
* #APOSTACO "Consulta de Acolhimento APOST RAPS" "Acolhimento do programa APOST RAPS."
* #INDIBREV "Consulta Individual TO APOST Raps" "Consulta individual de terapia ocupacional no APOST RAPS."
* #INDIPSICO "Consulta Individual Psicologia APOST RAPS" "Consulta individual de psicologia no APOST RAPS."
* #ATENDSS "Atendimento de serviço social APOST Raps" "Consulta individual de serviço social no APOST RAPS."
* #MFC "Consulta de Medicina de Família e Comunidade" "Consulta de medicina de família e comunidade no APOST RAPS."
* #PSIQUI "Consulta de Psiquiatria APOST Raps" "Consulta psiquiátrica."
* #ENCERRAMENTO "Consulta de Encerramento Apost Raps" "Último atendimento do roteiro APOST RAPS."
* #PSICOEDU "Grupo de Vínculo APOST Raps" "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
* #GRRUTERAP "Grupo Terapêutico APOST Raps" "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
* #GRUFAM "Grupo Familiar" "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
* #GRUMOTIV "Grupo Motivacional" "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
* #TELCONSRAPS "Teleconsultoria APOST RAPS" "Teleconsultoria do APOST RAPS, sem o paciente na chamada."
* #TELEICRAPS "Teleinterconsulta APOST Raps" "Teleinterconsulta do APOST RAPS, com o paciente na chamada."
* #CICLOSACO "Consulta de Acolhimento Acolhe Mais" "Acolhimento e triagem do Acolhe Mais."
* #INDCICLOS "Consulta Individual Acolhe Mais" "Consulta individual do Acolhe Mais."
* #TELECONSACOLHE "Teleconsultoria Acolhe Mais" "Teleconsultoria do Acolhe Mais, sem o paciente na chamada."
* #TELEICACOLHE "Teleinterconsulta Acolhe Mais" "Teleinterconsulta do Acolhe Mais, com o paciente na chamada."
* #TELECONSTELENORDESTE "Teleconsultoria Telenordeste" "Teleconsultoria do Telenordeste, sem o paciente na chamada."
* #TELEICTELENORDESTE "Teleinterconsulta Telenordeste" "Teleinterconsulta do Telenordeste, com o paciente na chamada."
* #TELECONSCED "Teleconsultoria CED" "Teleconsultoria do CED, sem o paciente na chamada."
* #TELEICCED "Teleinterconsulta CED" "Teleinterconsulta do CED, com o paciente na chamada."
* #NAVEGACAO "Navegação de Cuidado" "Navegação do cuidado do paciente."

ValueSet: ServicosMangaraVS
Id: servicos-mangara
Title: "Serviços Mangará"
Description: "Todos os códigos do CodeSystem Serviços Mangará (`HSL_Servicos`)."
* ^status = #draft
* ^experimental = false
* include codes from system ServicosMangara
