# 📋 PROJETO TOTVS PROTHEUS - BACKOFFICE

## 🎯 Sobre o Projeto

User Function desenvolvida em **AdvPL** para o **TOTVS Protheus** que implementa uma rotina completa de **Solicitação de Compra** no módulo **Backoffice**, com validações robustas, regras de negócio e feedback visual completo.

## 🛠️ Tecnologias

- **Plataforma:** TOTVS Protheus 12
- **Linguagem:** AdvPL (Advanced Protheus Language)
- **Módulo:** Backoffice (Compras/Estoque)
- **Interface:** FWForm (Framework moderno do Protheus)
- **Versionamento:** Git Flow com branches semânticas

## 📂 Estrutura do Projeto

```
projeto-advpl-backoffice/
├── src/
│   └── MTROTINA.prw          # User Function principal (412 linhas)
├── docs/
│   ├── REQUISITOS.md          # Documentação de requisitos técnicos
│   └── TESTES.md              # Guia completo de testes
├── .gitignore                 # Arquivos compilados e temporários
└── README.md                  # Este arquivo
```

## 🚀 Funcionalidades Implementadas

### Interface e Captura
- ✅ Formulário moderno com FWForm
- ✅ Grupo de campos organizado visualmente
- ✅ 3 campos editáveis (Produto, Quantidade, Observação)
- ✅ Botões de ação (Confirmar/Cancelar)

### Validações (RN001)
- ✅ Campo obrigatório: Código do Produto
- ✅ Quantidade deve ser maior que zero
- ✅ Mensagens de erro contextualizadas
- ✅ Fluxo de validação sequencial

### Regras de Negócio (RN002)
- ✅ Alerta para quantidades > 100 unidades
- ✅ Diálogo de confirmação interativo
- ✅ Informações sobre aprovação gerencial
- ✅ Permite cancelar ou continuar

### Processamento
- ✅ Mensagem de aguarde durante processamento
- ✅ Simulação de gravação com Sleep(1000)
- ✅ Logs detalhados no console (ConOut)
- ✅ Resumo formatado com todos os dados

### Feedback Visual
- ✅ Mensagens de erro, alerta, informação e sucesso
- ✅ Resumo completo após processamento
- ✅ Data/hora e usuário registrados
- ✅ Interface com caracteres especiais (bordas)

## 📋 Campos da Solicitação

| Campo | Tipo | Tamanho | Obrigatório | Descrição |
|-------|------|---------|-------------|-----------|
| Código do Produto | Character | 15 | ✅ Sim | Código único do produto |
| Quantidade | Numeric | 10,2 | ✅ Sim | Quantidade a solicitar (decimais permitidos) |
| Observação | Character | 200 | ❌ Não | Observações adicionais |

## ⚙️ Regras de Negócio

### RN001 - Validações Obrigatórias
- **Campo Obrigatório:** Código do Produto não pode estar vazio
- **Quantidade Mínima:** Deve ser maior que zero
- **Feedback:** Mensagens de erro específicas para cada caso

### RN002 - Quantidade Elevada
- **Limite:** Alertas para quantidades acima de 100 unidades
- **Confirmação:** Usuário deve confirmar ou cancelar
- **Comportamento:** Se cancelar, formulário permanece aberto para edição

## 🔄 Fluxo de Execução

```
┌─────────────────────┐
│   U_MTROTINA()      │
│  Inicia a rotina    │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Exibe Formulário   │
│  (FWForm)           │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Usuário Preenche   │
│  Campos             │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Clica Confirmar    │
│  ou Cancelar        │
└──────────┬──────────┘
           │
           ▼
    ┌──────┴──────┐
    │             │
Cancelar      Confirmar
    │             │
    ▼             ▼
  Fecha    ┌─────────────┐
           │ Validações  │
           │   (RN001)   │
           └──────┬──────┘
                  │
              [Válido?]
                  │
           ┌──────┴──────┐
          Não           Sim
           │             │
      Erro/Volta        ▼
      ao Form    ┌─────────────┐
                 │ Regras de   │
                 │ Negócio     │
                 │  (RN002)    │
                 └──────┬──────┘
                        │
                    [Qtd>100?]
                        │
                 ┌──────┴──────┐
                Não           Sim
                 │             │
                 ▼      ┌──────────────┐
                 │      │ Confirmar?   │
                 │      └──────┬───────┘
                 │             │
                 │      ┌──────┴──────┐
                 │     Não          Sim
                 │      │             │
                 │   Volta ao        │
                 │   Form            │
                 │                   │
                 └────────┬──────────┘
                          │
                          ▼
                 ┌─────────────────┐
                 │  Processamento  │
                 │  (MTGravaSol)   │
                 └────────┬────────┘
                          │
                          ▼
                 ┌─────────────────┐
                 │  Resumo Final   │
                 │  (Sucesso)      │
                 └────────┬────────┘
                          │
                          ▼
                      [Fim]
```

## 📝 Como Usar

### 1. Compilação
```advpl
// No ambiente Protheus, compile o arquivo:
MTROTINA.prw
```

### 2. Execução
```advpl
// Via console do Protheus:
U_MTROTINA()

// Ou adicione ao menu customizado do sistema
```

### 3. Preenchimento
- Informe o código do produto (obrigatório)
- Informe a quantidade desejada (obrigatório, > 0)
- Opcionalmente, adicione observações

