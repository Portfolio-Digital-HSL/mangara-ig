### Escopo

Este perfil define um serviço de saúde oferecido no Mangará Digital: uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Ele especializa o BR Core HealthcareService 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-healthcareservice`).

O serviço é a base da agenda. O vínculo do profissional (`PractitionerRole.healthcareService`) diz quais serviços ele atende; a agenda (`Schedule.actor`) e o agendamento (`Appointment.participant.actor`) apontam para o serviço; e o tipo e a modalidade do serviço são copiados para o `serviceType` e o `serviceCategory` de Schedule, Slot e Appointment.

### Regras

| Elemento | Regra |
|---|---|
| `providedBy` | Obrigatório: a [Organização Mangará](StructureDefinition-organization-mangara.html) que presta o serviço. O nome do serviço é único dentro da organização. |
| `identifier` | Opcional. Quando informado, é o CNES da organização em `providedBy`: `system = https://saude.gov.br/fhir/sid/cnes`, 7 dígitos, `use = official` e `type = v2-0203#PRN`. |
| `active` | Obrigatório. Desativar o serviço não cancela os agendamentos já feitos. |
| `name` | Obrigatório: o nome exibido no portal e na agenda. |
| `category` | Obrigatório: a modalidade assistencial, do ValueSet `BRModalidadeAssistencial` (por exemplo `07`, Ambulatorial Especializada, ou `05`, Atenção Psicossocial). |
| `type` | Obrigatório, com um único `coding`: um código do CodeSystem [Serviços Mangará](CodeSystem-HSL-Servicos.html). Procedimentos sem código no catálogo usam a Tabela SUS (`BRTabelaSUS`), por exemplo `0211040029` (Colposcopia). O serviço que reúne os procedimentos de uma forma de organização da Tabela SUS usa a forma (`BRFormaOrganizacaoTabelaSUS`), por exemplo `021104` (Diagnóstico em ginecologia-obstetrícia). O código não muda depois de criado: outro tipo é outro serviço. |
| `specialty` | Opcional: a ocupação (CBO) que atende no serviço, sempre com `code`. |
| `location` | Opcional. Os serviços de telessaúde não têm local; um serviço presencial pode ser oferecido em várias [Locations](StructureDefinition-location-mangara.html). |
| `telecom` | Opcional: e-mail, telefone ou página, com `use = work`. Telefone só com dígitos, com DDD. |
| `appointmentRequired`, `availableTime`, `notAvailable`, `availabilityExceptions` | Opcionais. |

### Serviços Mangará

O CodeSystem [Serviços Mangará](CodeSystem-HSL-Servicos.html) (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) reúne os atendimentos e grupos do APOST RAPS e do Acolhe Mais, os pares de teleconsultoria e teleinterconsulta (APOST RAPS, Acolhe Mais, Telenordeste e CED) e a navegação do cuidado. A teleconsultoria acontece sem o paciente na chamada; a teleinterconsulta, com o paciente. O ValueSet [Serviços Mangará](ValueSet-servicos-mangara.html) inclui todos esses códigos e é vinculado a `type` com força *extensible*.

### Conformidade com o BR Core

- O BR Core sugere (binding *preferred*) o ValueSet `BRTipoEstabelecimentoSaude` para `category`. Este perfil usa a modalidade assistencial (`BRModalidadeAssistencial`), que descreve o serviço e não o estabelecimento.
- O BR Core dá como exemplo (binding *example*) o ValueSet `BRServicoEspecializado` para `type`. Este perfil vincula `type` ao catálogo de Serviços Mangará.
- A URL do CodeSystem Serviços Mangará não segue o canonical do guia, porque é a URL gravada nos serviços e copiada para agendas, horários e agendamentos.
