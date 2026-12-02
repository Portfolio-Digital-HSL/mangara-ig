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

## Marcador Mangará

Os pacientes e as organizações citados são os dos exemplos acima.

| Exemplo | O que mostra |
|---|---|
| [Triagem respondida](Flag-marcador-triagem-apost.html) | Marcador de questionário (`APOST-TRIAGEM`) com o período do preenchimento. |
| [Grupo encerrado](Flag-marcador-grupo-terapeutico.html) | Marcador de serviço (`HSL_Servicos`) com o número do grupo, `status = inactive`, autor e organização do autor. |
| [Pesquisa NPS expirada](Flag-marcador-nps-expirada.html) | Pesquisa NPS com o token, encerrada por prazo (`nps-flag-auto-expired`). |

## Boas práticas

- Manter exemplos coerentes com as cardinalidades dos perfis
- Usar valores terminológicos válidos
- Garantir que exemplos passem em validação
