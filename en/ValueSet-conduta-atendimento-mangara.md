# Conduta do Atendimento Mangará - v0.1.0

## ValueSet: Conduta do Atendimento Mangará 

 **References** 

* [Atendimento Mangará](StructureDefinition-encounter-mangara.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (Unsupported Code System Version)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "conduta-atendimento-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/conduta-atendimento-mangara",
  "version" : "0.1.0",
  "name" : "CondutaAtendimentoMangaraVS",
  "title" : "Conduta do Atendimento Mangará",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14T10:18:28+00:00",
  "publisher" : "Hospital Sírio-Libanês",
  "contact" : [{
    "name" : "Hospital Sírio-Libanês",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.hsl.org.br"
    }]
  }],
  "description" : "Conduta ao final do atendimento: o motivo de desfecho nacional (`BRMotivoDesfecho`), a conduta da teleconsultoria (`BRCondutaTeleconsultoria`) e a conduta da teleinterconsulta.",
  "compose" : {
    "include" : [{
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRMotivoDesfecho"]
    },
    {
      "valueSet" : ["https://terminologia.saude.gov.br/fhir/ValueSet/BRCondutaTeleconsultoria"]
    },
    {
      "system" : "https://mangaradigital.org/fhir/mangara/CodeSystem/conduta-teleinterconsulta"
    }]
  }
}

```
