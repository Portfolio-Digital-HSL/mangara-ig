### Escopo

Este perfil define como um paciente atendido no Mangará Digital é representado em FHIR. Ele especializa o BR Core Patient 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-patient`) e se aplica a todo cadastro de paciente criado ou alterado pelos sistemas do Mangará.

### Regras

| Elemento | Regra |
|---|---|
| `identifier` | CPF ou CNS obrigatório (ao menos um), conforme a invariante `br-core-pat-2` do BR Core. CPF com 11 dígitos, sem máscara e com zeros à esquerda, `use = official` e `type = v2-0203#TAX`. CNS com 15 dígitos, `use = official` e `type = v2-0203#HC`. O estrangeiro pode ter também o RNE/CRNM (`https://saude.gov.br/fhir/sid/rne`, sem `type`; ver a nota de conformidade) e o passaporte (`http://hl7.org/fhir/sid/passport-BRA`, `type = v2-0203#PPN`), ambos com `use = official`. Esses documentos são complementares: não substituem o CPF ou o CNS. Outros identificadores não são previstos. |
| `gender` | Obrigatório. |
| Sexo ao nascer | Opcional, na extensão `sexo-nascimento-br-ips`. O código vem de `administrative-gender`; o rótulo em português vai em `text`, nunca em `coding.display`. Ver a nota de conformidade. |
| Identidade de gênero | Extensão `identidade-genero-br-ips` do BR Core. Na instância, a URL é `http://hl7.org/fhir/StructureDefinition/patient-genderIdentity`. O código vem do CodeSystem nacional `https://terminologia.saude.gov.br/fhir/CodeSystem/BRIdentidadeGenero`, com `display` e `text` iguais ao display oficial. A invariante `mangara-pat-identidade-genero` exige ao menos uma codificação desse CodeSystem e admite uma segunda ao lado dela. |
| Raça/cor | Extensão `raca-br-ips`, com o ValueSet `BRRacaCor`. |
| Etnia e aldeia | Sempre codificadas: `povo-indigena-br-ips` (`BREtniaIndigena`) e `br-core-address-aldeia` (`BRAldeia`). Texto livre não é aceito. |
| `name` | Obrigatório, com `text` obrigatório. O nome civil tem `use = official`. O nome social é um segundo nome com `use = usual` (nunca `nickname`). |
| `active` | A ausência indica paciente ativo. `false` apenas em cadastros desativados por duplicidade, com `link` do tipo `replaced-by`. |
| `contact` | Dois tipos, distinguidos pelo `relationship` (ver [Contatos e responsável legal](#contatos-e-responsável-legal)): a **mãe** (`v3-RoleCode#MTH`, no máximo uma) e os **contatos de emergência** (`v2-0131#C`, vários, com telefone). Outros contatos não são registrados em `Patient.contact`. |
| `address` | Conforme o BR Core. `state` com a **sigla da UF** em 2 letras maiúsculas (SP, PE, RJ). `city` com o nome do município; o código IBGE, quando informado, vai na extensão `br-core-address-municipio`. `postalCode` com 8 dígitos e `country` com o código ISO `BR`. |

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

Três divergências dos pacotes nacionais afetam este perfil. As de sexo ao nascer e de RNE/CRNM estão contornadas neste guia; a de identidade de gênero ainda impede a validação e depende de correção no pacote nacional:

- O BR Core 1.7.1 vincula a identidade de gênero (binding *required*) ao ValueSet `BRIdentidadeGenero` 1.1.0, que lista códigos SNOMED CT. Este perfil adota os códigos do CodeSystem nacional `BRIdentidadeGenero` listados acima. Instâncias com identidade de gênero acusam erro de validação contra o BR Core até que o ValueSet nacional inclua esses códigos.
- O ValueSet `BRSexoNascimento` declara os displays "Feminino" e "Masculino" para os códigos de `administrative-gender`, cujos displays oficiais são "Female" e "Male". Um `display` só é válido se constar do CodeSystem, e não do ValueSet, de modo que esses rótulos não podem ser usados em `coding.display`. Este perfil omite o `display` e registra o rótulo em português em `CodeableConcept.text`, que é texto livre. As instâncias validam.
- A fatia `registroEstrangeiro` do BR Core fixa o tipo `http://terminology.hl7.org/CodeSystem/v2-0203#RNE`, mas o código `RNE` não existe nesse CodeSystem nem no ValueSet `BRTipoDocumentoIndividuo`, ao qual o próprio BR Core vincula o tipo com binding *required*. Enquanto o `type` estiver preenchido, nenhuma instância da fatia valida. Como `type` é opcional (0..1), este perfil o omite no RNE/CRNM: o `system` `https://saude.gov.br/fhir/sid/rne` já identifica o documento sem ambiguidade. As instâncias validam. O passaporte não é afetado, pois `PPN` existe no `v2-0203` e consta do ValueSet.
