// Formato do contato (telecom), comum a todos os perfis do guia.

Invariant: mangara-telefone
Description: "O telefone tem só dígitos, com DDD (10 ou 11 dígitos)."
Expression: "system = 'phone' implies value.matches('^[0-9]{10,11}$')"
Severity: #warning
