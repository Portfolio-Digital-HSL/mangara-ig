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
| `contact` | No máximo um, sempre a **mãe**: `relationship = v3-RoleCode#MTH` e nome obrigatório. A mãe também é registrada como `RelatedPerson` com `relationship = v3-RoleCode#MTH`. Outros contatos, como o de emergência, não são registrados em `Patient.contact`. |
| `address` | Conforme o BR Core. `state` com a **sigla da UF** em 2 letras maiúsculas (SP, PE, RJ). `city` com o nome do município; o código IBGE, quando informado, vai na extensão `br-core-address-municipio`. `postalCode` com 8 dígitos e `country` com o código ISO `BR`. |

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
