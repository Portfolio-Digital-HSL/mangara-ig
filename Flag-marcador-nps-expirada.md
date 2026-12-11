# Marcador de pesquisa NPS expirada - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Marcador de pesquisa NPS expirada**

## Example Flag: Marcador de pesquisa NPS expirada

Pesquisa NPS do Telenordeste encerrada por prazo, sem resposta.



## Resource Content

```json
{
  "resourceType" : "Flag",
  "id" : "marcador-nps-expirada",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"]
  },
  "extension" : [{
    "url" : "https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired",
    "valueBoolean" : true
  }],
  "identifier" : [{
    "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador",
    "value" : "NPS"
  },
  {
    "system" : "https://mangara.hsl.org.br/fhir/sid/nps-token",
    "value" : "3f2b8c1e-0d4a-4e6b-9a71-5c2e8f0b1d93"
  }],
  "status" : "inactive",
  "category" : [{
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos",
      "code" : "TELENORDESTE",
      "display" : "Telenordeste"
    }],
    "text" : "Telenordeste"
  }],
  "code" : {
    "coding" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador",
      "code" : "NPS",
      "display" : "Pesquisa NPS"
    }],
    "text" : "Pesquisa NPS"
  },
  "subject" : {
    "reference" : "Patient/paciente-somente-cns"
  },
  "period" : {
    "start" : "2026-09-25T12:09:22Z",
    "end" : "2026-10-02T12:09:22Z"
  }
}

```
