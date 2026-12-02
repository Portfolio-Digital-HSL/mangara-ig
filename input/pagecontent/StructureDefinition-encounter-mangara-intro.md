### Escopo

Este perfil define como um atendimento (contato assistencial) do Mangará Digital é representado em FHIR. Ele especializa o BR Core Encounter 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-encounter`).

Vale para:

- os atendimentos de telessaúde: teleconsulta, teleinterconsulta e teleconsultoria (síncrona ou assíncrona);
- as sessões de grupo terapêutico, com um atendimento para a sessão e um para cada participante;
- o atendimento psicossocial não remoto, registrado com o tipo de atendimento prestado.

O atendimento é ligado ao paciente ([Paciente Mangará](StructureDefinition-patient-mangara.html)), ao estabelecimento responsável ([Organização Mangará](StructureDefinition-organization-mangara.html)), aos profissionais e, quando houver, ao agendamento e à solicitação que o originaram.

### Regras

| Elemento | Regra |
|---|---|
| `status` | `finished` (realizado), `cancelled` (desmarcado ou não realizado) ou `in-progress` (em aberto). |
| `class` | Modalidade assistencial, do ValueSet nacional `BRModalidadeAssistencial` (binding *required*). Saúde mental usa `05` (Atenção Psicossocial); especialidade por telessaúde, `07` (Ambulatorial Especializada). |
| `type` | Obrigatório, um só. Atendimento remoto: código de `BRModalidadeTelessaude` (`Teleconsulta`, `Teleinterconsulta`, `teleconsultoria-sincrona`, `Teleconsultoria-assincrona`…). Atendimento não remoto: código de `BRAtendimentoPrestado`. ValueSet [Modalidade do Atendimento Mangará](ValueSet-tipo-atendimento-mangara.html). |
| `serviceType` | Obrigatório. O serviço do catálogo Mangará (CodeSystem `HSL_Servicos`), o mesmo do `HealthcareService`, da agenda e do agendamento. O atendimento psicossocial fora do catálogo usa `BRServicoEspecializado`. ValueSet [Serviço do Atendimento Mangará](ValueSet-servico-atendimento-mangara.html). |
| `priority` | Obrigatório (BR Core), do ValueSet nacional `BRCaraterAtendimento`. O atendimento agendado usa `03` (Consulta agendada). |
| `subject` | Obrigatório (BR Core). O paciente; na sessão de grupo, o `Group` dos participantes. |
| `partOf` | No atendimento de cada participante de um grupo, aponta para o atendimento da sessão; na teleinterconsulta derivada de outro atendimento, aponta para o atendimento de origem. O atendimento com `partOf` é sempre de um paciente (invariante `mangara-enc-grupo`). |
| `participant` | Cada profissional com o seu papel (`type`, obrigatório no BR Core): `atendimento`, `solicitante`, `alta`… de `BRResponsabilidadeParticipante`, ou `TECSEC` (teleconsultor secundário) do CodeSystem [Tipo de Participante Mangará](CodeSystem-tipo-participante.html). `individual` aponta para `Practitioner` ou `PractitionerRole`. |
| `appointment` / `basedOn` | O agendamento e a solicitação (por exemplo, o pedido de teleinterconsulta) que originaram o atendimento, quando houver. |
| `period` | Obrigatório (BR Core). `start` obrigatório, com fuso horário. `end` obrigatório no atendimento encerrado: a invariante `mangara-enc-fim` é um aviso. |
| `reasonCode` | Motivo do atendimento em CIAP-2 (`BRCIAP2`). |
| `diagnosis` | Condições registradas no atendimento, com `use` obrigatório (BR Core) do CodeSystem `diagnosis-role` (`CM` para comorbidade). |
| `hospitalization` | Procedência e conduta; não indica internação. `admitSource` de `BRProcedencia` (`09` Demanda espontânea ou `12` Demanda referenciada). `dischargeDisposition` é a conduta: ValueSet [Conduta do Atendimento Mangará](ValueSet-conduta-atendimento-mangara.html). |
| `serviceProvider` | Obrigatório (BR Core). O estabelecimento responsável pelo atendimento. |

### Conduta

A conduta (`hospitalization.dischargeDisposition`) depende da modalidade do atendimento:

| Atendimento | Vocabulário |
|---|---|
| Teleconsulta e grupo | `BRMotivoDesfecho` (ex.: `08` Retorno, `03` Encaminhamento, `01` Alta clínica) |
| Teleconsultoria | `BRCondutaTeleconsultoria` |
| Teleinterconsulta | [Conduta da Teleinterconsulta](CodeSystem-conduta-teleinterconsulta.html) |

### Sessão de grupo

| Atendimento | `subject` | `partOf` | Demais elementos |
|---|---|---|---|
| Sessão | `Group` dos participantes | — | Como em qualquer atendimento. |
| Participante | `Patient` | Atendimento da sessão | Como em qualquer atendimento, incluindo `priority` e `serviceProvider`; `status = cancelled` quando o paciente faltou. |

### Conformidade com o BR Core

- **`class`**: o BR Core vincula `class` ao ValueSet `ActEncounterCode` do HL7 (binding *extensible*), com `BRModalidadeAssistencial` como binding adicional. Este perfil exige a modalidade assistencial nacional, e o validador pode apontar que o código não pertence ao `ActEncounterCode`.
- **`hospitalization`**: o BR Core exige `admitSource` e `dischargeDisposition` quando `hospitalization` é informado. Por isso, o atendimento em aberto ou cancelado sem conduta não envia `hospitalization`.
- **Terminologias nacionais**: os CodeSystems nacionais usados aqui não trazem os conceitos no pacote de terminologia 1.1.0. O validador confere os códigos pelos ValueSets nacionais.
