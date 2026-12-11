# Exemplos - v0.1.0

* [**Table of Contents**](toc.md)
* **Exemplos**

## Exemplos

### Exemplos

#### Objetivo

Demonstrar instâncias válidas para apoiar implementação e testes.

#### Paciente Mangará

Todos os dados pessoais dos exemplos (nomes, CPF, CNS, contatos e endereço) são fictícios.

| | |
| :--- | :--- |
| [Paciente com nome social](Patient-paciente-portal-nome-social.md) | Nome social (`use = usual`), raça/cor e identidade de gênero. |
| [Paciente com CPF e CNS](Patient-paciente-cpf-cns.md) | CPF, CNS, sexo ao nascer, identidade de gênero e a mãe em`contact`. |
| [Indígena com aldeia](Patient-paciente-indigena-aldeia.md) | Povo indígena codificado e aldeia no endereço. |
| [Somente CNS](Patient-paciente-somente-cns.md) | Paciente sem CPF, identificado só pelo CNS. |
| [Estrangeiro](Patient-paciente-estrangeiro.md) | Estrangeiro com CNS, RNE/CRNM e passaporte. |
| [Criança com contatos](Patient-paciente-crianca-contatos.md) | Menor de 12 anos com a mãe e dois contatos de emergência (`v2-0131#C`+ parentesco). |
| [Desativado por duplicidade](Patient-paciente-desativado-duplicidade.md) | `active = false`com`link``replaced-by`para o cadastro que permanece. |

#### Responsável legal

| | |
| :--- | :--- |
| [Mãe e responsável legal](RelatedPerson-responsavel-legal-mae.md) | `RelatedPerson`com`GUARD`e`MTH`: a mãe que também é responsável legal. |
| [Pai e responsável legal](RelatedPerson-responsavel-legal-pai.md) | `RelatedPerson`com`GUARD`e`FTH`, nome e CPF. |

