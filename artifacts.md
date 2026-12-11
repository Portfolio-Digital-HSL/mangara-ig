# Artifacts Summary - v0.1.0

* [**Table of Contents**](toc.md)
* **Artifacts Summary**

## Artifacts Summary

This page provides a list of the FHIR artifacts defined as part of this implementation guide.

### Structures: Resource Profiles 

These define constraints on FHIR resources for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [Agenda Mangará](StructureDefinition-schedule-mangara.md) | Agenda de um serviço de saúde, de um profissional ou de um local no Mangará Digital. Define quem a agenda atende (serviço, profissional e local), o período coberto e o serviço oferecido. Segue o BR Core Schedule, exceto por aceitar profissional e local em `actor`. |
| [Agendamento Mangará](StructureDefinition-appointment-mangara.md) | Agendamento de um atendimento no Mangará Digital: consulta individual, sessão de grupo, teleinterconsulta, teleconsultoria ou procedimento. Exige o serviço, a modalidade assistencial, o tipo de agendamento, o horário, o serviço de saúde e o paciente (exceto na teleconsultoria), o horário de agenda reservado e o motivo do cancelamento. |
| [Atendimento Mangará](StructureDefinition-encounter-mangara.md) | Atendimento (contato assistencial) realizado no Mangará Digital: teleconsulta, teleinterconsulta, teleconsultoria, sessão de grupo terapêutico ou atendimento psicossocial acompanhado pela equipe. Especializa o BR Core Encounter: fixa a modalidade assistencial em `class`, a modalidade do atendimento em `type`, o serviço do catálogo Mangará em `serviceType` e a conduta ao final do atendimento. |
| [Horário de Agenda Mangará](StructureDefinition-slot-mangara.md) | Horário de uma agenda do Mangará Digital: vaga de atendimento (livre ou ocupada) ou bloqueio (feriado, ausência, outra demanda). Exige, fora dos bloqueios, o serviço do catálogo Mangará, a modalidade assistencial e o tipo de agendamento. |
| [Local Mangará](StructureDefinition-location-mangara.md) | Local físico de um estabelecimento de saúde do Mangará Digital. Especializa o BR Core Location: cada Organização Mangará tem exatamente uma Location, que repete o nome, o CNES, o endereço e a situação da organização. |
| [Marcador Mangará](StructureDefinition-flag-mangara.md) | Marcador da jornada do paciente nos projetos do Mangará Digital: questionário respondido, elegibilidade, consulta ou grupo do serviço, pesquisa de satisfação pendente ou registro administrativo. Especializa o Flag do FHIR R4, pois o BR Core não define perfil de Flag. |
| [Organização Mangará](StructureDefinition-organization-mangara.md) | Estabelecimento de saúde ou unidade de gestão da saúde indígena (DSEI e Polo Base) no Mangará Digital. Especializa o BR Core Organization: exige o CNES (ou, no DSEI e no Polo Base, o código próprio), o tipo de estabelecimento e a situação, e define os vínculos da saúde indígena. |
| [Paciente Mangará](StructureDefinition-patient-mangara.md) | Paciente atendido no Mangará Digital. Especializa o BR Core Patient: exige CPF ou CNS, sexo administrativo e nome em texto; registra a identidade de gênero com o CodeSystem nacional BRIdentidadeGenero; e prevê como contatos a mãe e os contatos de emergência. |
| [Profissional Mangará](StructureDefinition-practitioner-mangara.md) | Profissional de saúde ou de gestão que atua no Mangará Digital. Especializa o BR Core Practitioner: exige o CPF, o sexo, a ocupação (CBO), um telefone e um e-mail, define o formato do CNS e do registro no conselho profissional e prevê o nome social. |
| [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.md) | Serviço de saúde oferecido por uma organização do Mangará Digital, como uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Especializa o BR Core HealthcareService: exige a organização que presta o serviço, a situação, o nome, a modalidade assistencial e o tipo de serviço. |
| [Vínculo do Profissional Mangará](StructureDefinition-practitioner-role-mangara.md) | Vínculo de um profissional com um estabelecimento no Mangará Digital: a ocupação (CBO) exercida, os serviços que presta (obrigatórios) e, quando houver, a agenda de atendimento. Especializa o BR Core PractitionerRole. |

