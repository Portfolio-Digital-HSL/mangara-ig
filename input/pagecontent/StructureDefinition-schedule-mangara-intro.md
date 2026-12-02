### Escopo

Este perfil define a agenda do Mangará Digital: o período em que um serviço de saúde, um profissional ou um local oferece horários. Os horários da agenda são recursos `Slot` que apontam para ela em `Slot.schedule`.

O perfil deriva do recurso `Schedule` do FHIR R4 e segue o BR Core Schedule 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-schedule`), com a diferença descrita em [Conformidade com o BR Core](#conformidade-com-o-br-core).

Há quatro tipos de agenda, que se distinguem pelos participantes (`actor`):

| Agenda | `actor` | Observação |
|---|---|---|
| Do profissional | HealthcareService + Practitioner + PractitionerRole | Horários de um profissional em um ou mais serviços. |
| De grupo | HealthcareService | Atividade coletiva, sem profissional fixo. O `comment` traz o nome do grupo. |
| Do local | HealthcareService + Location | Procedimento oferecido em um local, por exemplo colposcopia em uma unidade de saúde indígena. |
| Bloqueio de agenda | Practitioner + PractitionerRole | Período em que o profissional não atende. `comment = 'Bloqueio de Agenda'`, sem HealthcareService e sem `serviceType`. |

### Regras

| Elemento | Regra |
|---|---|
| `active` | Obrigatório. `false` indica agenda cancelada ou desativada. O vencimento é dado por `planningHorizon.end`: uma agenda vencida pode continuar com `active = true`. |
| `actor` | Uma das combinações da tabela acima (invariantes `mangara-sch-servico`, `mangara-sch-profissional`, `mangara-sch-local`). Pode haver mais de um HealthcareService, mas no máximo um Practitioner, um PractitionerRole e um Location (`mangara-sch-unicos`). |
| `actor` (coerência) | O PractitionerRole é do Practitioner da agenda e lista os HealthcareService da agenda em `healthcareService`. A Location está em `HealthcareService.location`. Os serviços e o papel referenciados estão ativos enquanto a agenda estiver ativa. |
| `actor.display` | Opcional. Quando informado, é o nome atual do recurso referenciado. |
| `serviceType` | Opcional. Quando informado, repete o `type` de cada HealthcareService da agenda, com o código do CodeSystem Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) ou da Tabela SUS (`mangara-sch-servicetype-sistema`). |
| `serviceCategory` | Informado junto com `serviceType` (`mangara-sch-categoria`): a modalidade assistencial (`BRModalidadeAssistencial`), por exemplo `07` (Ambulatorial Especializada). |
| `specialty` | Não usado. |
| `planningHorizon` | Obrigatório, com `start` e `end`, data e hora com fuso horário. |
| `comment` | `Bloqueio de Agenda` no bloqueio do profissional; texto livre nas demais agendas. |

### Conformidade com o BR Core

O BR Core Schedule 1.7.1 restringe `actor` a referências ao BR Core HealthcareService. O Mangará Digital registra também o profissional (Practitioner e PractitionerRole) e o local (Location) na agenda, como prevê o recurso `Schedule` do FHIR. Como um perfil derivado não pode ampliar os tipos de referência do perfil pai, este perfil deriva do `Schedule` base.

Os demais elementos seguem o BR Core: `actor` é obrigatório e Must Support, `serviceCategory` usa o ValueSet `BRModalidadeAssistencial` e `specialty`, o `BROcupacao`. Em `serviceType`, o BR Core sugere (binding *preferred*) a Forma de Organização da Tabela SUS; o Mangará Digital usa o código do serviço (`HealthcareService.type`). Uma agenda só com HealthcareService, sem profissional nem local (a agenda de grupo), é conforme aos dois perfis.
