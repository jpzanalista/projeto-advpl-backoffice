#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWFORMLIB.CH"

/*/{Protheus.doc} U_MTROTINA
Rotina de Solicitação de Compra - Módulo Backoffice

Esta User Function implementa um formulário moderno (FWForm) para captura
e processamento de solicitações de compra, incluindo validações de campos
obrigatórios e regras de negócio específicas do módulo Backoffice.

Funcionalidades:
- Interface moderna com FWForm
- Validação de campos obrigatórios (RN001)
- Regras de negócio para quantidade elevada (RN002)
- Processamento simulado de solicitação
- Feedback visual completo ao usuário
- Logs detalhados no console

Fluxo de Execução:
1. Exibição do formulário com campos editáveis
2. Captura dos dados do usuário
3. Validação de campos obrigatórios
4. Aplicação de regras de negócio
5. Processamento e gravação simulada
6. Confirmação com resumo detalhado

@type User Function
@author João Zanela
@since 17/10/2025
@version 1.0

@return Logical, .T. se processado com sucesso, .F. caso contrário

@example
// Executar a rotina via console ou menu
U_MTROTINA()

@see https://tdn.totvs.com/x/PJRZDQ (FWForm)
@see https://tdn.totvs.com/x/Q4BUDQ (Boas Práticas AdvPL)
/*/
User Function U_MTROTINA()
    
    // ========================================
    // DECLARAÇÃO DE VARIÁVEIS
    // ========================================
    
    // Variáveis de controle
    Local lRet      := .T.      // Variável de retorno da função
    
    // Variáveis de dados - Campos do formulário
    Local cCodProd  := Space(15)   // Character - Código do Produto (Tamanho: 15)
    Local nQtd      := 0           // Numeric - Quantidade solicitada
    Local cObs      := Space(200)  // Character - Observações (Tamanho: 200)
    
    // Variáveis de objetos - Framework
    Local oStruct   := Nil      // Object - Estrutura de dados (FWFormStruct)
    Local oForm     := Nil      // Object - Formulário (FWForm)
    
    
    // ========================================
    // CRIAÇÃO DA ESTRUTURA DE DADOS
    // ========================================
    
    // Instancia a estrutura de dados do formulário
    oStruct := FWFormStruct():New()
    
    // Define os campos da estrutura
    
    // Campo 1: Código do Produto
    oStruct:AddField(;
        "Código Produto",;          // [01] Título do campo
        "Código Produto",;          // [02] ToolTip do campo
        "CODPROD",;                 // [03] ID do campo
        "C",;                       // [04] Tipo do campo (C=Character)
        15,;                        // [05] Tamanho do campo
        0,;                         // [06] Decimal (não se aplica a Character)
        Nil,;                       // [07] Code-block de validação
        Nil,;                       // [08] Code-block When
        {},;                        // [09] Lista de valores
        .T.,;                       // [10] Obrigatório
        Nil,;                       // [11] Code-block de inicialização
        Nil,;                       // [12] Chave primária
        Nil,;                       // [13] Não permite alteração
        Nil;                        // [14] Virtual
    )
    
    // Campo 2: Quantidade
    oStruct:AddField(;
        "Quantidade",;              // [01] Título do campo
        "Quantidade",;              // [02] ToolTip do campo
        "QTD",;                     // [03] ID do campo
        "N",;                       // [04] Tipo do campo (N=Numeric)
        10,;                        // [05] Tamanho do campo
        2,;                         // [06] Casas decimais
        Nil,;                       // [07] Code-block de validação
        Nil,;                       // [08] Code-block When
        {},;                        // [09] Lista de valores
        .T.,;                       // [10] Obrigatório
        Nil,;                       // [11] Code-block de inicialização
        Nil,;                       // [12] Chave primária
        Nil,;                       // [13] Não permite alteração
        Nil;                        // [14] Virtual
    )
    
    // Campo 3: Observação
    oStruct:AddField(;
        "Observação",;              // [01] Título do campo
        "Observação",;              // [02] ToolTip do campo
        "OBS",;                     // [03] ID do campo
        "C",;                       // [04] Tipo do campo (C=Character)
        200,;                       // [05] Tamanho do campo
        0,;                         // [06] Decimal (não se aplica a Character)
        Nil,;                       // [07] Code-block de validação
        Nil,;                       // [08] Code-block When
        {},;                        // [09] Lista de valores
        .F.,;                       // [10] Não obrigatório
        Nil,;                       // [11] Code-block de inicialização
        Nil,;                       // [12] Chave primária
        Nil,;                       // [13] Não permite alteração
        Nil;                        // [14] Virtual
    )
    
    
    // ========================================
    // CRIAÇÃO DO FORMULÁRIO
    // ========================================
    
    // Instancia o objeto FWForm
    oForm := FWForm():New()
    
    // Configura o título do formulário
    oForm:SetTitle("Solicitação de Compra - Backoffice")
    
    // Define a estrutura de dados do formulário
    oForm:SetStruct(oStruct)
    
    // Adiciona um grupo de campos
    oForm:AddGroup(;
        "GRP01",;                       // ID do grupo
        "Dados da Solicitação",;        // Título do grupo
        "",;                            // Subtítulo
        2;                              // Número de colunas
    )
    
    // Adiciona os campos ao grupo
    
    // Campo: Código do Produto
    oForm:AddField(;
        "GRP01",;                       // ID do grupo
        "CODPROD",;                     // ID do campo
        1,;                             // Ordem
        {|| cCodProd },;                // Code-block GET
        {|x| cCodProd := x },;          // Code-block SET
        .T.;                            // Editável
    )
    
    // Campo: Quantidade
    oForm:AddField(;
        "GRP01",;                       // ID do grupo
        "QTD",;                         // ID do campo
        2,;                             // Ordem
        {|| nQtd },;                    // Code-block GET
        {|x| nQtd := x },;              // Code-block SET
        .T.;                            // Editável
    )
    
    // Campo: Observação
    oForm:AddField(;
        "GRP01",;                       // ID do grupo
        "OBS",;                         // ID do campo
        3,;                             // Ordem
        {|| cObs },;                    // Code-block GET
        {|x| cObs := x },;              // Code-block SET
        .T.;                            // Editável
    )
    
    
    // ========================================
    // BOTÕES DE AÇÃO
    // ========================================
    
    // Botão: Confirmar
    oForm:AddButton(;
        "Confirmar",;                   // Título do botão
        {|| MTProcSol(@cCodProd, @nQtd, @cObs, @lRet, oForm) },;  // Code-block de ação
        "Processar Solicitação",;       // Tooltip
        ,;                              // Imagem
        .T.;                            // Habilita o botão
    )
    
    // Botão: Cancelar
    oForm:AddButton(;
        "Cancelar",;                    // Título do botão
        {|| lRet := .F., oForm:DeActivate() },;  // Code-block de ação
        "Cancelar Operação",;           // Tooltip
        ,;                              // Imagem
        .T.;                            // Habilita o botão
    )
    
    
    // ========================================
    // ATIVAÇÃO DO FORMULÁRIO
    // ========================================
    
    // Ativa o formulário (exibe na tela)
    oForm:Activate()
    
