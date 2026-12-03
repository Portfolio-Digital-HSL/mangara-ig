# Grupo terapêutico - v0.1.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Grupo terapêutico**

## Example Group: Grupo terapêutico

Grupo terapêutico de quarta-feira, com dois participantes.



## Resource Content

```json
{
  "resourceType" : "Group",
  "id" : "grupo-terapeutico",
  "type" : "person",
  "actual" : true,
  "name" : "Grupo terapêutico de quarta-feira",
  "quantity" : 2,
  "member" : [{
    "entity" : {
      "reference" : "Patient/paciente-somente-cns"
    }
  },
  {
    "entity" : {
      "reference" : "Patient/paciente-cpf-cns"
    }
  }]
}

```
