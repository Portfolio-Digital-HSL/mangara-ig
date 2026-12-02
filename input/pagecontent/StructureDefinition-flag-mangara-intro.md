### Escopo

Este perfil define como um marcador da jornada do paciente nos projetos do Mangará Digital é representado em FHIR. O BR Core 1.7.1 não define perfil de Flag; este perfil especializa o recurso Flag do FHIR R4.

O marcador registra um fato da participação do paciente em um projeto, que o portal usa para conduzir o fluxo de atendimento. Não é usado para alertas clínicos. Há três famílias de marcador:

| Família | `code` | Exemplos |
|---|---|---|
| Questionário e elegibilidade | [Marcadores Mangará](CodeSystem-Mangara-Marcadores.html) | Triagem APOST respondida (`APOST-TRIAGEM`), questionários ESJ, elegibilidade para a AgSUS (`AGSUS-MIGRAR`). |
| Consulta e grupo | Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`) | Um marcador por consulta agendada ou por participação em grupo, com o código do serviço. |
| Pesquisa e registro administrativo | [Tipos de Marcador Mangará](CodeSystem-Mangara-TipoMarcador.html) | Pesquisa de satisfação pendente (`NPS`) e registro de mau uso do projeto (`MAU-USO-PROJETO`). |

### Regras

| Elemento | Regra |
|---|---|
| `status` | `active` enquanto o marcador vale; `inactive` quando é encerrado (consulta ou grupo cancelado ou encerrado, pesquisa respondida ou expirada), com `period.end`. |
| `category` | Obrigatório, com um `coding`: o projeto, do CodeSystem [Projetos Mangará](CodeSystem-Mangara-Projetos.html) (binding *extensible*). O registro `MAU-USO-PROJETO` usa `flag-category#admin`. |
| `code` | Obrigatório, com um único `coding` com `system`, `code` e `display`. O `system` é Marcadores Mangará, Tipos de Marcador Mangará ou Serviços Mangará (invariante `mangara-flag-code-sistema`); o ValueSet [Marcadores Mangará](ValueSet-marcadores-mangara.html) é vinculado com força *extensible*. `text` é livre: no `MAU-USO-PROJETO`, traz a justificativa do profissional. |
| `identifier` | O identificador-marcador repete o `code` (`system` = URL do CodeSystem, `value` = o código) e serve de chave de busca (invariante `mangara-flag-identificador-marcador`). Vínculos: `https://mangara.hsl.org.br/fhir/sid/appointment-id` (id lógico do Appointment, nas consultas), `.../sid/group-number` (número do grupo, 5 dígitos) e `.../sid/nps-token` (pesquisa NPS). Outros identificadores não são previstos (invariante `mangara-flag-identificador-sistemas`). |
| `subject` | O [Paciente Mangará](StructureDefinition-patient-mangara.html). Só a pesquisa NPS pode ter como `subject` o profissional solicitante (Practitioner), invariante `mangara-flag-subject`. |
| `period` | Obrigatório, com `start`. Início e fim com data, hora e fuso horário (`Z` ou `-03:00`), invariante `mangara-flag-periodo`. Questionário: início e fim do preenchimento. Elegibilidade: a partir de quando vale. Consulta: horário do agendamento. Grupo: primeiro e último encontro. Pesquisa: envio e encerramento. |
| `encounter` | Atendimento que originou a pesquisa NPS ou o registro `MAU-USO-PROJETO`. |
| `author` | Opcional: o profissional que registrou o marcador (Practitioner) ou a [Organização Mangará](StructureDefinition-organization-mangara.html) responsável (grupos). |
| extensão [Organização do autor](StructureDefinition-FlagAuthorOrganization.html) | Opcional: a Organização Mangará em nome da qual o marcador foi registrado, sempre com `reference`. |
| extensão [NPS expirada automaticamente](StructureDefinition-nps-flag-auto-expired.html) | Só no `NPS` com `status = inactive`, quando a pesquisa foi encerrada por prazo, sem resposta. |

### Terminologia

Os CodeSystems [Projetos Mangará](CodeSystem-Mangara-Projetos.html), [Marcadores Mangará](CodeSystem-Mangara-Marcadores.html) e [Tipos de Marcador Mangará](CodeSystem-Mangara-TipoMarcador.html) e as duas extensões mantêm as URLs em `https://mangara.hsl.org.br/fhir/`, que são as gravadas nos marcadores; por isso não seguem o canonical do guia.

### Conformidade com o BR Core

O BR Core 1.7.1 não tem perfil de Flag. Este perfil deriva do Flag do FHIR R4 e usa os perfis Mangará derivados do BR Core em `subject` (Paciente) e `author` (Organização).
