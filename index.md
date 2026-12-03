# Home - v0.1.0

* [**Table of Contents**](toc.md)
* **Home**

## Home

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/ImplementationGuide/org.mangaradigital.fhir.mangara | *Version*:0.1.0 |
| Draft as of 2026-12-03 | *Computable Name*:MangaraIG |

### MangaraIG

Guia de Implementação FHIR da Mangara Digital (HSL).

#### Visão Geral

Este guia descreve os perfis, extensões, exemplos e regras de conformidade utilizados nas integrações FHIR do projeto.

#### Conteúdo

* [Sobre o Guia](sobre-o-guia.md)
* [Escopo e Casos de Uso](escopo-e-casos-de-uso.md)
* [Perfis](perfis.md)
* [Extensões](extensoes.md)
* [Exemplos](exemplos.md)
* [Conformidade e Validação](conformidade-e-validacao.md)
* [Versionamento e Mudanças](versionamento-e-mudancas.md)



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "org.mangaradigital.fhir.mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ImplementationGuide/org.mangaradigital.fhir.mangara",
  "version" : "0.1.0",
  "name" : "MangaraIG",
  "status" : "draft",
  "date" : "2026-12-03T10:15:30+00:00",
  "publisher" : "Hospital Sírio-Libanês",
  "contact" : [{
    "name" : "Hospital Sírio-Libanês",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.hsl.org.br"
    }]
  }],
  "packageId" : "org.mangaradigital.fhir.mangara",
  "license" : "CC0-1.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7tx",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
    }],
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.1"
  },
  {
    "id" : "br_gov_saude_br_core_fhir",
    "uri" : "https://br-core.saude.gov.br/fhir/ImplementationGuide/br.gov.saude.br-core.fhir",
    "packageId" : "br.gov.saude.br-core.fhir",
    "version" : "1.7.1"
  },
  {
    "id" : "br_gov_saude_ips_fhir",
    "uri" : "https://ips.saude.gov.br/fhir/ImplementationGuide/br.gov.saude.ips.fhir",
    "packageId" : "br.gov.saude.ips.fhir",
    "version" : "1.0.0"
  },
  {
    "id" : "br_gov_saude_terminologia_fhir",
    "uri" : "https://terminologia.saude.gov.br/fhir/ImplementationGuide/br.gov.saude.terminologia.fhir",
    "packageId" : "br.gov.saude.terminologia.fhir",
    "version" : "1.1.0"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.1"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2026+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "pin-canonicals"
      },
      {
        "url" : "value",
        "valueString" : "pin-multiples"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/CodeSystem/TipoParticipante"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/CodeSystem/ReasonAusenciaTele"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/StructureDefinition/FlagAuthorOrganization"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://mangara.hsl.org.br/fhir/StructureDefinition/nps-flag-auto-expired"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "https://mangaradigital.org/fhir/mangara/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Schedule"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Schedule-agenda-grupo-terapeutico.html"
      }],
      "reference" : {
        "reference" : "Schedule/agenda-grupo-terapeutico"
      },
      "name" : "Agenda do grupo terapêutico",
      "description" : "Agenda de um grupo terapêutico: HealthcareService, Practitioner e PractitionerRole, na Atenção Psicossocial.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Schedule"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Schedule-agenda-colposcopia.html"
      }],
      "reference" : {
        "reference" : "Schedule/agenda-colposcopia"
      },
      "name" : "Agenda do local",
      "description" : "Agenda de colposcopia em uma unidade de saúde indígena: HealthcareService e Location.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Schedule"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Schedule-agenda-profissional.html"
      }],
      "reference" : {
        "reference" : "Schedule/agenda-profissional"
      },
      "name" : "Agenda do profissional",
      "description" : "Agenda de consulta de um profissional: HealthcareService, Practitioner e PractitionerRole, com serviceType e serviceCategory.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-schedule-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/schedule-mangara"
      },
      "name" : "Agenda Mangará",
      "description" : "Agenda de um serviço de saúde, de um profissional ou de um local no Mangará Digital. Define quem a agenda atende (serviço, profissional e local), o período coberto e o serviço oferecido. Segue o BR Core Schedule, exceto por aceitar profissional e local em `actor`.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Appointment"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Appointment-agendamento-cancelado.html"
      }],
      "reference" : {
        "reference" : "Appointment/agendamento-cancelado"
      },
      "name" : "Agendamento cancelado",
      "description" : "Teleinterconsulta cancelada com o motivo codificado e em texto; o horário volta a ficar livre.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Appointment"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Appointment-agendamento-grupo-terapeutico.html"
      }],
      "reference" : {
        "reference" : "Appointment/agendamento-grupo-terapeutico"
      },
      "name" : "Agendamento de grupo terapêutico",
      "description" : "Sessão de grupo atendida com dois pacientes, a profissional e o seu vínculo.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Appointment"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Appointment-agendamento-teleinterconsulta.html"
      }],
      "reference" : {
        "reference" : "Appointment/agendamento-teleinterconsulta"
      },
      "name" : "Agendamento de teleinterconsulta",
      "description" : "Teleinterconsulta agendada com especialista, solicitante e paciente, solicitação de origem, link da sala e motivo em CIAP-2.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/appointment-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-appointment-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/appointment-mangara"
      },
      "name" : "Agendamento Mangará",
      "description" : "Agendamento de um atendimento no Mangará Digital: consulta individual, sessão de grupo, teleinterconsulta, teleconsultoria ou procedimento. Exige o serviço, a modalidade assistencial, o tipo de agendamento, o horário, o serviço de saúde e o paciente (exceto na teleconsultoria), o horário de agenda reservado e o motivo do cancelamento.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-atendimento-grupo-sessao.html"
      }],
      "reference" : {
        "reference" : "Encounter/atendimento-grupo-sessao"
      },
      "name" : "Atendimento da sessão de grupo",
      "description" : "Sessão de grupo terapêutico por teleconsulta, com subject para o Group dos participantes.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-atendimento-teleinterconsulta.html"
      }],
      "reference" : {
        "reference" : "Encounter/atendimento-teleinterconsulta"
      },
      "name" : "Atendimento de teleinterconsulta",
      "description" : "Teleinterconsulta com o profissional de referência, o especialista e um teleconsultor secundário, com motivo em CIAP-2 e conduta.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-atendimento-grupo-participante.html"
      }],
      "reference" : {
        "reference" : "Encounter/atendimento-grupo-participante"
      },
      "name" : "Atendimento do participante do grupo",
      "description" : "Atendimento de um paciente na sessão de grupo, com partOf para o atendimento da sessão.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/encounter-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-encounter-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/encounter-mangara"
      },
      "name" : "Atendimento Mangará",
      "description" : "Atendimento (contato assistencial) realizado no Mangará Digital: teleconsulta, teleinterconsulta, teleconsultoria, sessão de grupo terapêutico ou atendimento psicossocial acompanhado pela equipe. Especializa o BR Core Encounter: fixa a modalidade assistencial em `class`, a modalidade do atendimento em `type`, o serviço do catálogo Mangará em `serviceType` e a conduta ao final do atendimento.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Schedule"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Schedule-bloqueio-agenda.html"
      }],
      "reference" : {
        "reference" : "Schedule/bloqueio-agenda"
      },
      "name" : "Bloqueio de agenda",
      "description" : "Bloqueio da agenda de um profissional: Practitioner e PractitionerRole, sem HealthcareService.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/schedule-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Slot"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Slot-horario-bloqueio-feriado.html"
      }],
      "reference" : {
        "reference" : "Slot/horario-bloqueio-feriado"
      },
      "name" : "Bloqueio de feriado",
      "description" : "Bloqueio da agenda (busy-unavailable) no feriado, sem serviço, com o motivo em comment.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-conduta-teleinterconsulta.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/conduta-teleinterconsulta"
      },
      "name" : "Conduta da Teleinterconsulta",
      "description" : "Conduta definida pelo especialista ao final de uma teleinterconsulta.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-conduta-atendimento-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/conduta-atendimento-mangara"
      },
      "name" : "Conduta do Atendimento Mangará",
      "description" : "Conduta ao final do atendimento: o motivo de desfecho nacional (`BRMotivoDesfecho`), a conduta da teleconsultoria (`BRCondutaTeleconsultoria`) e a conduta da teleinterconsulta.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-duracao-consulta-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/duracao-consulta-mangara"
      },
      "name" : "Duração da consulta Mangará",
      "description" : "Duração padrão de cada consulta da agenda do profissional, em minutos (UCUM).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-profissional-enfermeira-nome-social.html"
      }],
      "reference" : {
        "reference" : "Practitioner/profissional-enfermeira-nome-social"
      },
      "name" : "Enfermeira com nome social",
      "description" : "Enfermeira com COREN e nome social (use = usual).",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Group"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Group-grupo-terapeutico.html"
      }],
      "reference" : {
        "reference" : "Group/grupo-terapeutico"
      },
      "name" : "Grupo terapêutico",
      "description" : "Grupo de participantes de uma sessão de grupo terapêutico, apontado pelo atendimento da sessão.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-slot-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/slot-mangara"
      },
      "name" : "Horário de Agenda Mangará",
      "description" : "Horário de uma agenda do Mangará Digital: vaga de atendimento (livre ou ocupada) ou bloqueio (feriado, ausência, outra demanda). Exige, fora dos bloqueios, o serviço do catálogo Mangará, a modalidade assistencial e o tipo de agendamento.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-local-ubs.html"
      }],
      "reference" : {
        "reference" : "Location/local-ubs"
      },
      "name" : "Local da unidade básica",
      "description" : "Location da unidade básica de saúde.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-local-ubsi.html"
      }],
      "reference" : {
        "reference" : "Location/local-ubsi"
      },
      "name" : "Local da unidade indígena",
      "description" : "Location da UBSI, com posição geográfica.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-local-dsei.html"
      }],
      "reference" : {
        "reference" : "Location/local-dsei"
      },
      "name" : "Local do DSEI",
      "description" : "Location do DSEI, com o serviço especializado 152.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-local-polo-base.html"
      }],
      "reference" : {
        "reference" : "Location/local-polo-base"
      },
      "name" : "Local do Polo Base",
      "description" : "Location do Polo Base, com o serviço especializado 152.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/location-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-location-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/location-mangara"
      },
      "name" : "Local Mangará",
      "description" : "Local físico de um estabelecimento de saúde do Mangará Digital. Especializa o BR Core Location: cada Organização Mangará tem exatamente uma Location, que repete o nome, o CNES, o endereço e a situação da organização.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Flag"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Flag-marcador-grupo-terapeutico.html"
      }],
      "reference" : {
        "reference" : "Flag/marcador-grupo-terapeutico"
      },
      "name" : "Marcador de grupo encerrado",
      "description" : "Marcador de serviço: participação em grupo terapêutico, com o número do grupo, o autor e a organização do autor.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Flag"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Flag-marcador-nps-expirada.html"
      }],
      "reference" : {
        "reference" : "Flag/marcador-nps-expirada"
      },
      "name" : "Marcador de pesquisa NPS expirada",
      "description" : "Marcador de pesquisa NPS encerrado por prazo, com o token da pesquisa.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Flag"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Flag-marcador-triagem-apost.html"
      }],
      "reference" : {
        "reference" : "Flag/marcador-triagem-apost"
      },
      "name" : "Marcador de triagem respondida",
      "description" : "Marcador de questionário: triagem do APOST RAPS respondida pelo paciente.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/flag-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-flag-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/flag-mangara"
      },
      "name" : "Marcador Mangará",
      "description" : "Marcador da jornada do paciente nos projetos do Mangará Digital: questionário respondido, elegibilidade, consulta ou grupo do serviço, pesquisa de satisfação pendente ou registro administrativo. Especializa o Flag do FHIR R4, pois o BR Core não define perfil de Flag.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-marcadores-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/marcadores-mangara"
      },
      "name" : "Marcadores Mangará",
      "description" : "Marcadores de questionário, elegibilidade, pesquisa de satisfação e registro administrativo, para `Flag.code`. Os marcadores de serviço usam o catálogo Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-Mangara-Marcadores.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/Mangara-Marcadores"
      },
      "name" : "Marcadores Mangará",
      "description" : "Marcadores de questionários respondidos e de elegibilidade do paciente nos projetos do Mangará Digital. Usado em `Flag.code`.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-tipo-atendimento-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/tipo-atendimento-mangara"
      },
      "name" : "Modalidade do Atendimento Mangará",
      "description" : "Modalidade do atendimento: as modalidades de telessaúde (`BRModalidadeTelessaude`) e os tipos de atendimento prestado (`BRAtendimentoPrestado`).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-motivo-cancelamento-agendamento.html"
      }],
      "reference" : {
        "reference" : "ValueSet/motivo-cancelamento-agendamento"
      },
      "name" : "Motivo do Cancelamento do Agendamento",
      "description" : "Todos os códigos do CodeSystem Motivo do Cancelamento do Agendamento (`ReasonAusenciaTele`).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-motivo-cancelamento-agendamento.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/motivo-cancelamento-agendamento"
      },
      "name" : "Motivo do Cancelamento do Agendamento",
      "description" : "Motivos de cancelamento de um agendamento no Mangará Digital.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-profissional-medico.html"
      }],
      "reference" : {
        "reference" : "Practitioner/profissional-medico"
      },
      "name" : "Médico",
      "description" : "Médico com CPF, CNS, CRM com UF e CBO, telefone e endereço profissional.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-FlagAuthorOrganization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/FlagAuthorOrganization"
      },
      "name" : "Organização do autor do marcador",
      "description" : "Organização em nome da qual o marcador foi registrado: a unidade do profissional ou a instituição responsável pelo projeto.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-organizacao-dsei.html"
      }],
      "reference" : {
        "reference" : "Organization/organizacao-dsei"
      },
      "name" : "Organização DSEI",
      "description" : "Distrito Sanitário Especial Indígena com CNES e código do DSEI.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-organization-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/organization-mangara"
      },
      "name" : "Organização Mangará",
      "description" : "Estabelecimento de saúde ou unidade de gestão da saúde indígena (DSEI e Polo Base) no Mangará Digital. Especializa o BR Core Organization: exige o CNES (ou, no DSEI e no Polo Base, o código próprio), o tipo de estabelecimento e a situação, e define os vínculos da saúde indígena.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-organizacao-polo-base.html"
      }],
      "reference" : {
        "reference" : "Organization/organizacao-polo-base"
      },
      "name" : "Organização Polo Base",
      "description" : "Polo Base com código próprio e partOf para o DSEI.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-organizacao-ubs.html"
      }],
      "reference" : {
        "reference" : "Organization/organizacao-ubs"
      },
      "name" : "Organização unidade básica",
      "description" : "Unidade básica de saúde com CNES, CNPJ, telefone e responsável administrativo.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-organizacao-ubsi.html"
      }],
      "reference" : {
        "reference" : "Organization/organizacao-ubsi"
      },
      "name" : "Organização unidade indígena",
      "description" : "Unidade básica de saúde indígena vinculada ao Polo Base pela extensão memberof.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/organization-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-cpf-cns.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-cpf-cns"
      },
      "name" : "Paciente com CPF e CNS",
      "description" : "Paciente identificado por CPF e CNS, com sexo ao nascer, identidade de gênero, raça/cor e a mãe em contact.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-portal-nome-social.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-portal-nome-social"
      },
      "name" : "Paciente com nome social",
      "description" : "Paciente com nome civil e nome social (use = usual), raça/cor e identidade de gênero.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-desativado-duplicidade.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-desativado-duplicidade"
      },
      "name" : "Paciente desativado por duplicidade",
      "description" : "Registro duplicado desativado (active = false) com link replaced-by para o cadastro que permanece.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-estrangeiro.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-estrangeiro"
      },
      "name" : "Paciente estrangeiro",
      "description" : "Paciente estrangeiro residente no Brasil, identificado pelo CNS, com RNE/CRNM e passaporte como documentos complementares.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-somente-cns.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-somente-cns"
      },
      "name" : "Paciente identificado só pelo CNS",
      "description" : "Paciente sem CPF, identificado apenas pelo CNS.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-indigena-aldeia.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-indigena-aldeia"
      },
      "name" : "Paciente indígena com aldeia",
      "description" : "Paciente indígena com etnia (povo-indigena-br-ips) e aldeia (br-core-address-aldeia) codificadas.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-patient-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/patient-mangara"
      },
      "name" : "Paciente Mangará",
      "description" : "Paciente atendido no Mangará Digital. Especializa o BR Core Patient: exige CPF ou CNS, sexo administrativo e nome em texto; registra a identidade de gênero com o CodeSystem nacional BRIdentidadeGenero; e prevê como contatos a mãe e os contatos de emergência.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-paciente-crianca-contatos.html"
      }],
      "reference" : {
        "reference" : "Patient/paciente-crianca-contatos"
      },
      "name" : "paciente-crianca-contatos",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/patient-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-participante-agendamento-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/participante-agendamento-mangara"
      },
      "name" : "Papel do Participante do Agendamento Mangará",
      "description" : "Papel do participante no agendamento: `PCT` (paciente) do `BRTipoParticipante`, os papéis de profissional do `BRResponsabilidadeParticipante` e os do CodeSystem Tipo de Participante Mangará.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-participante-atendimento-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/participante-atendimento-mangara"
      },
      "name" : "Papel do Participante do Atendimento Mangará",
      "description" : "Papel do profissional no atendimento: os códigos nacionais (`BRResponsabilidadeParticipante`) e os do CodeSystem Tipo de Participante Mangará.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-nps-flag-auto-expired.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/nps-flag-auto-expired"
      },
      "name" : "Pesquisa NPS expirada automaticamente",
      "description" : "Indica que o marcador da pesquisa NPS foi encerrado (`status = inactive`) por prazo, sem resposta.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-profissional-gestor-inativo.html"
      }],
      "reference" : {
        "reference" : "Practitioner/profissional-gestor-inativo"
      },
      "name" : "Profissional de gestão inativo",
      "description" : "Profissional de gestão sem conselho, identificado só pelo CPF, com active = false.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-practitioner-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/practitioner-mangara"
      },
      "name" : "Profissional Mangará",
      "description" : "Profissional de saúde ou de gestão que atua no Mangará Digital. Especializa o BR Core Practitioner: exige o CPF, o sexo, a ocupação (CBO), um telefone e um e-mail, define o formato do CNS e do registro no conselho profissional e prevê o nome social.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-projetos-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/projetos-mangara"
      },
      "name" : "Projetos Mangará",
      "description" : "Projetos do Mangará Digital, para `Flag.category`.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-Mangara-Projetos.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/Mangara-Projetos"
      },
      "name" : "Projetos Mangará",
      "description" : "Projetos assistenciais do Mangará Digital. Usado em `Flag.category` para indicar o projeto a que o marcador pertence.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RelatedPerson"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RelatedPerson-responsavel-legal-mae.html"
      }],
      "reference" : {
        "reference" : "RelatedPerson/responsavel-legal-mae"
      },
      "name" : "responsavel-legal-mae",
      "exampleCanonical" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-relatedperson"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RelatedPerson"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RelatedPerson-responsavel-legal-pai.html"
      }],
      "reference" : {
        "reference" : "RelatedPerson/responsavel-legal-pai"
      },
      "name" : "responsavel-legal-pai",
      "exampleCanonical" : "https://br-core.saude.gov.br/fhir/StructureDefinition/br-core-relatedperson"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "HealthcareService"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "HealthcareService-servico-colposcopia.html"
      }],
      "reference" : {
        "reference" : "HealthcareService/servico-colposcopia"
      },
      "name" : "Serviço de colposcopia",
      "description" : "Procedimento da Tabela SUS prestado pelo DSEI em mais de um local.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "HealthcareService"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "HealthcareService-servico-grupo-terapeutico.html"
      }],
      "reference" : {
        "reference" : "HealthcareService/servico-grupo-terapeutico"
      },
      "name" : "Serviço de grupo terapêutico",
      "description" : "Grupo presencial na Atenção Psicossocial, com CBO, local, telefone e horário.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-healthcareservice-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/healthcareservice-mangara"
      },
      "name" : "Serviço de Saúde Mangará",
      "description" : "Serviço de saúde oferecido por uma organização do Mangará Digital, como uma consulta, um grupo, uma modalidade de telessaúde ou um procedimento. Especializa o BR Core HealthcareService: exige a organização que presta o serviço, a situação, o nome, a modalidade assistencial e o tipo de serviço.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "HealthcareService"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "HealthcareService-servico-teleinterconsulta.html"
      }],
      "reference" : {
        "reference" : "HealthcareService/servico-teleinterconsulta"
      },
      "name" : "Serviço de teleinterconsulta",
      "description" : "Serviço de telessaúde sem local, com o CNES da organização e e-mail.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/healthcareservice-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-servico-atendimento-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/servico-atendimento-mangara"
      },
      "name" : "Serviço do Atendimento Mangará",
      "description" : "Serviço do atendimento: o catálogo de serviços Mangará e os serviços especializados nacionais (`BRServicoEspecializado`).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-servicos-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/servicos-mangara"
      },
      "name" : "Serviços Mangará",
      "description" : "Todos os códigos do CodeSystem Serviços Mangará (`HSL_Servicos`).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-HSL-Servicos.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/HSL-Servicos"
      },
      "name" : "Serviços Mangará",
      "description" : "Serviços oferecidos no Mangará Digital: atendimentos e grupos do APOST RAPS e do Acolhe Mais, telessaúde e navegação do cuidado. Usado em `HealthcareService.type` e copiado para o `serviceType` de Schedule, Slot e Appointment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-solicitacao-teleinterconsulta.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/solicitacao-teleinterconsulta"
      },
      "name" : "Solicitação de teleinterconsulta",
      "description" : "Solicitação que origina o agendamento de teleinterconsulta (Appointment.basedOn).",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-subtipo-estabelecimento-mangara.html"
      }],
      "reference" : {
        "reference" : "ValueSet/subtipo-estabelecimento-mangara"
      },
      "name" : "Subtipo de Estabelecimento Mangará",
      "description" : "Subtipos de estabelecimento usados no Mangará Digital: o Distrito Sanitário Especial Indígena e o Polo-base, do CodeSystem nacional SubtipoEstabelecimento.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-tipo-participante.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/tipo-participante"
      },
      "name" : "Tipo de Participante Mangará",
      "description" : "Papéis de profissionais no atendimento que não constam do ValueSet nacional `BRResponsabilidadeParticipante`.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-Mangara-TipoMarcador.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/Mangara-TipoMarcador"
      },
      "name" : "Tipos de Marcador Mangará",
      "description" : "Marcadores de pesquisa de satisfação e de registro administrativo do Mangará Digital. Usado em `Flag.code`.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Slot"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Slot-horario-grupo-terapeutico.html"
      }],
      "reference" : {
        "reference" : "Slot/horario-grupo-terapeutico"
      },
      "name" : "Vaga do grupo terapêutico",
      "description" : "Vaga ocupada pela sessão do grupo terapêutico (status busy).",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Slot"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Slot-horario-livre.html"
      }],
      "reference" : {
        "reference" : "Slot/horario-livre"
      },
      "name" : "Vaga livre",
      "description" : "Vaga livre de teleinterconsulta, com serviço, modalidade assistencial e tipo de agendamento.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Slot"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Slot-horario-ocupado.html"
      }],
      "reference" : {
        "reference" : "Slot/horario-ocupado"
      },
      "name" : "Vaga ocupada",
      "description" : "Vaga ocupada por um agendamento (status busy).",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/slot-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-vinculo-enfermeira-agenda-dsei.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/vinculo-enfermeira-agenda-dsei"
      },
      "name" : "Vínculo com agenda no DSEI",
      "description" : "Vínculo com local, horários, bloqueio com fuso horário e duração da consulta.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-vinculo-medico-ubs.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/vinculo-medico-ubs"
      },
      "name" : "Vínculo do médico na unidade básica",
      "description" : "Vínculo ativo com CBO, início do vínculo e serviços de teleconsultoria e teleinterconsulta.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-practitioner-role-mangara.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/practitioner-role-mangara"
      },
      "name" : "Vínculo do Profissional Mangará",
      "description" : "Vínculo de um profissional com um estabelecimento no Mangará Digital: a ocupação (CBO) exercida, os serviços que presta (obrigatórios) e, quando houver, a agenda de atendimento. Especializa o BR Core PractitionerRole.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-vinculo-gestor-encerrado.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/vinculo-gestor-encerrado"
      },
      "name" : "Vínculo encerrado",
      "description" : "Vínculo inativo (active = false) com a data de encerramento em period.end.",
      "exampleCanonical" : "https://mangaradigital.org/fhir/mangara/StructureDefinition/practitioner-role-mangara"
    }],
    "page" : {
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "nameUrl" : "index.html",
        "title" : "Home",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "conformidade-e-validacao.html",
        "title" : "Conformidade E Validacao",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "escopo-e-casos-de-uso.html",
        "title" : "Escopo E Casos De Uso",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "exemplos.html",
        "title" : "Exemplos",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "extensoes.html",
        "title" : "Extensoes",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "perfis.html",
        "title" : "Perfis",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "sobre-o-guia.html",
        "title" : "Sobre O Guia",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "versionamento-e-mudancas.html",
        "title" : "Versionamento E Mudancas",
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "template/config"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
