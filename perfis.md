# Perfis - v0.1.0

* [**Table of Contents**](toc.md)
* **Perfis**

## Perfis

### Perfis

Esta seção reúne os perfis FHIR definidos no guia.

#### Perfis disponíveis

| | | |
| :--- | :--- | :--- |
| [Paciente Mangará](StructureDefinition-patient-mangara.md) | BR Core Patient 1.7.1 | Paciente atendido no Mangará Digital. |
| [Organização Mangará](StructureDefinition-organization-mangara.md) | BR Core Organization 1.7.1 | Estabelecimento de saúde, DSEI ou Polo Base. |
| [Local Mangará](StructureDefinition-location-mangara.md) | BR Core Location 1.7.1 | Local físico de um estabelecimento, um por organização. |
| [Profissional Mangará](StructureDefinition-practitioner-mangara.md) | BR Core Practitioner 1.7.1 | Profissional de saúde ou de gestão, identificado pelo CPF. |
| [Vínculo do Profissional Mangará](StructureDefinition-practitioner-role-mangara.md) | BR Core PractitionerRole 1.7.1 | Vínculo do profissional com um estabelecimento: ocupação, serviços e agenda. |
| [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.md) | BR Core HealthcareService 1.7.1 | Serviço oferecido por uma organização: consulta, grupo, telessaúde ou procedimento. |
| [Agenda Mangará](StructureDefinition-schedule-mangara.md) | Schedule (segue o BR Core Schedule 1.7.1) | Agenda de um serviço, profissional ou local. |
| [Horário de Agenda Mangará](StructureDefinition-slot-mangara.md) | Slot | Vaga de atendimento ou bloqueio de uma agenda. |
| [Agendamento Mangará](StructureDefinition-appointment-mangara.md) | Appointment | Agendamento de consulta, grupo, telessaúde ou procedimento. |
| [Atendimento Mangará](StructureDefinition-encounter-mangara.md) | BR Core Encounter 1.7.1 | Atendimento: telessaúde, sessão de grupo e atendimento psicossocial. |
| [Marcador Mangará](StructureDefinition-flag-mangara.md) | Flag (FHIR R4) | Marcador da jornada do paciente nos projetos: questionário, elegibilidade, consulta, grupo, pesquisa NPS. |

#### Terminologias

| | |
| :--- | :--- |
| [Serviços Mangará (CodeSystem)](CodeSystem-HSL-Servicos.md) | Catálogo de serviços usado em`HealthcareService.type`. |
| [Serviços Mangará (ValueSet)](ValueSet-servicos-mangara.md) | Todos os códigos do catálogo de serviços. |
| [Subtipo de Estabelecimento Mangará](ValueSet-subtipo-estabelecimento-mangara.md) | Subtipos DSEI e Polo Base, usados em`Organization`. |

#### Para cada perfil, documentar

* Objetivo do perfil
* Base (`Parent`) e restrições aplicadas
* Elementos obrigatórios
* Cardinalidades relevantes
* Vínculos com terminologias e extensões
* Exemplos de instância válidos

