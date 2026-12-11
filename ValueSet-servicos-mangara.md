# Serviços Mangará - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Serviços Mangará**

## ValueSet: Serviços Mangará 

| | |
| :--- | :--- |
| *Official URL*:https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara | *Version*:0.1.0 |
| Draft as of 2026-12-11 | *Computable Name*:ServicosMangaraVS |

 
Todos os códigos do CodeSystem Serviços Mangará (`HSL_Servicos`). 

 **References** 

* Included into [Serviço do Atendimento Mangará](ValueSet-servico-atendimento-mangara.md)
* [Agendamento Mangará](StructureDefinition-appointment-mangara.md)
* [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.md)
* [Horário de Agenda Mangará](StructureDefinition-slot-mangara.md)

### Logical Definition (CLD)

 

### Expansion

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "servicos-mangara",
  "url" : "https://mangaradigital.org/fhir/mangara/ValueSet/servicos-mangara",
  "version" : "0.1.0",
  "name" : "ServicosMangaraVS",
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
  "description" : "Todos os códigos do CodeSystem Serviços Mangará (`HSL_Servicos`).",
  "compose" : {
    "include" : [{
      "system" : "https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos"
    }]
  }
}

```
