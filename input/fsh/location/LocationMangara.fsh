Profile: LocationMangara
Parent: $BRCoreLocation
Id: location-mangara
Title: "Local Mangará"
Description: "Local físico de um estabelecimento de saúde do Mangará Digital. Especializa o BR Core Location: cada Organização Mangará tem exatamente uma Location, que repete o nome, o CNES, o endereço e a situação da organização."
* ^status = #draft
* ^experimental = false

// Identificador: o mesmo CNES da organização.
* identifier 1..1 MS
* identifier ^short = "CNES do estabelecimento"
* identifier ^comment = "O mesmo CNES da organização em `managingOrganization`. Para DSEI e Polo Base sem CNES, usa-se o identificador próprio da organização (`dsei` ou `polo-base`)."
* identifier.use 1..1 MS
* identifier.use = #official
* identifier.type 1..1 MS
* identifier.type = $v2-0203#PRN
* identifier.system 1..1 MS
* identifier.system ^comment = "`https://saude.gov.br/fhir/sid/cnes`, ou `https://saude.gov.br/fhir/sid/dsei` / `https://saude.gov.br/fhir/sid/polo-base` quando a organização não tem CNES."
* identifier.value 1..1 MS
* obeys mangara-loc-identificador

* status MS
* status ^comment = "Espelha `Organization.active`: `active` para organização ativa e `inactive` para organização inativa."
* name MS
* name ^comment = "O mesmo `name` da organização."
* alias MS

* mode 1..1 MS
* mode = #instance
* physicalType 1..1 MS
* physicalType = $location-physical-type#bu "Building"

* type MS
* type from $BRServicoEspecializado (required)
* type ^short = "Serviço especializado oferecido"
* type ^comment = "Opcional. Só códigos do ValueSet `BRServicoEspecializado` (ex.: `152`, Atenção à saúde de populações indígenas). Procedimentos (SIGTAP) não são registrados aqui."

* telecom MS

* address 1..1 MS
* address ^comment = "O mesmo endereço da organização: `use = work` e `type = physical`."
* address.city MS
* address.city ^comment = "Nome do município. O código IBGE vai na extensão `municipio`, nunca em `city`."
* address.city obeys mangara-end-cidade-nome
* address.state MS
* address.state ^comment = "Sigla da UF com 2 letras maiúsculas (ex.: AM)."
* address.state obeys mangara-end-uf
* address.postalCode obeys mangara-end-cep
* address.country ^comment = "Código ISO 3166 do país. Usar `BR`."
* address.country obeys mangara-end-pais

* position MS
* position ^comment = "Latitude e longitude do estabelecimento (WGS84), como constam no CNES. Opcional: gravado sempre que o CNES tiver as coordenadas."

* managingOrganization 1..1 MS
* managingOrganization only Reference(OrganizationMangara)
* managingOrganization ^short = "Organização do local"
* managingOrganization ^comment = "A organização de que esta Location é o local físico. Cada organização tem uma única Location; a organização que ainda não tem Location ganha uma, com o nome, o endereço e as coordenadas do CNES."

Invariant: mangara-loc-identificador
Description: "O identificador é o CNES (7 dígitos) ou, sem CNES, o código do DSEI ou do Polo Base."
Expression: "identifier.where(system = 'https://saude.gov.br/fhir/sid/cnes').all(value.matches('^[0-9]{7}$')) and identifier.all(system = 'https://saude.gov.br/fhir/sid/cnes' or system = 'https://saude.gov.br/fhir/sid/dsei' or system = 'https://saude.gov.br/fhir/sid/polo-base')"
Severity: #error
