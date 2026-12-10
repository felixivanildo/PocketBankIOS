# Diagrama dos dados persistidos

## Persistência e fluxo entre telas

```mermaid
flowchart LR
    UI["Telas SwiftUI<br/>Home · Missões · Prêmios · Bingo · Cofrinho"]
    VM["HomeViewModel<br/>estado compartilhado entre abas"]
    STATE["PocketBankStorageState<br/>raiz Codable"]
    JSON["JSONEncoder / JSONDecoder"]
    STORAGE["UserDefaultsPocketBankStorage"]
    KEY["UserDefaults<br/>pocketbank.appState"]
    LEGACY["Chave antiga<br/>pocketbank.balanceStorage"]

    UI -->|"ações e leitura"| VM
    VM -->|"monta / restaura"| STATE
    STATE --> JSON
    JSON -->|"save / load"| STORAGE
    STORAGE -->|"grava e lê Data"| KEY
    STORAGE -. "fallback de leitura e migração" .-> LEGACY
    STORAGE -->|"estado restaurado"| STATE
    STATE --> VM
    VM -->|"atualiza as telas"| UI
```

`HomeViewModel` é a fonte de estado compartilhada pelas abas. O storage salva
um único snapshot JSON em `pocketbank.appState`; os dados abaixo são campos
desse objeto, não chaves independentes do `UserDefaults`.

## Estrutura e relações

```mermaid
erDiagram
    POCKET_BANK_STORAGE_STATE {
        HomeModel home
        MissionModel[] missions
        RewardModel[] rewards
        BingoItem[] bingoChallenges
        BalanceMovimentationModel[] movements
        InvestmentRecordModel[] investments
    }

    HOME_MODEL {
        Decimal availableBalance
        Decimal savingsBalance
        String savingsGoalName
        Decimal savingsGoalAmount
        Int completedChallenges
        Int totalChallenges
    }

    MISSION {
        UUID id PK
        String title
        String description
        Decimal reward
        MissionStatus status
        MissionCategory category
        MissionRecurrence recurrence
        Date startDate
        Date endDate
        Date approvedAt
    }

    REWARD {
        UUID id PK
        String name
        Decimal price
        String icon
        Bool received
    }

    BINGO_CHALLENGE {
        Int id PK
        String task
        String reward
        Decimal rewardValue
        Bool completed
        Bool rewardGranted
    }

    MOVEMENT {
        UUID balanceOperationId PK
        String operationDescription
        String operationType
        Decimal operationAmount
        Date operationWhen
        Bool isEntrance
        UUID relatedInvestmentID FK
    }

    INVESTMENT {
        UUID id PK
        String investmentName
        String investmentAcronym
        Decimal investedAmount
        Date investedAt
        InvestmentLiquidityRule liquidityRule
    }

    POCKET_BANK_STORAGE_STATE ||--|| HOME_MODEL : home
    POCKET_BANK_STORAGE_STATE ||--o{ MISSION : missions
    POCKET_BANK_STORAGE_STATE ||--o{ REWARD : rewards
    POCKET_BANK_STORAGE_STATE ||--o{ BINGO_CHALLENGE : bingoChallenges
    POCKET_BANK_STORAGE_STATE ||--o{ MOVEMENT : movements
    POCKET_BANK_STORAGE_STATE ||--o{ INVESTMENT : investments
    INVESTMENT ||--o| MOVEMENT : "referenciada por relatedInvestmentID"
```

`relatedInvestmentID` é opcional: movimentações que não são aplicações não
apontam para um investimento. O valor aplicado cria uma movimentação de débito
e um registro de investimento; os dois compartilham o ID relacionado.

## Campos da aplicação e regra de liquidez

```mermaid
classDiagram
    class InvestmentRecordModel {
        UUID id
        String investmentName
        String investmentAcronym
        Decimal investedAmount
        Date investedAt
        InvestmentLiquidityRule liquidityRule
    }

    class InvestmentLiquidityRule {
        <<enum>>
        daily
        atMaturity
        afterBusinessDays(Int)
        afterCalendarDays(Int)
        unspecified
    }

    InvestmentRecordModel --> InvestmentLiquidityRule : regra de resgate
```

`unspecified` representa uma condição que ainda não foi informada pelo produto;
não equivale a uma taxa percentual. A taxa de rendimento consultada (CDI/Selic)
não é persistida como liquidez nem capturada como snapshot da aplicação.

## Ações que escrevem no estado

```mermaid
flowchart TD
    APPROVE["Aprovar missão"] --> CREDIT["Crédito no saldo"]
    BINGO["Concluir desafio com recompensa em dinheiro"] --> CREDIT
    REWARD["Resgatar prêmio"] --> DEBIT["Débito no saldo"]
    INVEST["Confirmar aplicação no Cofrinho"] --> DEBIT
    INVEST --> RECORD["Criar InvestmentRecordModel<br/>data, produto, valor, regra"]
    CREDIT --> MOVEMENT["Adicionar movimentação ao extrato"]
    DEBIT --> MOVEMENT
    RECORD --> LINK["ID da aplicação em relatedInvestmentID"]
    MOVEMENT --> SAVE["Salvar snapshot completo"]
    LINK --> SAVE
    SAVE --> STORE["pocketbank.appState"]
```

## Leitura pelas telas

| Tela | Dados compartilhados usados |
| --- | --- |
| Home | `home.availableBalance`, `home.savingsBalance`, progresso |
| Missões | `missions`; aprovação também altera saldo e extrato |
| Prêmios | `rewards` e `home.availableBalance` |
| Bingo | `bingoChallenges`, progresso, saldo e extrato |
| Cofrinho | `home`, `movements` e, para novas telas de carteira, `investments` |

Modelos e implementação: [PocketBankStorageState](../Models/PocketBankStorageState.swift),
[HomeViewModel](../ViewModels/HomeViewModel.swift),
[InvestmentRecordModel](../Models/InvestmentRecordModel.swift) e
[SavingsView](../Views/SavingsView.swift).

## Esquema PostgreSQL

O script [001_create_pocket_bank_tables.sql](../migrations/001_create_pocket_bank_tables.sql)
cria as tabelas relacionais `home_state`, `missions`, `rewards`,
`bingo_challenges`, `balance_movements` e `investments`. A regra de liquidez
usa `liquidity_rule` e `liquidity_days` para representar também os casos com
quantidade de dias; `related_investment_id` referencia a aplicação
correspondente quando existir.

Essa migração define o esquema do banco, mas não altera o armazenamento usado
atualmente pelo app: a implementação continua lendo e gravando o snapshot JSON
no `UserDefaults`.
