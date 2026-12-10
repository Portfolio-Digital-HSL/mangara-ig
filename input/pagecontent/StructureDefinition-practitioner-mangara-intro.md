### Escopo

Este perfil define como um profissional que atua no Mangará Digital é representado em FHIR. Ele especializa o BR Core Practitioner 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-practitioner`). Vale para os profissionais de saúde, como médicos, enfermeiros e psicólogos, e também para os profissionais de gestão e apoio, que não têm registro em conselho.

O vínculo do profissional com um estabelecimento, a ocupação nesse vínculo e a agenda ficam no [PractitionerRole](StructureDefinition-practitioner-role-mangara.html), não neste recurso.

### Regras

| Elemento | Regra |
|---|---|
| `identifier` | O CPF é obrigatório: 11 dígitos, sem máscara, `use = official` e `type = v2-0203#TAX`. O CNS é opcional: 15 dígitos, sem os espaços da exibição, e `type = v2-0203#HC`. Não são previstos outros identificadores além do CPF, do CNS e do registro no conselho. |
| `identifier` (conselho) | Opcional. O `system` vem do CodeSystem `BRConselhoProfissional` e nomeia o conselho e a UF, por exemplo `https://saude.gov.br/fhir/sid/crm-ba` e `https://saude.gov.br/fhir/sid/coren-am`. Nos conselhos regionais, o `system` nomeia a região, por exemplo `crn-pe-al-pb-rn`. O `system` sempre traz a UF (ou a região) do registro. O número é só o de inscrição, com dígitos: sem máscara nem pontos, sem o código do conselho antes de uma barra (em `06/12345`, o número é `12345`) e sem sufixo de categoria (`12345-F` grava `12345`). `use = official`, e o `type` é o da fatia do BR Core (tabela abaixo). |
| `active` | Obrigatório (BR Core). O profissional inativo fica com `active = false`. |
| `name` | Um nome civil (`use = official`) com `text`, que é obrigatório. Quando informados, `given` tem os prenomes e `family` o último sobrenome. O nome social, quando houver, vai num segundo nome com `use = usual`. |
| `telecom` | Obrigatório: ao menos um telefone (`system = phone`) e um e-mail (`system = email`), com `use = work`. O telefone tem só dígitos e o DDD (10 ou 11 dígitos). A invariante `mangara-telefone` é um aviso. |
| `gender` | Obrigatório. Quando o profissional não informa, o sexo pode ser obtido no CADSUS pelo CPF. |
| `birthDate` | Opcional. |
| `address` | Opcional. Endereço profissional com `use = work`. `state` tem a sigla da UF, `city` o nome do município (o código IBGE vai na extensão `br-core-address-municipio`), `postalCode` 8 dígitos e `country = BR`. |
| `qualification` | Opcional; quando informada, é uma só (o BR Core admite no máximo uma). Traz a ocupação principal: um código CBO de 6 dígitos no CodeSystem `https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO`, com o `display` oficial. A ocupação exercida em cada estabelecimento é obrigatória no [vínculo](StructureDefinition-practitioner-role-mangara.html) (`PractitionerRole.code`). O registro no conselho não vai em `qualification`. |
| `communication` | Idioma de atendimento: `urn:ietf:bcp:47#pt-BR`. |

### Conselho profissional

| Conselho | Fatia do BR Core | `type` | ValueSet do `system` |
|---|---|---|---|
| CRM | `identificadorMedico` | `v2-0203#MD` | `BRCRM` |
| COREN | `identificadorEnfermeiro` | `v2-0203#RN` | `BRCOREN` |
| CRO | `identificadorOdontologo` | `v2-0203#DDS` | `BRCRO` |
| CRF | `identificadorFarmaceutico` | `v2-0203#RPH` | `BRCRF` |
| CRP, CRESS, CREFITO, CRN, CREFONO | `identificadorOutrosProfissionais` | `v2-0203#RI` | `BROutrosProfissionais` |

Duas invariantes completam as fatias do BR Core:

- `mangara-pra-conselho-system`: o `system` traz o conselho e a UF (ou a região). Um `system` sem UF, como `https://saude.gov.br/fhir/sid/crm`, ou com códigos numéricos não é aceito.
- `mangara-pra-conselho-numero`: o número tem só dígitos. O código do conselho, a máscara e o sufixo de categoria não fazem parte do número.

### Conformidade com o BR Core

O CodeSystem `BRCBO` está no pacote de terminologia 1.1.0 sem os conceitos (`content = not-present`), e o ValueSet `BROcupacao` lista só parte da CBO. Por isso, o código e o `display` da ocupação não são verificados na validação.
