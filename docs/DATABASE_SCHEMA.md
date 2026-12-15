# SpendWise AI — Database Schema & ER Overview

All tables live in PostgreSQL via Serverpod ORM (`.spy.yaml` models in `demo_server/lib/src/finance/models/`).

## Entity Relationship Diagram

```mermaid
erDiagram
    UserProfile ||--o{ Wallet : owns
    UserProfile ||--o{ ExpenseCategory : defines
    UserProfile ||--o{ SpendTransaction : logs
    UserProfile ||--o{ Budget : sets
    UserProfile ||--o{ RecurringBill : tracks
    UserProfile ||--o{ Subscription : tracks
    UserProfile ||--o{ SavingsGoal : saves_for
    UserProfile ||--o{ DebtRecord : tracks_udhar
    DebtRecord ||--o{ DebtRepayment : has_repayments
    UserProfile ||--o{ SpendGroup : owns
    SpendGroup ||--o{ GroupMember : has_members
    SpendGroup ||--o{ SharedExpense : has_expenses
    SharedExpense ||--o{ ExpenseShare : split_into
    SpendGroup ||--o{ GroupSettlement : settled_by
    UserProfile ||--o{ ChatMessage : chats
    UserProfile ||--o{ FinancialInsight : receives
    UserProfile ||--o{ AppNotification : notified_by
```

## Key Tables
- `user_profile`: `userId` (unique), `displayName`, `currencyCode` (`INR`), `monthlyIncomeMinor`, `onboardingComplete`.
- `wallet`: `userId`, `name`, `type` (`bank`, `cash`, `upi`, `card`), `balanceMinor` (int), `isDefault`.
- `spend_transaction`: `userId`, `walletId`, `toWalletId` (for transfers), `categoryId`, `amountMinor`, `type` (`expense`, `income`, `refund`, `transfer`), `occurredAt`.
- `debt_record`: `userId`, `personName`, `personPhone`, `direction` (`lent`, `borrowed`), `principalMinor`, `repaidMinor`, `reason`, `dueDate`, `status` (`pending`, `partial`, `settled`, `overdue`).
- `debt_repayment`: `userId`, `debtId`, `amountMinor`, `note`, `paidAt`.
- `spend_group`, `group_member`, `shared_expense`, `expense_share`, `group_settlement`: Group expense splitting and settlement history.
- `budget`, `recurring_bill`, `subscription`, `savings_goal`, `expense_category`, `chat_message`, `financial_insight`, `app_notification`.
