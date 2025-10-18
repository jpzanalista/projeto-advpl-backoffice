# 🧪 GUIA DE TESTES - U_MTROTINA

## 📋 Visão Geral

Este documento descreve os cenários de teste para a rotina **U_MTROTINA** (Solicitação de Compra - Backoffice).

---

## 🎯 Cenários de Teste

### ✅ CT001 - Processamento Completo com Sucesso

**Objetivo:** Validar o fluxo completo de uma solicitação normal

**Pré-condições:**
- Usuário autenticado no Protheus
- Acesso ao console ou menu para executar U_MTROTINA()

**Passos:**
1. Executar `U_MTROTINA()`
2. Formulário é exibido
3. Preencher:
   - Código do Produto: `PROD001`
   - Quantidade: `50`
   - Observação: `Solicitação urgente`
4. Clicar em **Confirmar**

**Resultado Esperado:**
- ✅ Nenhum alerta de validação
- ✅ Nenhum alerta de quantidade elevada
- ✅ Mensagem de processamento exibida
- ✅ Resumo completo da solicitação
- ✅ Formulário fechado
- ✅ Log gravado no console

---

### ❌ CT002 - Validação: Campo Obrigatório Vazio

**Objetivo:** Validar a regra RN001 - Campo obrigatório

**Passos:**
1. Executar `U_MTROTINA()`
2. Deixar **Código do Produto** em branco
3. Preencher:
   - Quantidade: `10`
   - Observação: `Teste`
4. Clicar em **Confirmar**

**Resultado Esperado:**
- ❌ Mensagem de erro: "O campo 'Código do Produto' é obrigatório!"
- ✅ Formulário permanece aberto
- ✅ Usuário pode corrigir e tentar novamente
- ❌ Solicitação NÃO é processada

---

### ❌ CT003 - Validação: Quantidade Inválida (Zero)

**Objetivo:** Validar quantidade mínima

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD002`
   - Quantidade: `0` (zero)
   - Observação: `Teste quantidade zero`
3. Clicar em **Confirmar**

**Resultado Esperado:**
- ❌ Mensagem de erro: "A quantidade deve ser maior que zero!"
- ✅ Exibe quantidade informada (0)
- ✅ Formulário permanece aberto
- ❌ Solicitação NÃO é processada

---

### ❌ CT004 - Validação: Quantidade Negativa

**Objetivo:** Validar rejeição de quantidade negativa

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD003`
   - Quantidade: `-5` (negativa)
   - Observação: `Teste quantidade negativa`
3. Clicar em **Confirmar**

**Resultado Esperado:**
- ❌ Mensagem de erro: "A quantidade deve ser maior que zero!"
- ✅ Exibe quantidade informada (-5)
- ✅ Formulário permanece aberto
- ❌ Solicitação NÃO é processada

---

### ⚠️ CT005 - Regra de Negócio: Quantidade Elevada (Confirmar)

**Objetivo:** Validar RN002 - Alerta para quantidade > 100 (usuário confirma)

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD004`
   - Quantidade: `150`
   - Observação: `Pedido grande`
3. Clicar em **Confirmar**
4. Alerta de quantidade elevada é exibido
5. Clicar em **Sim** para confirmar

**Resultado Esperado:**
- ⚠️ Alerta: "ATENÇÃO: Quantidade elevada detectada!"
- ℹ️ Informa que requer confirmação adicional
- ℹ️ Menciona possível aprovação gerencial
- ✅ Mensagem: "Quantidade elevada confirmada pelo usuário"
- ✅ Solicitação é processada normalmente
- ✅ Resumo completo exibido
- ✅ Log gravado no console

---

### ⚠️ CT006 - Regra de Negócio: Quantidade Elevada (Cancelar)

**Objetivo:** Validar RN002 - Alerta para quantidade > 100 (usuário cancela)

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD005`
   - Quantidade: `200`
   - Observação: `Teste cancelamento`
3. Clicar em **Confirmar**
4. Alerta de quantidade elevada é exibido
5. Clicar em **Não** para cancelar

**Resultado Esperado:**
- ⚠️ Alerta: "ATENÇÃO: Quantidade elevada detectada!"
- ℹ️ Mensagem: "Operação cancelada pelo usuário"
- ✅ Formulário permanece aberto
- ✅ Dados permanecem preenchidos
- ✅ Usuário pode ajustar quantidade
- ❌ Solicitação NÃO é processada
- ❌ Nenhum log gravado

---

### ✅ CT007 - Campo Opcional: Sem Observação

