# Marcador de grupo encerrado - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Marcador de grupo encerrado**

## Example Flag: Marcador de grupo encerrado

Participação do paciente no grupo terapêutico 00100 do APOST RAPS, encerrada.



## Resource Content

```json
{
  "resourceType" : "Flag",
  "id" : "marcador-grupo-terapeutico",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"]
  },
  "extension" : [{
    "url" : "https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization",
    "valueReference" : {
      "reference" : "Organization/organizacao-ubs",
      "display" : "UBS CENTRO"
    }
  }],
  "identifier" : [{
    "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
    "value" : "GRRUTERAP"
  },
  {
    "system" : "https://mangara.hsl.org.br/fhir/sid/group-number",
    "value" : "00100"
  }],
  "status" : "inactive",
  "category" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos",
      "code" : "APOST",
      "display" : "APOST RAPS"
    }],
    "text" : "APOST RAPS"
  }],
  "code" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
      "code" : "GRRUTERAP",
      "display" : "Grupo Terapêutico APOST Raps"
    }],
    "text" : "Grupo Terapêutico"
  },
  "subject" : {
    "reference" : "Patient/paciente-portal-nome-social"
  },
  "period" : {
    "start" : "2026-10-05T09:00:00-03:00",
    "end" : "2026-12-07T10:30:00-03:00"
  },
  "author" : {
    "reference" : "Organization/organizacao-ubs",
    "display" : "UBS CENTRO"
  }
}

```
