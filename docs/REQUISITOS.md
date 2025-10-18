# 📋 REQUISITOS DO PROJETO - ROTINA DE SOLICITAÇÃO DE COMPRA

## 🎯 Objetivo

Desenvolver uma User Function no AdvPL para o TOTVS Protheus que implemente uma rotina completa de **Solicitação de Compra** no módulo Backoffice, utilizando as melhores práticas de desenvolvimento.

## 📊 Especificações Técnicas

### Ambiente
- **Sistema:** TOTVS Protheus 12
- **Módulo:** Backoffice (Compras/Estoque)
- **Linguagem:** AdvPL
- **Framework UI:** FWForm (Formulários modernos)

### Função Principal
```advpl
User Function U_MTROTINA()
```

### Includes Obrigatórios
```advpl
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWFORMLIB.CH"
```

## 📝 Campos do Formulário

### 1. Código do Produto
- **Tipo:** Character (C)
- **Tamanho:** 15 caracteres
- **Obrigatório:** Sim
- **Validação:** Campo não pode estar vazio
- **Descrição:** Código único que identifica o produto a ser solicitado

### 2. Quantidade
- **Tipo:** Numeric (N)
- **Tamanho:** 10,2 (10 dígitos, 2 decimais)
- **Obrigatório:** Sim
- **Validação:** 
  - Deve ser maior que zero
  - Alerta se quantidade > 100 unidades
- **Descrição:** Quantidade de unidades a serem solicitadas

### 3. Observação
- **Tipo:** Character (C)
- **Tamanho:** 200 caracteres
- **Obrigatório:** Não
- **Descrição:** Observações adicionais sobre a solicitação

## ✅ Regras de Negócio

### RN001 - Validação de Campo Obrigatório
**Descrição:** O campo "Código do Produto" deve ser preenchido obrigatoriamente.

**Comportamento:**
- Se vazio → Exibir mensagem de erro
- Se preenchido → Prosseguir com validação

**Mensagem:** "O campo Código do Produto é obrigatório!"

### RN002 - Validação de Quantidade
**Descrição:** Validar a quantidade informada e alertar para valores elevados.

**Comportamento:**
- Se quantidade ≤ 0 → Erro
- Se quantidade > 100 → Alerta (permitir continuar)
- Se quantidade entre 1-100 → OK

**Mensagens:**
- Erro: "A quantidade deve ser maior que zero!"
- Alerta: "Atenção: Quantidade elevada solicitada (>100 unidades). Deseja continuar?"

### RN003 - Processamento de Dados
**Descrição:** Simular o processamento da solicitação de compra.

**Comportamento:**
- Validar todos os campos
- Exibir resumo dos dados
- Confirmar processamento
- Retornar mensagem de sucesso

**Mensagem:** "Solicitação de Compra processada com sucesso!"

## 🎨 Interface - Estrutura do Formulário

### Layout
```
┌─────────────────────────────────────┐
│   SOLICITAÇÃO DE COMPRA             │
├─────────────────────────────────────┤
│                                     │
│  [ Dados da Solicitação ]           │
│                                     │
│  Código do Produto: [___________]   │
│  Quantidade:        [___________]   │
│  Observação:        [___________]   │
│                    [___________]   │
│                                     │
│           [Confirmar] [Cancelar]    │
│                                     │
└─────────────────────────────────────┘
```

### Componentes
- **Título:** "Solicitação de Compra - Backoffice"
- **Grupo de Campos:** "Dados da Solicitação"
- **Botões de Ação:**
  - Confirmar → Processar dados
  - Cancelar → Fechar sem processar

## 🔄 Fluxo de Execução

```mermaid
flowchart TD
    A[Início] --> B[Abrir Formulário]
    B --> C[Usuário Preenche Campos]
    C --> D{Clicou em Confirmar?}
    D -->|Não| E[Cancelar/Fechar]
    D -->|Sim| F{Código Produto Vazio?}
    F -->|Sim| G[Erro: Campo Obrigatório]
    G --> C
    F -->|Não| H{Quantidade > 100?}
    H -->|Sim| I[Alerta: Qtd Elevada]
    I --> J{Confirma?}
    J -->|Não| C
    J -->|Sim| K[Processar Dados]
    H -->|Não| K
    K --> L[Mensagem de Sucesso]
    L --> M[Fim]
    E --> M
```

## 📐 Padrões de Código

### Nomenclatura de Variáveis
```advpl
Local cCodProd  := ""        // Character - Código do Produto
Local nQtd      := 0         // Numeric - Quantidade
Local cObs      := ""        // Character - Observação
Local oForm     := Nil       // Object - Objeto do formulário
Local oStruct   := Nil       // Object - Estrutura de dados
```

### Documentação de Função
```advpl
/*/{Protheus.doc} U_MTROTINA
Rotina de Solicitação de Compra - Módulo Backoffice
Implementa formulário para captura e processamento de solicitações de compra
@type User Function
@author João Zanela
@since 17/10/2025
@return Logical, .T. se processado com sucesso
/*/
```

## 🧪 Cenários de Teste

### CT001 - Preenchimento Completo e Válido
**Entrada:**
- Código: "PROD001"
- Quantidade: 50
- Observação: "Urgente"

**Resultado Esperado:** Processamento com sucesso

### CT002 - Campo Obrigatório Vazio
**Entrada:**
- Código: ""
- Quantidade: 10
- Observação: "Teste"

**Resultado Esperado:** Mensagem de erro, não processar

### CT003 - Quantidade Elevada
**Entrada:**
- Código: "PROD002"
- Quantidade: 150
- Observação: ""

**Resultado Esperado:** Alerta de quantidade, permitir confirmar

### CT004 - Cancelamento
**Entrada:**
- Preencher campos
- Clicar em Cancelar

**Resultado Esperado:** Fechar sem processar

## 📅 Cronograma de Fases

| Fase | Descrição | Entrega |
|------|-----------|---------|
| 0 | Setup do Repositório | Estrutura inicial |
| 1 | Estrutura Base | Skeleton da função |
| 2 | Variáveis e Estrutura | Declarações e FWFormStruct |
| 3 | Interface FWForm | Formulário completo |
| 4 | Validações | Campos obrigatórios |
| 5 | Regras de Negócio | Lógica de quantidade |
| 6 | Processamento | Fluxo completo |
| 7 | Documentação | Comentários finais |

## 📚 Referências

- [Documentação AdvPL - TOTVS TDN](https://tdn.totvs.com/)
- [Framework FWForm](https://tdn.totvs.com/x/PJRZDQ)
- [Boas Práticas AdvPL](https://tdn.totvs.com/x/Q4BUDQ)

---

**Última Atualização:** 18/10/2025
**Versão do Documento:** 1.0

