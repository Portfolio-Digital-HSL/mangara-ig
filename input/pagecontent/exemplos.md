# Exemplos

## Objetivo

Demonstrar instâncias válidas para apoiar implementação e testes.

## Paciente Mangará

Todos os dados pessoais dos exemplos (nomes, CPF, CNS, contatos e endereço) são fictícios.

| Exemplo | O que mostra |
|---|---|
| [Paciente com nome social](Patient-paciente-portal-nome-social.html) | Nome social (`use = usual`), raça/cor e identidade de gênero. |
| [Paciente com CPF e CNS](Patient-paciente-cpf-cns.html) | CPF, CNS, sexo ao nascer, identidade de gênero e a mãe em `contact`. |
| [Indígena com aldeia](Patient-paciente-indigena-aldeia.html) | Povo indígena codificado e aldeia no endereço. |
| [Somente CNS](Patient-paciente-somente-cns.html) | Paciente sem CPF, identificado só pelo CNS. |
| [Estrangeiro](Patient-paciente-estrangeiro.html) | Estrangeiro com CNS, RNE/CRNM e passaporte. |
| [Criança com contatos](Patient-paciente-crianca-contatos.html) | Menor de 12 anos com a mãe e dois contatos de emergência (`v2-0131#C` + parentesco). |
| [Desativado por duplicidade](Patient-paciente-desativado-duplicidade.html) | `active = false` com `link` `replaced-by` para o cadastro que permanece. |

## Responsável legal

| Exemplo | O que mostra |
|---|---|
| [Mãe e responsável legal](RelatedPerson-responsavel-legal-mae.html) | `RelatedPerson` com `GUARD` e `MTH`: a mãe que também é responsável legal. |
| [Pai e responsável legal](RelatedPerson-responsavel-legal-pai.html) | `RelatedPerson` com `GUARD` e `FTH`, nome e CPF. |

Os exemplos com identidade de gênero, sexo ao nascer ou RNE/CRNM acusam as divergências dos pacotes nacionais descritas em [Conformidade com o BR Core](StructureDefinition-patient-mangara.html#conformidade-com-o-br-core).

## Organização e Local Mangará

Nomes, códigos e contatos dos exemplos são fictícios. Cada organização tem a sua Location.

| Exemplo | O que mostra |
|---|---|
| [DSEI](Organization-organizacao-dsei.html) / [local](Location-local-dsei.html) | Subtipo `DSEI` com CNES e código do DSEI. |
| [Polo Base](Organization-organizacao-polo-base.html) / [local](Location-local-polo-base.html) | Subtipo `PoloBase`, código do Polo Base e `partOf` para o DSEI. |
| [Unidade indígena](Organization-organizacao-ubsi.html) / [local](Location-local-ubsi.html) | UBSI vinculada ao Polo Base pela extensão `memberof`, com posição geográfica no local. |
| [Unidade básica](Organization-organizacao-ubs.html) / [local](Location-local-ubs.html) | Estabelecimento com CNES, CNPJ, telefone e responsável administrativo. |

Os exemplos com subtipo acusam o aviso descrito em [Conformidade com o BR Core](StructureDefinition-organization-mangara.html#conformidade-com-o-br-core).

## Agendamento Mangará

Os profissionais, serviços, horários e solicitações referenciados nos exemplos são fictícios.

| Exemplo | O que mostra |
|---|---|
| [Teleinterconsulta](Appointment-agendamento-teleinterconsulta.html) | Agendamento `booked` com especialista e solicitante, paciente `PCT`, solicitação em `basedOn`, link da sala em `patientInstruction` e motivo em CIAP-2. |
| [Grupo terapêutico](Appointment-agendamento-grupo-terapeutico.html) | Sessão de grupo `fulfilled` com dois pacientes, a profissional e o seu vínculo. |
| [Cancelado](Appointment-agendamento-cancelado.html) | Teleinterconsulta `cancelled` com o motivo codificado e em texto; o horário volta a `free`. |

## Boas práticas

- Manter exemplos coerentes com as cardinalidades dos perfis
- Usar valores terminológicos válidos
- Garantir que exemplos passem em validação
