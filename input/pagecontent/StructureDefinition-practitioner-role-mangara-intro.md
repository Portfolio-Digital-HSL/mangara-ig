### Escopo

Este perfil define como o vínculo de um [profissional](StructureDefinition-practitioner-mangara.html) com um [estabelecimento](StructureDefinition-organization-mangara.html) é representado em FHIR no Mangará Digital. Ele especializa o BR Core PractitionerRole 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-practitionerrole`).

Cada vínculo registra a ocupação (CBO) do profissional naquele estabelecimento e os serviços que ele presta ali. Quando o profissional atende com agenda, o vínculo também traz os horários, os bloqueios, o local e a duração da consulta. Um profissional pode ter mais de um vínculo com o mesmo estabelecimento, por exemplo um para os serviços de telessaúde e outro para uma agenda.

### Regras

| Elemento | Regra |
|---|---|
| `active` | Obrigatório (BR Core). O vínculo encerrado fica com `active = false`. |
| `period` | Obrigatório (BR Core), com `start` (início do vínculo). Quando a data de início não for conhecida, `start` recebe a data de criação do vínculo no Mangará Digital. O vínculo inativo tem também `end` (invariante `mangara-prr-inativo-com-fim`). |
| `practitioner` | Obrigatório (BR Core): referência a um [Profissional Mangará](StructureDefinition-practitioner-mangara.html). |
| `organization` | Obrigatório (BR Core): referência a uma [Organização Mangará](StructureDefinition-organization-mangara.html), com o nome em `display`. |
| `code` | Obrigatório (BR Core): exatamente um código CBO de 6 dígitos no CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`, com o `display` oficial: a ocupação exercida neste vínculo. Quando o vínculo não informa outra, usa-se a ocupação principal do profissional (`Practitioner.qualification`). Vale também para os vínculos com agenda. |
| `healthcareService` | Obrigatório: ao menos uma referência aos [serviços](StructureDefinition-healthcareservice-mangara.html) que o profissional presta ou de que participa no vínculo. O serviço pode ser do próprio estabelecimento ou de outra organização: nos serviços de telessaúde (Teleconsultoria e Teleinterconsulta), o profissional do estabelecimento solicitante aponta para o serviço da organização que presta a telessaúde. Vale também para os vínculos com agenda. |
| `location` | Local de atendimento da agenda, quando houver: referência a um [Local Mangará](StructureDefinition-location-mangara.html). |

### Agenda

Os elementos da agenda são opcionais e aparecem só nos vínculos em que o profissional atende com agenda.

| Elemento | Regra |
|---|---|
| Extensão [`duracao-consulta-mangara`](StructureDefinition-duracao-consulta-mangara.html) | Duração padrão de cada consulta: `valueQuantity` com um número inteiro de minutos, `system = http://unitsofmeasure.org` e `code = min`. |
| `availableTime` | Horários por dia da semana: `daysOfWeek`, `availableStartTime` e `availableEndTime`. As horas têm os segundos (`HH:MM:SS`, ex.: `08:00:00`), como exige o tipo `time` do FHIR. |
| `notAvailable` | Bloqueios (feriados, pausas, ausências), com `description` e `during`. As datas e horas de `during` têm o fuso horário (ex.: `2026-12-25T08:00:00-03:00`), como exige o tipo `dateTime` do FHIR. |

### Conformidade com o BR Core

O CodeSystem `BRCBO` está no pacote de terminologia 1.1.0 sem os conceitos (`content = not-present`). Por isso, o código e o `display` da ocupação não são verificados na validação.
