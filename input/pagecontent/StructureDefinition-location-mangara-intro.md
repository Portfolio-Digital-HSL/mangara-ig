### Escopo

Este perfil define o local físico de um estabelecimento de saúde do Mangará Digital. Ele especializa o BR Core Location 1.7.1 (`https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-location`).

Cada [Organização Mangará](StructureDefinition-organization-mangara.html) tem exatamente uma Location, criada e atualizada junto com ela. A Location repete o nome, o identificador, o endereço e a situação da organização.

### Regras

| Elemento | Regra |
|---|---|
| `managingOrganization` | Obrigatório: a organização de que esta Location é o local. Uma Location por organização; a organização que ainda não tem Location ganha uma, com o nome, o endereço e as coordenadas do CNES. |
| `identifier` | Exatamente um: o CNES da organização, com `use = official` e `type = v2-0203#PRN`. Para DSEI ou Polo Base sem CNES, o código próprio da organização (`dsei` ou `polo-base`), com o mesmo `use` e `type` (invariante `mangara-loc-identificador`). |
| `status` | Espelha `Organization.active`: `active` ou `inactive`. |
| `name` | O mesmo `name` da organização. |
| `mode` | Sempre `instance`. |
| `physicalType` | Sempre `location-physical-type#bu` (Building). |
| `type` | Opcional. Só códigos do ValueSet `BRServicoEspecializado`, por exemplo `152` (Atenção à saúde de populações indígenas) no DSEI e no Polo Base. Procedimentos (SIGTAP) não são registrados em `Location.type`. |
| `address` | Obrigatório: o mesmo endereço da organização, com as mesmas regras de formato (sigla da UF, município pelo nome, CEP com 8 dígitos, `country = BR`). |
| `position` | Opcional: latitude e longitude (WGS84) do CNES, gravadas sempre que o CNES as tiver. |