Os exemplos com identidade de gênero, sexo ao nascer ou RNE/CRNM acusam as divergências dos pacotes nacionais descritas em [Conformidade com o BR Core](StructureDefinition-patient-mangara.md#conformidade-com-o-br-core).

#### Organização e Local Mangará

Nomes, códigos e contatos dos exemplos são fictícios. Cada organização tem a sua Location.

| | |
| :--- | :--- |
| [DSEI](Organization-organizacao-dsei.md)/[local](Location-local-dsei.md) | Subtipo`DSEI`com CNES e código do DSEI. |
| [Polo Base](Organization-organizacao-polo-base.md)/[local](Location-local-polo-base.md) | Subtipo`PoloBase`, código do Polo Base e`memberOf`para o DSEI. |
| [Unidade indígena](Organization-organizacao-ubsi.md)/[local](Location-local-ubsi.md) | UBSI vinculada ao Polo Base pela extensão`memberof`, com posição geográfica no local. |
| [Unidade básica](Organization-organizacao-ubs.md)/[local](Location-local-ubs.md) | Estabelecimento com CNES, CNPJ, telefone e responsável administrativo. |

Os exemplos com subtipo acusam o aviso descrito em [Conformidade com o BR Core](StructureDefinition-organization-mangara.md#conformidade-com-o-br-core).

#### Profissional Mangará

Nomes, documentos e contatos dos exemplos são fictícios.

| | |
| :--- | :--- |
| [Médico](Practitioner-profissional-medico.md) | CPF, CNS, CRM com UF, CBO, telefone, e-mail e endereço profissional. |
| [Enfermeira com nome social](Practitioner-profissional-enfermeira-nome-social.md) | COREN com UF e nome social (`use = usual`). |
| [Profissional de gestão inativo](Practitioner-profissional-gestor-inativo.md) | CPF sem conselho, com`active = false`. |

#### Vínculo do Profissional Mangará

Os vínculos usam os profissionais, as organizações e os locais dos exemplos acima.

| | |
| :--- | :--- |
| [Médico na unidade básica](PractitionerRole-vinculo-medico-ubs.md) | Vínculo ativo com CBO, início e serviços de telessaúde. |
| [Enfermeira com agenda no DSEI](PractitionerRole-vinculo-enfermeira-agenda-dsei.md) | Agenda: local, horários, bloqueio com fuso e duração da consulta. |
| [Vínculo encerrado](PractitionerRole-vinculo-gestor-encerrado.md) | `active = false`com`period.end`. |

#### Serviço de Saúde Mangará

Nomes, códigos e contatos dos exemplos são fictícios.

| | |
| :--- | :--- |
| [Teleinterconsulta](HealthcareService-servico-teleinterconsulta.md) | Serviço de telessaúde, sem local, com o CNES da organização e e-mail. |
| [Grupo terapêutico](HealthcareService-servico-grupo-terapeutico.md) | Grupo presencial na Atenção Psicossocial, com CBO, local, telefone e horário. |
| [Colposcopia](HealthcareService-servico-colposcopia.md) | Procedimento da Tabela SUS prestado pelo DSEI em mais de um local. |

#### Agenda Mangará

Nomes e identificadores dos exemplos são fictícios.

| | |
| :--- | :--- |
| [Agenda do profissional](Schedule-agenda-profissional.md) | HealthcareService, Practitioner e PractitionerRole, com`serviceType`e`serviceCategory`. |
| [Agenda do local](Schedule-agenda-colposcopia.md) | Colposcopia em uma unidade indígena: HealthcareService e Location. |
| [Agenda do grupo terapêutico](Schedule-agenda-grupo-terapeutico.md) | Grupo na Atenção Psicossocial: HealthcareService, Practitioner e PractitionerRole. |
| [Bloqueio de agenda](Schedule-bloqueio-agenda.md) | Practitioner e PractitionerRole, sem HealthcareService, com`comment = 'Bloqueio de Agenda'`. |

#### Horário de Agenda Mangará

Agendas e horários dos exemplos são fictícios.

| | |
| :--- | :--- |
| [Vaga livre](Slot-horario-livre.md) | `free`, com serviço, modalidade assistencial e`appointmentType``ROUTINE`. |
| [Vaga ocupada](Slot-horario-ocupado.md) | `busy`: vaga com agendamento ativo. |
| [Vaga do grupo terapêutico](Slot-horario-grupo-terapeutico.md) | `busy`: vaga ocupada pela sessão do grupo. |
| [Bloqueio de feriado](Slot-horario-bloqueio-feriado.md) | `busy-unavailable`, sem serviço, com o motivo em`comment`. |

#### Agendamento Mangará

Os profissionais, serviços, horários e solicitações referenciados nos exemplos são fictícios.

| | |
| :--- | :--- |
| [Teleinterconsulta](Appointment-agendamento-teleinterconsulta.md) | Agendamento`booked`com especialista e solicitante, paciente`PCT`, solicitação em`basedOn`, link da sala em`patientInstruction`e motivo em CIAP-2. |
| [Grupo terapêutico](Appointment-agendamento-grupo-terapeutico.md) | Sessão de grupo`fulfilled`com dois pacientes, a profissional e o seu vínculo. |
| [Cancelado](Appointment-agendamento-cancelado.md) | Teleinterconsulta`cancelled`com o motivo codificado e em texto; o horário volta a`free`. |

#### Atendimento Mangará

Nomes e números dos profissionais são fictícios. Os atendimentos apontam para os pacientes e a organização de exemplo.

| | |
| :--- | :--- |
| [Teleinterconsulta](Encounter-atendimento-teleinterconsulta.md) | Modalidade`07`,`type = Teleinterconsulta`, profissionais`atendimento`,`solicitante`e`TECSEC`, motivo em CIAP-2 e conduta da teleinterconsulta. |
| [Sessão de grupo](Encounter-atendimento-grupo-sessao.md)/[grupo](Group-grupo-terapeutico.md) | Grupo terapêutico:`subject`para o`Group`dos participantes. |
| [Participante do grupo](Encounter-atendimento-grupo-participante.md) | Atendimento do paciente na sessão, com`partOf`para o atendimento da sessão. |

#### Marcador Mangará

Os pacientes e as organizações citados são os dos exemplos acima.

| | |
| :--- | :--- |
| [Triagem respondida](Flag-marcador-triagem-apost.md) | Marcador de questionário (`APOST-TRIAGEM`) com o período do preenchimento. |
| [Grupo encerrado](Flag-marcador-grupo-terapeutico.md) | Marcador de serviço (`HSL_Servicos`) com o número do grupo,`status = inactive`, autor e organização do autor. |
| [Pesquisa NPS expirada](Flag-marcador-nps-expirada.md) | Pesquisa NPS com o token, encerrada por prazo (`nps-flag-auto-expired`). |

#### Boas práticas

* Manter exemplos coerentes com as cardinalidades dos perfis
* Usar valores terminológicos válidos
* Garantir que exemplos passem em validação