**Objetivo:** Validar que observação é opcional

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD006`
   - Quantidade: `25`
   - Observação: *(deixar em branco)*
3. Clicar em **Confirmar**

**Resultado Esperado:**
- ✅ Nenhum erro de validação
- ✅ Processamento completo
- ✅ Resumo exibido SEM o campo "Observações"
- ✅ Log gravado com observação vazia
- ✅ Formulário fechado

---

### ❌ CT008 - Cancelamento da Operação

**Objetivo:** Validar botão Cancelar

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher qualquer dado
3. Clicar em **Cancelar**

**Resultado Esperado:**
- ✅ Formulário fechado imediatamente
- ❌ Nenhuma validação executada
- ❌ Nenhum processamento realizado
- ❌ Nenhum log gravado
- ✅ Retorno: .F. (False)

---

### ✅ CT009 - Quantidade no Limite (100 unidades)

**Objetivo:** Validar comportamento no limite exato

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD007`
   - Quantidade: `100` (exatamente 100)
   - Observação: `Teste limite`
3. Clicar em **Confirmar**

**Resultado Esperado:**
- ✅ Nenhum alerta de quantidade elevada (RN002 é > 100, não >= 100)
- ✅ Processamento normal
- ✅ Resumo exibido
- ✅ Log gravado

---

### ✅ CT010 - Quantidade no Limite + 1 (101 unidades)

**Objetivo:** Validar comportamento logo acima do limite

**Passos:**
1. Executar `U_MTROTINA()`
2. Preencher:
   - Código do Produto: `PROD008`
   - Quantidade: `101` (101 unidades)
   - Observação: `Teste limite + 1`
3. Clicar em **Confirmar**
4. Clicar em **Sim** no alerta

**Resultado Esperado:**
- ⚠️ Alerta de quantidade elevada DEVE aparecer
- ✅ Após confirmação, processamento normal
- ✅ Resumo exibido
- ✅ Log gravado

---

## 📊 Matriz de Cobertura

| Cenário | Validação | Regra Negócio | Processamento | Status |
|---------|-----------|---------------|---------------|--------|
| CT001   | ✅        | ✅            | ✅            | ✅      |
| CT002   | ✅        | -             | -             | ✅      |
| CT003   | ✅        | -             | -             | ✅      |
| CT004   | ✅        | -             | -             | ✅      |
| CT005   | ✅        | ✅            | ✅            | ✅      |
| CT006   | ✅        | ✅            | -             | ✅      |
| CT007   | ✅        | ✅            | ✅            | ✅      |
| CT008   | -         | -             | -             | ✅      |
| CT009   | ✅        | ✅            | ✅            | ✅      |
| CT010   | ✅        | ✅            | ✅            | ✅      |

---

## 🔍 Checklist de Validação

### Validações (RN001)
- [ ] Campo obrigatório: Código do Produto vazio → Erro
- [ ] Quantidade zero → Erro
- [ ] Quantidade negativa → Erro
- [ ] Quantidade positiva válida → OK

### Regras de Negócio (RN002)
- [ ] Quantidade ≤ 100 → Sem alerta
- [ ] Quantidade = 100 → Sem alerta (limite)
- [ ] Quantidade > 100 → Alerta exibido
- [ ] Usuário confirma alerta → Processa
- [ ] Usuário cancela alerta → Não processa, mantém formulário

### Processamento
- [ ] Mensagem de aguarde exibida
- [ ] Sleep(1000) executado
- [ ] Log gravado no console (ConOut)
- [ ] Resumo completo exibido
- [ ] Formulário fechado após sucesso

### Interface
- [ ] Formulário exibe título correto
- [ ] Grupo "Dados da Solicitação" visível
- [ ] 3 campos editáveis
- [ ] Botão "Confirmar" funcional
- [ ] Botão "Cancelar" funcional

---

## 📝 Observações para Testes

1. **Console do Protheus:** Verificar logs com `ConOut()` no console do AppServer
2. **Variável de Retorno:** A função retorna `.T.` se processado, `.F.` se cancelado
3. **Campos Vazios:** Use `Space(15)` e `Space(200)` como valores iniciais
4. **Quantidade Decimal:** Aceita valores com até 2 casas decimais (ex: 50.75)
5. **Observação Longa:** Campo suporta até 200 caracteres

---

## 🐛 Registro de Bugs

Se encontrar problemas durante os testes, registre aqui:

| ID | Data | Cenário | Descrição | Status |
|----|------|---------|-----------|--------|
| - | - | - | Nenhum bug reportado | ✅ |

---

## ✅ Aprovação de Testes

**Testado por:** _________________  
**Data:** _________________  
**Resultado:** [ ] Aprovado  [ ] Reprovado  
**Observações:** _________________

---

**Última Atualização:** 18/10/2025  
**Versão do Documento:** 1.0

