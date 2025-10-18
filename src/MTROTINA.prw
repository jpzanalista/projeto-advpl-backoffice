#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWFORMLIB.CH"

/*/{Protheus.doc} U_MTROTINA
Rotina de Solicitação de Compra - Módulo Backoffice

Esta User Function implementa um formulário moderno (FWForm) para captura
e processamento de solicitações de compra, incluindo validações de campos
obrigatórios e regras de negócio específicas do módulo Backoffice.

Funcionalidades:
- Interface moderna com FWForm
- Validação de campos obrigatórios
- Regras de negócio para quantidade
- Processamento simulado de solicitação

@type User Function
@author João Zanela
@since 17/10/2025
@version 1.0

@return Logical, .T. se processado com sucesso, .F. caso contrário

@example
U_MTROTINA()

@see https://tdn.totvs.com/x/PJRZDQ (FWForm)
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
    // ÁREA DE DESENVOLVIMENTO
    // ========================================
    // Próximas fases implementarão:
    // - Instanciação do formulário FWForm
    // - Configuração de grupos de campos
    // - Validações de entrada
    // - Regras de negócio
    // - Processamento de dados
    // ========================================
    
    // Mensagem temporária indicando estrutura criada
    FWAlertInfo("Estrutura de dados criada com " + cValToChar(Len(oStruct:GetFields())) + " campos!", "U_MTROTINA - Fase 2")
    
Return lRet

