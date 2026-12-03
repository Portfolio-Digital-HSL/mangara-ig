# Vínculo do médico na unidade básica - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Vínculo do médico na unidade básica**

## Example PractitionerRole: Vínculo do médico na unidade básica

Vínculo ativo do médico com a unidade básica, com os serviços de teleconsultoria e teleinterconsulta.



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "vinculo-medico-ubs",
  "meta" : {
    "profile" : ["https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"]
  },
  "active" : true,
  "period" : {
    "start" : "2026-03-02"
  },
  "practitioner" : {
    "reference" : "Practitioner/profissional-medico",
    "display" : "Carlos Eduardo Pereira Lima"
  },
  "organization" : {
    "reference" : "Organization/organizacao-ubs",
    "display" : "UBS CENTRO"
  },
  "code" : [{
    "coding" : [{
      "system" : "https://terminologia.saude.gov.br/fhir/CodeSystem/BRCBO",
      "code" : "225142",
      "display" : "MEDICO DA ESTRATEGIA DE SAUDE DA FAMILIA"
    }],
    "text" : "MEDICO DA ESTRATEGIA DE SAUDE DA FAMILIA"
  }],
  "healthcareService" : [{
    "display" : "Teleconsultoria"
  },
  {
    "display" : "Teleinterconsulta"
  }]
}

```