Return lRet


/*/{Protheus.doc} MTProcSol
Processa a Solicitação de Compra

Esta função é chamada quando o usuário clica no botão "Confirmar".
Realiza as validações de negócio e processa os dados da solicitação.

@type Static Function
@author João Zanela
@since 17/10/2025

@param cCodProd, Character, Código do Produto
@param nQtd, Numeric, Quantidade solicitada
@param cObs, Character, Observações
@param lRet, Logical, Variável de retorno (passada por referência)
@param oForm, Object, Objeto do formulário

@return Nil

/*/
Static Function MTProcSol(cCodProd, nQtd, cObs, lRet, oForm)
    
    Local lValido := .T.  // Controle de validação
    
    
    // ========================================
    // VALIDAÇÕES DE ENTRADA
    // ========================================
    // Implementa as regras de validação obrigatórias antes do processamento.
    // Cada validação exibe mensagem de erro específica e interrompe o fluxo.
    
    // RN001 - Validação: Campo Obrigatório - Código do Produto
    If Empty(AllTrim(cCodProd))
        FWAlertError(;
            "O campo 'Código do Produto' é obrigatório!" + CRLF + CRLF +;
            "Por favor, informe o código do produto antes de confirmar.",;
            "Validação - Campo Obrigatório";
        )
        lValido := .F.
    EndIf
    
    // Se a primeira validação falhou, não continua
    If !lValido
        Return Nil
    EndIf
    
    
    // RN001 - Validação: Quantidade deve ser maior que zero
    If nQtd <= 0
        FWAlertError(;
            "A quantidade deve ser maior que zero!" + CRLF + CRLF +;
            "Quantidade informada: " + cValToChar(nQtd) + CRLF +;
            "Por favor, informe uma quantidade válida.",;
            "Validação - Quantidade Inválida";
        )
        lValido := .F.
    EndIf
    
    // Se a validação de quantidade falhou, não continua
    If !lValido
        Return Nil
    EndIf
    
    
    // ========================================
    // REGRAS DE NEGÓCIO
    // ========================================
    // Aplica regras específicas do módulo Backoffice.
    // Permite que o usuário tome decisões informadas sobre a solicitação.
    
    // RN002 - Regra: Alerta para quantidade elevada (> 100 unidades)
    // Solicita confirmação adicional para quantidades que podem requerer aprovação gerencial
    If nQtd > 100
        
        // Exibe alerta e solicita confirmação do usuário
        If !FWAlertYesNo(;
            "ATENÇÃO: Quantidade elevada detectada!" + CRLF + CRLF +;
            "Produto: " + AllTrim(cCodProd) + CRLF +;
            "Quantidade solicitada: " + cValToChar(nQtd) + " unidades" + CRLF + CRLF +;
            "Quantidades acima de 100 unidades requerem confirmação adicional." + CRLF +;
            "Esta solicitação pode estar sujeita a aprovação gerencial." + CRLF + CRLF +;
            "Deseja realmente continuar com esta solicitação?",;
            "Regra de Negócio - Quantidade Elevada";
        )
            // Usuário escolheu NÃO continuar
            FWAlertInfo(;
                "Operação cancelada pelo usuário." + CRLF + CRLF +;
                "A solicitação de compra NÃO foi processada." + CRLF +;
                "Você pode ajustar a quantidade e tentar novamente.",;
                "Operação Cancelada";
            )
            
            // Não fecha o formulário, permite editar
            Return Nil
        Else
            // Usuário confirmou, registra a confirmação
            FWAlertInfo(;
                "Quantidade elevada confirmada pelo usuário." + CRLF + CRLF +;
                "A solicitação será processada normalmente.",;
                "Confirmação Registrada";
            )
        EndIf
        
    EndIf
    
    
    // ========================================
    // PROCESSAMENTO DA SOLICITAÇÃO
    // ========================================
    // Após todas as validações e regras, processa a solicitação.
    // Usa FWMsgRun para exibir mensagem de aguarde durante o processamento.
    
    // Inicia o processamento com feedback visual
    FWMsgRun(,;
        {|| MTGravaSol(cCodProd, nQtd, cObs) },;
        "Processando",;
        "Aguarde, processando solicitação de compra...";
    )
    
    
    // ========================================
    // CONFIRMAÇÃO E RESUMO
    // ========================================
    // Exibe mensagem formatada com todos os dados processados.
    // Fornece feedback completo ao usuário sobre a operação realizada.
    
    // Monta mensagem de sucesso com resumo completo
    Local cMsgSucesso := ""
    
    cMsgSucesso += "╔═══════════════════════════════════════╗" + CRLF
    cMsgSucesso += "║  SOLICITAÇÃO PROCESSADA COM SUCESSO!  ║" + CRLF
    cMsgSucesso += "╚═══════════════════════════════════════╝" + CRLF + CRLF
    
    cMsgSucesso += "RESUMO DA SOLICITAÇÃO:" + CRLF
    cMsgSucesso += Replicate("─", 45) + CRLF + CRLF
    
    cMsgSucesso += "► Código do Produto:" + CRLF
    cMsgSucesso += "  " + AllTrim(cCodProd) + CRLF + CRLF
    
    cMsgSucesso += "► Quantidade Solicitada:" + CRLF
    cMsgSucesso += "  " + cValToChar(nQtd) + " unidades" + CRLF + CRLF
    
    If !Empty(AllTrim(cObs))
        cMsgSucesso += "► Observações:" + CRLF
        cMsgSucesso += "  " + AllTrim(cObs) + CRLF + CRLF
    EndIf
    
    cMsgSucesso += Replicate("─", 45) + CRLF + CRLF
    
    cMsgSucesso += "DATA/HORA: " + DtoC(Date()) + " às " + Time() + CRLF
    cMsgSucesso += "USUÁRIO: " + cUserName + CRLF + CRLF
    
    cMsgSucesso += "A solicitação foi registrada no sistema e" + CRLF
    cMsgSucesso += "está disponível para processamento pelo" + CRLF
    cMsgSucesso += "setor de compras." + CRLF
    
    // Exibe mensagem de sucesso
    FWAlertSuccess(cMsgSucesso, "Processamento Concluído")
    
    
    // ========================================
    // FINALIZAÇÃO
    // ========================================
    
    // Define retorno como sucesso
    lRet := .T.
    
    // Fecha o formulário
    oForm:DeActivate()
    
