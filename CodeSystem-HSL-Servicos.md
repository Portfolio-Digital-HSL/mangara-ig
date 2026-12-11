# Serviços Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Serviços Mangará**

## CodeSystem: Serviços Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:HSL_Servicos |

 
Serviços oferecidos no Mangará Digital: atendimentos e grupos do APOST RAPS e do Acolhe Mais, telessaúde e navegação do cuidado. Usado em `HealthcareService.type` e copiado para o `serviceType` de Schedule, Slot e Appointment. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [Serviços Mangará](ValueSet-servicos-mangara.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "HSL-Servicos",
  "url" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos",
  "version" : "0.1.0",
  "name" : "HSL_Servicos",
  "title" : "Serviços Mangará",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-11T12:25:28+00:00",
  "publisher" : "Hospital Sírio-Libanês",
  "contact" : [{
    "name" : "Hospital Sírio-Libanês",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.hsl.org.br"
    }]
  }],
  "description" : "Serviços oferecidos no Mangará Digital: atendimentos e grupos do APOST RAPS e do Acolhe Mais, telessaúde e navegação do cuidado. Usado em `HealthcareService.type` e copiado para o `serviceType` de Schedule, Slot e Appointment.",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 23,
  "concept" : [{
    "code" : "APOSTRI",
    "display" : "Triagem APOST RAPS",
    "definition" : "Triagem inicial do programa APOST RAPS."
  },
  {
    "code" : "APOSTACO",
    "display" : "Consulta de Acolhimento APOST RAPS",
    "definition" : "Acolhimento do programa APOST RAPS."
  },
  {
    "code" : "INDIBREV",
    "display" : "Consulta Individual TO APOST Raps",
    "definition" : "Consulta individual de terapia ocupacional no APOST RAPS."
  },
  {
    "code" : "INDIPSICO",
    "display" : "Consulta Individual Psicologia APOST RAPS",
    "definition" : "Consulta individual de psicologia no APOST RAPS."
  },
  {
    "code" : "ATENDSS",
    "display" : "Atendimento de serviço social APOST Raps",
    "definition" : "Consulta individual de serviço social no APOST RAPS."
  },
  {
    "code" : "MFC",
    "display" : "Consulta de Medicina de Família e Comunidade",
    "definition" : "Consulta de medicina de família e comunidade no APOST RAPS."
  },
  {
    "code" : "PSIQUI",
    "display" : "Consulta de Psiquiatria APOST Raps",
    "definition" : "Consulta psiquiátrica."
  },
  {
    "code" : "ENCERRAMENTO",
    "display" : "Consulta de Encerramento Apost Raps",
    "definition" : "Último atendimento do roteiro APOST RAPS."
  },
  {
    "code" : "PSICOEDU",
    "display" : "Grupo de Vínculo APOST Raps",
    "definition" : "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
  },
  {
    "code" : "GRRUTERAP",
    "display" : "Grupo Terapêutico APOST Raps",
    "definition" : "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
  },
  {
    "code" : "GRUFAM",
    "display" : "Grupo Familiar",
    "definition" : "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
  },
  {
    "code" : "GRUMOTIV",
    "display" : "Grupo Motivacional",
    "definition" : "Grupo de vínculo (atendimento coletivo) do APOST RAPS."
  },
  {
    "code" : "TELCONSRAPS",
    "display" : "Teleconsultoria APOST RAPS",
    "definition" : "Teleconsultoria do APOST RAPS, sem o paciente na chamada."
  },
  {
    "code" : "TELEICRAPS",
    "display" : "Teleinterconsulta APOST Raps",
    "definition" : "Teleinterconsulta do APOST RAPS, com o paciente na chamada."
  },
  {
    "code" : "CICLOSACO",
    "display" : "Consulta de Acolhimento Acolhe Mais",
    "definition" : "Acolhimento e triagem do Acolhe Mais."
  },
  {
    "code" : "INDCICLOS",
    "display" : "Consulta Individual Acolhe Mais",
    "definition" : "Consulta individual do Acolhe Mais."
  },
  {
    "code" : "TELECONSACOLHE",
    "display" : "Teleconsultoria Acolhe Mais",
    "definition" : "Teleconsultoria do Acolhe Mais, sem o paciente na chamada."
  },
  {
    "code" : "TELEICACOLHE",
    "display" : "Teleinterconsulta Acolhe Mais",
    "definition" : "Teleinterconsulta do Acolhe Mais, com o paciente na chamada."
  },
  {
    "code" : "TELECONSTELENORDESTE",
    "display" : "Teleconsultoria Telenordeste",
    "definition" : "Teleconsultoria do Telenordeste, sem o paciente na chamada."
  },
  {
    "code" : "TELEICTELENORDESTE",
    "display" : "Teleinterconsulta Telenordeste",
    "definition" : "Teleinterconsulta do Telenordeste, com o paciente na chamada."
  },
  {
    "code" : "TELECONSCED",
    "display" : "Teleconsultoria CED",
    "definition" : "Teleconsultoria do CED, sem o paciente na chamada."
  },
  {
    "code" : "TELEICCED",
    "display" : "Teleinterconsulta CED",
    "definition" : "Teleinterconsulta do CED, com o paciente na chamada."
  },
  {
    "code" : "NAVEGACAO",
    "display" : "Navegação de Cuidado",
    "definition" : "Navegação do cuidado do paciente."
  }]
}

```
