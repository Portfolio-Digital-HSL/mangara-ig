### Escopo

Este perfil define como um agendamento do Mangará Digital é representado em FHIR. Ele deriva do recurso `Appointment` do FHIR R4 e vale para todos os agendamentos: consultas individuais e sessões de grupo, teleinterconsultas (com o paciente), teleconsultorias (entre profissionais) e procedimentos.

Cada agendamento reserva um horário (`Slot`) de uma agenda (`Schedule`) e reúne o serviço de saúde agendado (`HealthcareService`), os profissionais e os pacientes. O atendimento realizado é um `Encounter` que aponta para o agendamento em `Encounter.appointment`.

### Regras

| Elemento | Regra |
|---|---|
| `status` | Ciclo de vida: `booked` → `fulfilled`, `noshow` ou `cancelled`. O agendamento com data passada não permanece `booked`. `entered-in-error` marca o registro feito por engano. |
| `cancelationReason` | Obrigatório no agendamento cancelado e proibido nos demais (invariantes `mangara-apt-cancelamento` e `mangara-apt-motivo-so-cancelado`). Código do CodeSystem [Motivo do Cancelamento do Agendamento](CodeSystem-motivo-cancelamento-agendamento.html), texto livre ou os dois. |
| `serviceCategory` | Obrigatório: a modalidade assistencial (`BRModalidadeAssistencial`) do serviço de saúde. |
| `serviceType` | Obrigatório, com um único `coding`: o serviço do catálogo [Serviços Mangará](CodeSystem-HSL-Servicos.html) ou, para procedimentos fora do catálogo, da Tabela SUS. Igual ao `type` do `HealthcareService` participante. |
| `appointmentType` | Obrigatório: `ROUTINE` ou `FOLLOWUP` (retorno), do CodeSystem `v2-0276`. |
| `reasonCode` | Opcional: código CIAP-2 com o texto, ou só o texto. |
| `start`, `end` | Obrigatórios, com segundos e fuso horário; `end` posterior a `start` (invariante `mangara-apt-periodo`). Iguais ao início e ao fim do horário reservado. |
| `minutesDuration` | Opcional. Quando informado, é igual à diferença entre `end` e `start`, em minutos. |
| `slot` | No máximo um. Obrigatório nos status `booked`, `arrived`, `checked-in`, `fulfilled` e `noshow` (invariante `mangara-apt-slot`). O horário fica `busy` enquanto o agendamento está ativo e volta a `free` no cancelamento. Um horário tem no máximo um agendamento não cancelado. |
| `created` | Obrigatório: quando o agendamento foi feito, antes de `start`. |
| `patientInstruction` | Na teleconsulta, o link da sala virtual; nos procedimentos, as orientações de preparo. |
| `basedOn` | A solicitação (`ServiceRequest`) que originou o agendamento, na telessaúde e nos procedimentos. |
| `supportingInformation` | Documentos de apoio e, na troca do profissional principal, o agendamento anterior. Sempre com `reference` (invariante `mangara-apt-informacao-referencia`). |
| `identifier` | Opcional: id da reunião Zoom (`https://mangara.hsl.org.br/fhir/sid/zoom-meeting-id`) ou número de acesso da lista de trabalho de exames (`https://mangara.hsl.org.br/fhir/NamingSystem/worklist-accession`). |
| `specialty`, `priority`, `reasonReference`, `requestedPeriod` | Não usados. |

### Participantes

| Participante | Regra |
|---|---|
| `HealthcareService` | Exatamente um (invariante `mangara-apt-servico`): o serviço agendado. `status = accepted`. |
| `Patient` ([Paciente Mangará](StructureDefinition-patient-mangara.html)) | Ao menos um; vários na sessão de grupo (invariante `mangara-apt-paciente`). A teleconsultoria (`TELCONSRAPS`, `TELECONSACOLHE`, `TELECONSTELENORDESTE`, `TELECONSCED`) é entre profissionais e pode não ter paciente. O paciente fica `needs-action` até confirmar presença e `accepted` depois. |
| `Practitioner` | O profissional que atende e, na telessaúde, o que solicitou. `status = accepted`. |
| `PractitionerRole` | O vínculo do profissional que participa, ao lado do `Practitioner`. |

`participant.type` é opcional. Quando informado, o paciente usa `PCT` do `BRTipoParticipante`; os profissionais usam `atendimento` ou `solicitante` do `BRResponsabilidadeParticipante`, ou `TECSEC` (teleconsultor secundário) do CodeSystem [Tipo de Participante Mangará](CodeSystem-tipo-participante.html).

### Conformidade com o BR Core

O perfil não deriva do BR Core Appointment 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-appointment`), porque ele só aceita `Patient`, `Practitioner` e `HealthcareService` em `participant.actor`, e os agendamentos do Mangará Digital trazem o vínculo do profissional (`PractitionerRole`). Nos demais elementos o perfil segue o BR Core: `serviceCategory` usa o `BRModalidadeAssistencial` e `participant.type` usa os códigos nacionais.

A invariante `app-4` do FHIR R4 compara o status com `no-show`, código que não existe no ValueSet `appointmentstatus` (o código é `noshow`). Por isso o motivo de cancelamento só é aceito no status `cancelled`.
