### Escopo

Este perfil define como um paciente atendido no Mangará Digital é representado em FHIR. Ele especializa o BR Core Patient 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-patient`) e se aplica a todo cadastro de paciente criado ou alterado pelos sistemas do Mangará.

### Regras

| Elemento | Regra |
|---|---|
| `identifier` | CPF ou CNS obrigatório (ao menos um), conforme a invariante `br-core-pat-2` do BR Core. CPF com 11 dígitos, sem máscara e com zeros à esquerda, `use = official` e `type = v2-0203#TAX`. CNS com 15 dígitos, `use = official` e `type = v2-0203#HC`. O estrangeiro pode ter também o RNE/CRNM (`https://saude.gov.br/fhir/sid/rne`, `type = v2-0203#RNE`) e o passaporte (`http://hl7.org/fhir/sid/passport-BRA`, `type = v2-0203#PPN`), ambos com `use = official`. Esses documentos são complementares: não substituem o CPF ou o CNS. Outros identificadores não são previstos. |
| `gender` | Obrigatório. |
| Sexo ao nascer | Opcional, na extensão `sexo-nascimento-br-ips`. |
| Identidade de gênero | Extensão `identidade-genero-br-ips` do BR Core. Na instância, a URL é `http://hl7.org/fhir/StructureDefinition/patient-genderIdentity`. O código vem do CodeSystem nacional `https://terminologia.saude.gov.br/fhir/CodeSystem/BRIdentidadeGenero`, com `display` e `text` iguais ao display oficial (invariante `mangara-pat-identidade-genero`). |
| Raça/cor | Extensão `raca-br-ips`, com o ValueSet `BRRacaCor`. |
| Etnia e aldeia | Sempre codificadas: `povo-indigena-br-ips` (`BREtniaIndigena`) e `br-core-address-aldeia` (`BRAldeia`). Texto livre não é aceito. |
| `name` | Obrigatório, com `text` obrigatório. O nome civil tem `use = official`. O nome social é um segundo nome com `use = usual` (nunca `nickname`). |
| `active` | A ausência indica paciente ativo. `false` apenas em cadastros desativados por duplicidade, com `link` do tipo `replaced-by`. |
| `contact` | Dois tipos, distinguidos pelo `relationship` (ver [Contatos e responsável legal](#contatos-e-responsável-legal)): a **mãe** (`v3-RoleCode#MTH`, no máximo uma) e os **contatos de emergência** (`v2-0131#C`, vários, com telefone). Outros contatos não são registrados em `Patient.contact`. |
| `telecom` | Telefone e e-mail com vigência em `period` (ver [Histórico de endereço e contato](#histórico-de-endereço-e-contato)). |
| `address` | Com vigência em `period` (ver [Histórico de endereço e contato](#histórico-de-endereço-e-contato)). Conforme o BR Core. `state` com a **sigla da UF** em 2 letras maiúsculas (SP, PE, RJ). `city` com o nome do município; o código IBGE, quando informado, vai na extensão `br-core-address-municipio`. `postalCode` com 8 dígitos e `country` com o código ISO `BR`. |

### Histórico de endereço e contato

O endereço (`address`) e o telefone e o e-mail (`telecom`) do paciente guardam o histórico em `period`. Nenhum valor é sobrescrito nem removido.

| Situação | Como fica |
|---|---|
| Endereço, telefone ou e-mail informado pela primeira vez | Nova entrada com `period.start` = data e hora do cadastro |
| Valor alterado | A entrada vigente recebe `period.end` = data e hora da atualização, e o novo valor entra numa nova entrada com `period.start` igual a esse instante |
| Valor apagado | A entrada vigente recebe `period.end`; nenhuma entrada nova |
| Valor igual ao vigente | Nada muda |

- **Vigente** é a entrada sem `period.end`. O Mangará Digital exibe e edita apenas o endereço, o telefone e o e-mail vigentes.
- Qualquer mudança no endereço, mesmo de um só campo (por exemplo, o CEP ou a aldeia), encerra o endereço vigente e grava um novo endereço completo.
- As entradas vigentes vêm **antes** das encerradas, para que quem lê o primeiro endereço ou o primeiro telefone/e-mail receba o atual.
- `period.start` e `period.end` são `dateTime` com o fuso da plataforma (ex.: `2026-12-08T10:30:00-03:00`).
- Registros gravados antes desta regra receberam `period.start` igual à data de cadastro do paciente (`meta.lastUpdated` da versão 1 do recurso).
- A regra vale para `Patient.address` e `Patient.telecom`. Os telefones de `Patient.contact` e de `RelatedPerson` não usam vigência.

```json
"telecom": [
  { "system": "phone", "use": "mobile", "value": "81988887777", "period": { "start": "2026-12-08T10:30:00-03:00" } },
  { "system": "email", "value": "ana@exemplo.org", "period": { "start": "2025-03-01T08:00:00-03:00" } },
  { "system": "phone", "use": "mobile", "value": "81911112222", "period": { "start": "2025-03-01T08:00:00-03:00", "end": "2026-12-08T10:30:00-03:00" } }
]
```

### Contatos e responsável legal

| Quem | Onde | Regra |
|---|---|---|
| Mãe | `Patient.contact` e `RelatedPerson` | `Patient.contact` com um `relationship` `v3-RoleCode#MTH "mother"` (sem `v2-0131#C`) e `name.text`. No máximo uma (invariante `mangara-pat-mae-unica`). A mesma mãe também é um `RelatedPerson` do paciente com `relationship = v3-RoleCode#MTH`. |
| Contato de emergência | `Patient.contact` | Um `relationship` com `v2-0131#C "Emergency Contact"` e, se informado, um segundo `relationship` com o parentesco em `v3-RoleCode` (ex.: `FTH`, `GRMTH`, `FRND`). `name.text` e ao menos um telefone (`telecom.system = phone`) obrigatórios (invariante `mangara-pat-contato-emergencia-telefone`). Pode haver vários. |
| Responsável legal | `RelatedPerson` | `RelatedPerson` do paciente (perfil BR Core RelatedPerson) com dois `relationship`: `v3-RoleCode#GUARD "guardian"` e o parentesco em `v3-RoleCode`. Nome em `name.text` e CPF em `identifier` (`https://saude.gov.br/fhir/sid/cpf`, 11 dígitos). Pode haver vários. Removido, fica com `active = false`. Quando o responsável é a mãe, o mesmo `RelatedPerson` leva `GUARD` e `MTH`. |

Todo `Patient.contact` precisa ser a mãe ou um contato de emergência (invariante `mangara-pat-contato-tipo`).

No Mangará Digital, o paciente com **menos de 12 anos** tem ao menos um responsável legal com nome, CPF e parentesco. Essa regra é do cadastro e do Termo de Consentimento da teleinterconsulta: ela não é verificável no `Patient`, porque o responsável é outro recurso.

### Identidade de gênero

| Código | Display |
|---|---|
| `mulher-cisgenero` | Mulher cisgênero |
| `homem-cisgenero` | Homem cisgênero |
| `mulher-transgenero` | Mulher transgênero |
| `homem-transgenero` | Homem transgênero |
| `nao-binario` | Pessoa não binária |
| `travesti` | Travesti |
| `nao_declarar` | Prefiro não declarar |

### Conformidade com o BR Core

Três divergências dos pacotes nacionais afetam este perfil:

- O BR Core 1.7.1 vincula a identidade de gênero (binding *required*) ao ValueSet `BRIdentidadeGenero` 1.1.0, que lista códigos SNOMED CT. Este perfil adota os códigos do CodeSystem nacional `BRIdentidadeGenero` listados acima. Instâncias com identidade de gênero acusam erro de validação contra o BR Core até que o ValueSet nacional inclua esses códigos.
- O ValueSet `BRSexoNascimento` declara os displays "Feminino" e "Masculino" para os códigos de `administrative-gender`, cujos displays oficiais são "Female" e "Male". Use os displays oficiais do CodeSystem (`Female`, `Male`): com os displays do ValueSet, a instância acusa erro de validação.
- A fatia `registroEstrangeiro` do BR Core fixa o tipo `http://terminology.hl7.org/CodeSystem/v2-0203#RNE`, mas o código `RNE` não existe nesse CodeSystem nem no ValueSet `BRTipoDocumentoIndividuo`, ao qual o próprio BR Core vincula o tipo. Instâncias com RNE/CRNM seguem o BR Core e acusam erro de validação até a correção do pacote nacional.
