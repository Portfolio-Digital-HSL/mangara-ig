// Extensões do marcador (Flag). As URLs são as gravadas pelo portal; por isso não
// seguem o canonical do guia.

Extension: FlagAuthorOrganization
Id: FlagAuthorOrganization
Title: "Organização do autor do marcador"
Description: "Organização em nome da qual o marcador foi registrado: a unidade do profissional ou a instituição responsável pelo projeto."
* ^url = "https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization"
* ^status = #draft
* ^experimental = false
* ^context[0].type = #element
* ^context[0].expression = "Flag"
* value[x] only Reference(OrganizationMangara)
* valueReference 1..1
* valueReference.reference 1..1
* valueReference ^comment = "Referência à Organização Mangará, com `reference`. O `display` com o nome da organização é opcional."

Extension: NpsExpiradaAutomaticamente
Id: nps-flag-auto-expired
Title: "Pesquisa NPS expirada automaticamente"
Description: "Indica que o marcador da pesquisa NPS foi encerrado (`status = inactive`) por prazo, sem resposta."
* ^url = "https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired"
* ^status = #draft
* ^experimental = false
* ^context[0].type = #element
* ^context[0].expression = "Flag"
* value[x] only boolean
* valueBoolean 1..1
