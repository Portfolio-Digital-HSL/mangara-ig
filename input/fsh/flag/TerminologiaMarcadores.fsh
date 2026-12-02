// Terminologia dos marcadores (Flag). As URLs dos CodeSystems são as gravadas nos
// marcadores pelo portal; por isso não seguem o canonical do guia.

CodeSystem: ProjetosMangara
Id: Mangara-Projetos
Title: "Projetos Mangará"
Description: "Projetos assistenciais do Mangará Digital. Usado em `Flag.category` para indicar o projeto a que o marcador pertence."
* ^url = "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Projetos"
* ^name = "Mangara_Projetos"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #APOST "APOST RAPS" "Programa APOST RAPS, de atenção psicossocial."
* #TELENORDESTE "Telenordeste" "Projeto de telessaúde Telenordeste."
* #CED "CED" "Projeto de telessaúde CED."
* #CICLOS "Acolhe Mais" "Projeto Acolhe Mais."

CodeSystem: MarcadoresMangara
Id: Mangara-Marcadores
Title: "Marcadores Mangará"
Description: "Marcadores de questionários respondidos e de elegibilidade do paciente nos projetos do Mangará Digital. Usado em `Flag.code`."
* ^url = "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_Marcadores"
* ^name = "Mangara_Marcadores"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #APOST-TRIAGEM "Triagem APOST respondida" "O paciente respondeu à triagem do APOST RAPS."
* #ESJ-INICIAL "ESJ inicial respondida" "O paciente respondeu ao questionário ESJ inicial."
* #ESJ-ACOLHIMENTO "ESJ de acolhimento respondida" "O paciente respondeu ao questionário ESJ de acolhimento."
* #ESJ-ACOMPANHAMENTO "ESJ de acompanhamento respondida" "O paciente respondeu a um questionário ESJ de acompanhamento."
* #ESJ-ALTA "ESJ de alta respondida" "O paciente respondeu ao questionário ESJ de alta."
* #CICLOS-TRIAGEM "Triagem CICLOS respondida" "O paciente respondeu à triagem do Acolhe Mais."
* #AGSUS-MIGRAR "Elegível para migração ao atendimento AgSUS" "O paciente é elegível para migrar ao atendimento da AgSUS."

CodeSystem: TipoMarcadorMangara
Id: Mangara-TipoMarcador
Title: "Tipos de Marcador Mangará"
Description: "Marcadores de pesquisa de satisfação e de registro administrativo do Mangará Digital. Usado em `Flag.code`."
* ^url = "https://mangara.hsl.org.br/fhir/CodeSystem/Mangara_TipoMarcador"
* ^name = "Mangara_TipoMarcador"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #NPS "Pesquisa NPS" "Pesquisa de satisfação (NPS) enviada após o atendimento. Fica ativa enquanto está pendente."
* #MAU-USO-PROJETO "Mau uso do projeto" "Registro administrativo de uso do projeto fora das suas diretrizes, feito pelo profissional no atendimento."

ValueSet: ProjetosMangaraVS
Id: projetos-mangara
Title: "Projetos Mangará"
Description: "Projetos do Mangará Digital, para `Flag.category`."
* ^status = #draft
* ^experimental = false
* include codes from system ProjetosMangara

ValueSet: MarcadoresMangaraVS
Id: marcadores-mangara
Title: "Marcadores Mangará"
Description: "Marcadores de questionário, elegibilidade, pesquisa de satisfação e registro administrativo, para `Flag.code`. Os marcadores de serviço usam o catálogo Serviços Mangará (`https://mangara.hsl.org.br/fhir/CodeSystem/HSL_Servicos`)."
* ^status = #draft
* ^experimental = false
* include codes from system MarcadoresMangara
* include codes from system TipoMarcadorMangara
