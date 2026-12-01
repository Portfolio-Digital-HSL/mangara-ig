Extension: DuracaoConsultaMangara
Id: duracao-consulta-mangara
Title: "Duração da consulta Mangará"
Description: "Duração padrão de cada consulta da agenda do profissional, em minutos (UCUM)."
* ^status = #draft
* ^experimental = false
* ^context.type = #element
* ^context.expression = "PractitionerRole"
* extension 0..0
* value[x] only Quantity
* valueQuantity 1..1
* valueQuantity.value 1..1
* valueQuantity.value obeys mangara-duracao-positiva
* valueQuantity.system 1..1
* valueQuantity.system = "http://unitsofmeasure.org" (exactly)
* valueQuantity.code 1..1
* valueQuantity.code = #min (exactly)
* valueQuantity.unit = "min" (exactly)

Invariant: mangara-duracao-positiva
Description: "A duração é um número inteiro de minutos maior que zero."
Expression: "$this > 0 and $this.toString().matches('^[0-9]+$')"
Severity: #error