### Structures: Extension Definitions 

These define constraints on FHIR data types for systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [Duração da consulta Mangará](StructureDefinition-duracao-consulta-mangara.md) | Duração padrão de cada consulta da agenda do profissional, em minutos (UCUM). |
| [Organização do autor do marcador](StructureDefinition-FlagAuthorOrganization.md) | Organização em nome da qual o marcador foi registrado: a unidade do profissional ou a instituição responsável pelo projeto. |
| [Pesquisa NPS expirada automaticamente](StructureDefinition-nps-flag-auto-expired.md) | Indica que o marcador da pesquisa NPS foi encerrado (`status = inactive`) por prazo, sem resposta. |

### Terminology: Value Sets 

These define sets of codes used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [Conduta do Atendimento Mangará](ValueSet-conduta-atendimento-mangara.md) | Conduta ao final do atendimento: o motivo de desfecho nacional (`BRMotivoDesfecho`), a conduta da teleconsultoria (`BRCondutaTeleconsultoria`) e a conduta da teleinterconsulta. |
| [Marcadores Mangará](ValueSet-marcadores-mangara.md) | Marcadores de questionário, elegibilidade, pesquisa de satisfação e registro administrativo, para `Flag.code`. Os marcadores de serviço usam o catálogo Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`). |
| [Modalidade do Atendimento Mangará](ValueSet-tipo-atendimento-mangara.md) | Modalidade do atendimento: as modalidades de telessaúde (`BRModalidadeTelessaude`) e os tipos de atendimento prestado (`BRAtendimentoPrestado`). |
| [Motivo do Cancelamento do Agendamento](ValueSet-motivo-cancelamento-agendamento.md) | Todos os códigos do CodeSystem Motivo do Cancelamento do Agendamento (`ReasonAusenciaTele`). |
| [Papel do Participante do Agendamento Mangará](ValueSet-participante-agendamento-mangara.md) | Papel do participante no agendamento: `PCT` (paciente) do `BRTipoParticipante`, os papéis de profissional do `BRResponsabilidadeParticipante` e os do CodeSystem Tipo de Participante Mangará. |
| [Papel do Participante do Atendimento Mangará](ValueSet-participante-atendimento-mangara.md) | Papel do profissional no atendimento: os códigos nacionais (`BRResponsabilidadeParticipante`) e os do CodeSystem Tipo de Participante Mangará. |
| [Projetos Mangará](ValueSet-projetos-mangara.md) | Projetos do Mangará Digital, para `Flag.category`. |
| [Serviço do Atendimento Mangará](ValueSet-servico-atendimento-mangara.md) | Serviço do atendimento: o catálogo de serviços Mangará e os serviços especializados nacionais (`BRServicoEspecializado`). |
| [Serviços Mangará](ValueSet-servicos-mangara.md) | Todos os códigos do CodeSystem Serviços Mangará (`HSL_Servicos`). |
| [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.md) | Subtipos de estabelecimento usados no Mangará Digital: o Distrito Sanitário Especial Indígena e o Polo-base, do CodeSystem nacional SubtipoEstabelecimento. |

### Terminology: Code Systems 

These define new code systems used by systems conforming to this implementation guide.

| | |
| :--- | :--- |
| [Conduta da Teleinterconsulta](CodeSystem-conduta-teleinterconsulta.md) | Conduta definida pelo especialista ao final de uma teleinterconsulta. |
| [Marcadores Mangará](CodeSystem-Mangara-Marcadores.md) | Marcadores de questionários respondidos e de elegibilidade do paciente nos projetos do Mangará Digital. Usado em `Flag.code`. |
| [Motivo do Cancelamento do Agendamento](CodeSystem-motivo-cancelamento-agendamento.md) | Motivos de cancelamento de um agendamento no Mangará Digital. |
| [Projetos Mangará](CodeSystem-Mangara-Projetos.md) | Projetos assistenciais do Mangará Digital. Usado em `Flag.category` para indicar o projeto a que o marcador pertence. |
| [Serviços Mangará](CodeSystem-HSL-Servicos.md) | Serviços oferecidos no Mangará Digital: atendimentos e grupos do APOST RAPS e do Acolhe Mais, telessaúde e navegação do cuidado. Usado em `HealthcareService.type` e copiado para o `serviceType` de Schedule, Slot e Appointment. |
| [Tipo de Participante Mangará](CodeSystem-tipo-participante.md) | Papéis de profissionais no atendimento que não constam do ValueSet nacional `BRResponsabilidadeParticipante`. |
| [Tipos de Marcador Mangará](CodeSystem-Mangara-TipoMarcador.md) | Marcadores de pesquisa de satisfação e de registro administrativo do Mangará Digital. Usado em `Flag.code`. |

### Example: Example Instances 

These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like.

| | |
| :--- | :--- |
| [Agenda do grupo terapêutico](Schedule-agenda-grupo-terapeutico.md) | Agenda de um grupo terapêutico: HealthcareService, Practitioner e PractitionerRole, na Atenção Psicossocial. |
| [Agenda do local](Schedule-agenda-colposcopia.md) | Agenda de colposcopia em uma unidade de saúde indígena: HealthcareService e Location. |
| [Agenda do profissional](Schedule-agenda-profissional.md) | Agenda de consulta de um profissional: HealthcareService, Practitioner e PractitionerRole, com serviceType e serviceCategory. |
| [Agendamento cancelado](Appointment-agendamento-cancelado.md) | Teleinterconsulta cancelada com o motivo codificado e em texto; o horário volta a ficar livre. |
| [Agendamento de grupo terapêutico](Appointment-agendamento-grupo-terapeutico.md) | Sessão de grupo atendida com dois pacientes, a profissional e o seu vínculo. |
| [Agendamento de teleinterconsulta](Appointment-agendamento-teleinterconsulta.md) | Teleinterconsulta agendada com especialista, solicitante e paciente, solicitação de origem, link da sala e motivo em CIAP-2. |
| [Atendimento da sessão de grupo](Encounter-atendimento-grupo-sessao.md) | Sessão de grupo terapêutico por teleconsulta, com subject para o Group dos participantes. |
| [Atendimento de teleinterconsulta](Encounter-atendimento-teleinterconsulta.md) | Teleinterconsulta com o profissional de referência, o especialista e um teleconsultor secundário, com motivo em CIAP-2 e conduta. |
| [Atendimento do participante do grupo](Encounter-atendimento-grupo-participante.md) | Atendimento de um paciente na sessão de grupo, com partOf para o atendimento da sessão. |
| [Bloqueio de agenda](Schedule-bloqueio-agenda.md) | Bloqueio da agenda de um profissional: Practitioner e PractitionerRole, sem HealthcareService. |
| [Bloqueio de feriado](Slot-horario-bloqueio-feriado.md) | Bloqueio da agenda (busy-unavailable) no feriado, sem serviço, com o motivo em comment. |
| [Enfermeira com nome social](Practitioner-profissional-enfermeira-nome-social.md) | Enfermeira com COREN e nome social (use = usual). |
| [Grupo terapêutico](Group-grupo-terapeutico.md) | Grupo de participantes de uma sessão de grupo terapêutico, apontado pelo atendimento da sessão. |
| [Local da unidade básica](Location-local-ubs.md) | Location da unidade básica de saúde. |
| [Local da unidade indígena](Location-local-ubsi.md) | Location da UBSI, com posição geográfica. |
| [Local do DSEI](Location-local-dsei.md) | Location do DSEI, com o serviço especializado 152. |
| [Local do Polo Base](Location-local-polo-base.md) | Location do Polo Base, com o serviço especializado 152. |
| [Marcador de grupo encerrado](Flag-marcador-grupo-terapeutico.md) | Marcador de serviço: participação em grupo terapêutico, com o número do grupo, o autor e a organização do autor. |
| [Marcador de pesquisa NPS expirada](Flag-marcador-nps-expirada.md) | Marcador de pesquisa NPS encerrado por prazo, com o token da pesquisa. |
| [Marcador de triagem respondida](Flag-marcador-triagem-apost.md) | Marcador de questionário: triagem do APOST RAPS respondida pelo paciente. |
| [Médico](Practitioner-profissional-medico.md) | Médico com CPF, CNS, CRM com UF e CBO, telefone e endereço profissional. |
| [Organização DSEI](Organization-organizacao-dsei.md) | Distrito Sanitário Especial Indígena com CNES e código do DSEI. |
| [Organização Polo Base](Organization-organizacao-polo-base.md) | Polo Base com código próprio e partOf para o DSEI. |
| [Organização unidade básica](Organization-organizacao-ubs.md) | Unidade básica de saúde com CNES, CNPJ, telefone e responsável administrativo. |
| [Organização unidade indígena](Organization-organizacao-ubsi.md) | Unidade básica de saúde indígena vinculada ao Polo Base pela extensão memberof. |
| [Paciente com CPF e CNS](Patient-paciente-cpf-cns.md) | Paciente identificado por CPF e CNS, com sexo ao nascer, identidade de gênero, raça/cor e a mãe em contact. |
| [Paciente com nome social](Patient-paciente-portal-nome-social.md) | Paciente com nome civil e nome social (use = usual), raça/cor e identidade de gênero. |
| [Paciente desativado por duplicidade](Patient-paciente-desativado-duplicidade.md) | Registro duplicado desativado (active = false) com link replaced-by para o cadastro que permanece. |
| [Paciente estrangeiro](Patient-paciente-estrangeiro.md) | Paciente estrangeiro residente no Brasil, identificado pelo CNS, com RNE/CRNM e passaporte como documentos complementares. |
| [Paciente identificado só pelo CNS](Patient-paciente-somente-cns.md) | Paciente sem CPF, identificado apenas pelo CNS. |
| [Paciente indígena com aldeia](Patient-paciente-indigena-aldeia.md) | Paciente indígena com etnia (povo-indigena-br-ips) e aldeia (br-core-address-aldeia) codificadas. |
| [Profissional de gestão inativo](Practitioner-profissional-gestor-inativo.md) | Profissional de gestão sem conselho, identificado só pelo CPF, com active = false. |
| [Serviço de colposcopia](HealthcareService-servico-colposcopia.md) | Procedimento da Tabela SUS prestado pelo DSEI em mais de um local. |
| [Serviço de grupo terapêutico](HealthcareService-servico-grupo-terapeutico.md) | Grupo presencial na Atenção Psicossocial, com CBO, local, telefone e horário. |
| [Serviço de teleinterconsulta](HealthcareService-servico-teleinterconsulta.md) | Serviço de telessaúde sem local, com o CNES da organização e e-mail. |
| [Solicitação de teleinterconsulta](ServiceRequest-solicitacao-teleinterconsulta.md) | Solicitação que origina o agendamento de teleinterconsulta (Appointment.basedOn). |
| [Vaga do grupo terapêutico](Slot-horario-grupo-terapeutico.md) | Vaga ocupada pela sessão do grupo terapêutico (status busy). |
| [Vaga livre](Slot-horario-livre.md) | Vaga livre de teleinterconsulta, com serviço, modalidade assistencial e tipo de agendamento. |
| [Vaga ocupada](Slot-horario-ocupado.md) | Vaga ocupada por um agendamento (status busy). |
| [Vínculo com agenda no DSEI](PractitionerRole-vinculo-enfermeira-agenda-dsei.md) | Vínculo com local, horários, bloqueio com fuso horário e duração da consulta. |
| [Vínculo do médico na unidade básica](PractitionerRole-vinculo-medico-ubs.md) | Vínculo ativo com CBO, início do vínculo e serviços de teleconsultoria e teleinterconsulta. |
| [Vínculo encerrado](PractitionerRole-vinculo-gestor-encerrado.md) | Vínculo inativo (active = false) com a data de encerramento em period.end. |
| [paciente-crianca-contatos](Patient-paciente-crianca-contatos.md) |  |
| [responsavel-legal-mae](RelatedPerson-responsavel-legal-mae.md) |  |
| [responsavel-legal-pai](RelatedPerson-responsavel-legal-pai.md) |  |

