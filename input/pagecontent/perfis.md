# Perfis

Esta seção reúne os perfis FHIR definidos no guia.

## Perfis disponíveis

| Perfil | Base | Descrição |
|---|---|---|
| [Paciente Mangará](StructureDefinition-patient-mangara.html) | BR Core Patient 1.7.1 | Paciente atendido no Mangará Digital. |
| [Organização Mangará](StructureDefinition-organization-mangara.html) | BR Core Organization 1.7.1 | Estabelecimento de saúde, DSEI ou Polo Base. |
| [Local Mangará](StructureDefinition-location-mangara.html) | BR Core Location 1.7.1 | Local físico de um estabelecimento, um por organização. |
| [Serviço de Saúde Mangará](StructureDefinition-healthcareservice-mangara.html) | BR Core HealthcareService 1.7.1 | Serviço oferecido por uma organização: consulta, grupo, telessaúde ou procedimento. |
| [PractitionerRole Mangara](StructureDefinition-practitioner-role-mangara.html) | PractitionerRole | Papel do profissional, com a duração da consulta. |

## Terminologias

| Artefato | Descrição |
|---|---|
| [Serviços Mangará (CodeSystem)](CodeSystem-HSL-Servicos.html) | Catálogo de serviços usado em `HealthcareService.type`. |
| [Serviços Mangará (ValueSet)](ValueSet-servicos-mangara.html) | Todos os códigos do catálogo de serviços. |

## Para cada perfil, documentar

- Objetivo do perfil
- Base (`Parent`) e restrições aplicadas
- Elementos obrigatórios
- Cardinalidades relevantes
- Vínculos com terminologias e extensões
- Exemplos de instância válidos
