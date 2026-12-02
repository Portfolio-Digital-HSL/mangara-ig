### Escopo

Este perfil define como um horário de agenda do Mangará Digital é representado em FHIR. Cada horário pertence a uma agenda (`Schedule`) e é uma de duas coisas:

- **vaga de atendimento**: um intervalo em que o profissional ou o serviço atende, livre (`free`) ou ocupado por um agendamento (`busy`);
- **bloqueio**: um intervalo em que a agenda não atende, como feriado, ausência ou outra demanda (`busy-unavailable`).

O perfil deriva do recurso `Slot` do FHIR R4. Os vínculos de terminologia seguem o BR Core Slot 1.7.1, com a diferença descrita em [Conformidade com o BR Core](#conformidade-com-o-br-core).

### Regras

| Elemento | Regra |
|---|---|
| `schedule` | Obrigatório: a agenda do horário, como `Schedule/{id}`. |
| `status` | `free` (vaga livre), `busy` (vaga ocupada), `busy-unavailable` (bloqueio) ou `entered-in-error` (horário excluído da agenda). `busy-tentative` não é usado. |
| `start`, `end` | Obrigatórios, com segundos e fuso horário. `end` é posterior a `start` (invariante `mangara-slot-periodo`). A vaga dura o tempo da consulta; o bloqueio pode cobrir um ou mais dias. |
| `serviceType` | Um código do CodeSystem [Serviços Mangará](CodeSystem-HSL-Servicos.html), entre os serviços do HealthcareService da agenda (binding *extensible* ao ValueSet `servicos-mangara`). Cada `serviceType` tem um único `coding`. Uma vaga pode atender mais de um serviço, como a teleconsultoria e a teleinterconsulta do mesmo programa: nesse caso, há um `serviceType` para cada serviço. |
| `serviceCategory` | A modalidade assistencial do serviço, do ValueSet `BRModalidadeAssistencial` (binding *required*). Por exemplo, `07` (Ambulatorial Especializada) ou `05` (Atenção Psicossocial). |
| `appointmentType` | Do ValueSet `v2-0276` (binding *required*). A consulta agendada usa `ROUTINE`. |
| `comment` | O motivo do bloqueio ou uma observação sobre a vaga. Não deve conter dados do paciente. |
| `specialty`, `overbooked` | Não são usados. A especialidade é a do vínculo do profissional na agenda, e cada vaga recebe um único agendamento ativo. |

Fora dos bloqueios, `serviceType`, `serviceCategory` e `appointmentType` são obrigatórios (invariante `mangara-slot-servico`). O bloqueio não tem serviço: leva só a agenda, o intervalo, o status `busy-unavailable` e, de preferência, o motivo em `comment`.

### Horário e agendamento

O agendamento (`Appointment`) aponta para o horário em `Appointment.slot`. O status do horário acompanha o do agendamento:

| Agendamento | Horário |
|---|---|
| Marcado (`booked`), realizado (`arrived`, `fulfilled`) ou com falta do paciente (`noshow`) | `busy` |
| Cancelado (`cancelled`) | volta a `free` |
| Nenhum agendamento ativo | `free` (ou `busy-unavailable`, no bloqueio) |

Cada horário tem no máximo um agendamento ativo. Um horário `busy` sempre tem um agendamento ativo.

### Conformidade com o BR Core

O BR Core Slot 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-slot`) restringe `schedule` a referências ao BR Core Schedule. As agendas do Mangará Digital registram também o profissional e o local, o que o BR Core Schedule não aceita (ver o perfil de agenda). Um perfil derivado não pode ampliar os tipos de referência do perfil pai, por isso este perfil deriva do `Slot` base.

Os demais elementos seguem o BR Core. `serviceCategory` usa o ValueSet `BRModalidadeAssistencial`, e `appointmentType`, o `v2-0276`; aqui os dois vínculos passam de *preferred* a *required*. Em `serviceType`, o BR Core sugere (binding *preferred*) a Forma de Organização da Tabela SUS; o Mangará Digital usa o código do serviço (`HealthcareService.type`).