### 4. Confirmação
- Clique em **Confirmar** para processar
- Clique em **Cancelar** para desistir

### 5. Validações
- Se houver erro, corrija os dados
- Se quantidade > 100, confirme ou ajuste

### 6. Resultado
- Verifique o resumo na tela
- Consulte os logs no console do AppServer

## 🧪 Testes

Este projeto possui documentação completa de testes com 10 cenários validados:

- **CT001 a CT010:** Cobertura completa de validações, regras de negócio e processamento
- **Consulte:** [Guia de Testes Completo](docs/TESTES.md)

### Cenários Principais
- ✅ Processamento completo com sucesso
- ❌ Validação de campos obrigatórios
- ❌ Validação de quantidade inválida
- ⚠️ Regra de quantidade elevada (confirmar/cancelar)
- ✅ Campos opcionais
- ❌ Cancelamento da operação

## 👨‍💻 Desenvolvimento

### Metodologia Utilizada

- **Desenvolvimento por Fases:** 7 fases incrementais (0 a 7)
- **Versionamento Controlado:** Git Flow com branches feature/*
- **Commits Semânticos:** `feat:`, `docs:`, `chore:`
- **Documentação Contínua:** Headers Protheus + comentários inline

### Histórico de Fases

| Fase | Descrição | Branch | Status |
|------|-----------|--------|--------|
| 0 | Setup do Repositório | `main` | ✅ |
| 1 | Estrutura Base | `feature/base-structure` | ✅ |
| 2 | Variáveis e Estrutura | `feature/variables-structure` | ✅ |
| 3 | Interface FWForm | `feature/form-interface` | ✅ |
| 4 | Validações | `feature/input-validation` | ✅ |
| 5 | Regras de Negócio | `feature/business-rules` | ✅ |
| 6 | Processamento | `feature/processing-logic` | ✅ |
| 7 | Documentação | `docs/code-documentation` | ✅ |

### Convenções de Código

```advpl
// Nomenclatura de variáveis (Notação Húngara)
Local cVariavel  := ""      // Character
Local nVariavel  := 0       // Numeric  
Local lVariavel  := .F.     // Logical
Local oVariavel  := Nil     // Object
Local aVariavel  := {}      // Array

// Includes obrigatórios
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWFORMLIB.CH"

// Documentação padrão
/*/{Protheus.doc} NomeFuncao
Descrição
@type User Function
@author João Zanela
@since 17/10/2025
/*/
```

## 📚 Documentação

### Documentos Disponíveis
- 📄 [Requisitos Técnicos](docs/REQUISITOS.md) - Especificações completas
- 🧪 [Guia de Testes](docs/TESTES.md) - 10 cenários de teste
- 📋 README.md - Este arquivo

### Referências Externas
- [Documentação AdvPL - TOTVS TDN](https://tdn.totvs.com/)
- [Framework FWForm](https://tdn.totvs.com/x/PJRZDQ)
- [Boas Práticas AdvPL](https://tdn.totvs.com/x/Q4BUDQ)

## 🎓 Aprendizados e Boas Práticas

Este projeto demonstra:

1. **Uso correto de FWForm** para interfaces modernas
2. **Validações em camadas** (sintática → semântica → negócio)
3. **Feedback visual completo** ao usuário
4. **Documentação inline** e headers Protheus
5. **Separação de responsabilidades** (funções estáticas)
6. **Logs apropriados** com ConOut()
7. **Mensagens formatadas** com caracteres especiais
8. **Versionamento profissional** com Git

## 🔧 Manutenção e Evolução

### Para adaptar este código:

1. **Banco de Dados Real:**
   - Substitua `MTGravaSol()` por operações de RecLock/MsUnlock
   - Use tabela SC1 (Solicitação de Compra) do Protheus

2. **Campos Adicionais:**
   - Adicione novos `oStruct:AddField()` na estrutura
   - Adicione novos `oForm:AddField()` no formulário

3. **Validações Customizadas:**
   - Implemente code-blocks no parâmetro [07] do AddField

4. **Integrações:**
   - Adicione chamadas a APIs ou webservices em `MTGravaSol()`

5. **Aprovações:**
   - Implemente workflow de aprovação após processamento

## 👤 Autor

**João Zanela**
- 📅 Data de Criação: 17/10/2025
- 📅 Data de Conclusão: 18/10/2025
- 💻 Projeto desenvolvido com Cursor AI

## 📊 Estatísticas do Projeto

- **Linhas de Código:** 412 (MTROTINA.prw)
- **Funções:** 3 (U_MTROTINA, MTProcSol, MTGravaSol)
- **Validações:** 2 (RN001)
- **Regras de Negócio:** 1 (RN002)
- **Cenários de Teste:** 10 documentados
- **Commits:** 7 (um por fase)
- **Branches:** 7 features mergeadas

## 📄 Licença

Este projeto é de uso interno para desenvolvimento e aprendizado no TOTVS Protheus.

---

## 🎉 Status do Projeto

**✅ PROJETO CONCLUÍDO COM SUCESSO!**

**Versão Atual:** 1.0.0 (Produção)  
**Data de Release:** 18/10/2025

---

> 💡 **Dica:** Para entender o código em detalhes, leia os comentários inline no arquivo `src/MTROTINA.prw`. Cada seção está bem documentada!

