# 📋 PROJETO TOTVS PROTHEUS - BACKOFFICE

## 🎯 Sobre o Projeto

User Function desenvolvida em **AdvPL** para o **TOTVS Protheus** que implementa uma rotina de **Solicitação de Compra** no módulo **Backoffice**.

## 🛠️ Tecnologias

- **Plataforma:** TOTVS Protheus 12
- **Linguagem:** AdvPL (Advanced Protheus Language)
- **Módulo:** Backoffice (Compras/Estoque)
- **Interface:** FWForm (Framework moderno do Protheus)

## 📂 Estrutura do Projeto

```
projeto-advpl-backoffice/
├── src/
│   └── MTROTINA.prw          # User Function principal
├── docs/
│   └── REQUISITOS.md          # Documentação de requisitos
├── .gitignore                 # Arquivos a ignorar
└── README.md                  # Este arquivo
```

## 🚀 Funcionalidades

- ✅ Formulário moderno com FWForm
- ✅ Captura de dados de solicitação de compra
- ✅ Validações de campos obrigatórios
- ✅ Regras de negócio específicas do Backoffice
- ✅ Processamento simulado de dados

## 📋 Campos da Solicitação

| Campo | Tipo | Obrigatório | Descrição |
|-------|------|-------------|-----------|
| Código do Produto | Character | Sim | Código único do produto |
| Quantidade | Numeric | Sim | Quantidade a solicitar |
| Observação | Character | Não | Observações adicionais |

## ⚙️ Regras de Negócio

- **Campo Obrigatório:** Código do Produto deve ser preenchido
- **Validação de Quantidade:** Alertas para quantidades acima de 100 unidades
- **Fluxo:** Captura → Validação → Processamento → Confirmação

## 📝 Como Usar

1. Compile o arquivo `MTROTINA.prw` no ambiente Protheus
2. Execute a função `U_MTROTINA()` no console ou menu
3. Preencha os campos solicitados no formulário
4. Confirme para processar a solicitação

## 👨‍💻 Desenvolvimento

### Metodologia

- **Desenvolvimento por Fases:** Implementação incremental
- **Versionamento Controlado:** Git Flow com branches
- **Commits Semânticos:** Padrão de mensagens profissional

### Convenções de Código

```advpl
// Nomenclatura de variáveis
Local cVariavel  // Character
Local nVariavel  // Numeric  
Local lVariavel  // Logical
Local oVariavel  // Object
```

## 📚 Documentação

Para mais detalhes sobre requisitos e especificações técnicas, consulte:
- [Requisitos do Projeto](docs/REQUISITOS.md)

## 👤 Autor

**João Zanela**
- Data de Criação: 17/10/2025

## 📄 Licença

Este projeto é de uso interno para desenvolvimento no TOTVS Protheus.

---

**Versão Atual:** 0.1.0 (Em Desenvolvimento)