Return Nil


/*/{Protheus.doc} MTGravaSol
Simula a gravação da Solicitação de Compra

Esta função simula o processo de gravação dos dados da solicitação
no banco de dados. Em um ambiente real, aqui seriam executadas as
rotinas de gravação nas tabelas do Protheus (SC1, por exemplo).

@type Static Function
@author João Zanela
@since 17/10/2025

@param cCodProd, Character, Código do Produto
@param nQtd, Numeric, Quantidade solicitada
@param cObs, Character, Observações

@return Logical, .T. se gravado com sucesso

/*/
Static Function MTGravaSol(cCodProd, nQtd, cObs)
    
    Local lGravou := .T.
    
    // ========================================
    // SIMULAÇÃO DE GRAVAÇÃO
    // ========================================
    // Em um ambiente real, aqui seriam executadas:
    // - RecLock() na tabela SC1 (Solicitação de Compra)
    // - Preenchimento dos campos
    // - MsUnlock()
    // - Commit da transação
    // ========================================
    
    // Simula tempo de processamento
    Sleep(1000)  // 1 segundo
    
    // Log simulado (em produção, usar ConOut() ou FWLogMsg())
    ConOut(Replicate("=", 60))
    ConOut("ROTINA: U_MTROTINA - Solicitação de Compra")
    ConOut(Replicate("=", 60))
    ConOut("Data/Hora.: " + DtoC(Date()) + " " + Time())
    ConOut("Usuário...: " + cUserName)
    ConOut("Produto...: " + AllTrim(cCodProd))
    ConOut("Quantidade: " + cValToChar(nQtd))
    ConOut("Observação: " + AllTrim(cObs))
    ConOut(Replicate("=", 60))
    ConOut("STATUS: Processado com sucesso!")
    ConOut(Replicate("=", 60))
    
Return lGravou

