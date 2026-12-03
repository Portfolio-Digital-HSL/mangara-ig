// Formato de identificadores comuns a mais de um perfil.

Invariant: mangara-cnes-formato
Description: "O CNES tem exatamente 7 dígitos."
Expression: "matches('^[0-9]{7}$')"
Severity: #error

Invariant: mangara-cpf-formato
Description: "O CPF tem exatamente 11 dígitos, sem máscara."
Expression: "matches('^[0-9]{11}$')"
Severity: #error

Invariant: mangara-cns-formato
Description: "O CNS tem exatamente 15 dígitos, sem máscara."
Expression: "matches('^[0-9]{15}$')"
Severity: #error
