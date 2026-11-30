// Formato do endereço, comum a todos os perfis do guia.

Invariant: mangara-end-cidade-nome
Description: "O município é informado pelo nome, não pelo código IBGE."
Expression: "matches('^[0-9]+$').not()"
Severity: #error

Invariant: mangara-end-uf
Description: "A UF é a sigla com 2 letras maiúsculas."
Expression: "matches('^[A-Z]{2}$')"
Severity: #error

Invariant: mangara-end-cep
Description: "O CEP tem exatamente 8 dígitos, sem máscara."
Expression: "matches('^[0-9]{8}$')"
Severity: #error

Invariant: mangara-end-pais
Description: "O país é o código ISO 3166 (2 ou 3 letras maiúsculas)."
Expression: "matches('^[A-Z]{2,3}$')"
Severity: #error
