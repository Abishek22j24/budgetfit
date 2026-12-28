# BUDGETFIT — Implementation Plan

## Overview

- **App Name**: BUDGETFIT
- **Subject**: Household Food Cost Ratio
- **Domain**: Finance
- **Problem Statement**: Calculate the percentage of monthly household income spent on food, including groceries and dining expenses.
- **Outcome**: Display total food expenditure, food cost ratio, remaining income, and expense breakdown.
- **Technology**: Flutter + Dart + SQLite (Android) with a lightweight compatible web storage fallback for Chrome preview behind a common storage service interface.
- **Currency & Ratio Policy**:
  - Default currency is Indian Rupees (`₹` / INR).
  - No fixed 20% target is enforced. The actual food cost ratio is calculated directly from user inputs.
  - Any ratio interpretation or guidance displayed in the UI must be clearly labelled as illustrative.
- **Workflow**: 25 development prompts and 25 manual commits (managed manually by the user; no automated Git operations or changelog commits).
- **Working Folder**: `Source-Code/`

## Core Formulas

- **Total Food Expenditure** = Sum of groceries + dining food expenses for the selected month.
- **Food Cost Ratio (%)** = `(Total Food Expenditure / Total Monthly Household Income) × 100` (handled safely when income is `0`).
- **Remaining Income** = `Total Monthly Household Income − Total Food Expenditure`.

## Planned Data & Storage Architecture

All persistence operations sit behind a shared storage service interface (`BudgetStorageService`):

- **Android**: SQLite (`sqflite`)
  - `household_settings` (`id`, `currency_code`, `currency_symbol`, `theme_mode`, `household_name`)
  - `monthly_income` (`id`, `month_key`, `source`, `amount`, `notes`, `created_at`)
  - `food_expenses` (`id`, `month_key`, `title`, `category_group` [`groceries` | `dining`], `subcategory`, `amount`, `expense_date`, `is_recurring`, `notes`, `created_at`)
- **Web (Chrome preview)**: Lightweight compatible web storage fallback implementing the same `BudgetStorageService` interface.

## Planned Screens & Navigation

- **Dashboard**: Total food expenditure, actual food cost ratio, remaining income, groceries vs. dining breakdown, recent activity.
- **Expenses**: Monthly food transaction ledger with search, filtering, sorting, add/edit/delete.
- **Income**: Monthly household income entries and source summary.
- **Analytics**: Multi-month food cost ratio trends and groceries vs. dining comparisons.
- **Settings**: Preferences (theme mode, household name, currency display), data summary/export preview, and reset.

Navigation uses Material 3 responsive patterns (`NavigationBar` on narrow/mobile screens, `NavigationRail` on tablet/desktop viewports).

## Planned `lib/` Structure

```text
Source-Code/lib/
  main.dart                 # Application entry point
  app.dart                  # Root MaterialApp (Material 3)
  core/                     # Theme, constants, INR formatters, responsive helpers
  domain/                   # Models, ratio calculator, repository/service contracts
  data/                     # Storage interface, SQLite implementation, web fallback
  state/                    # Reactive controllers for monthly data & UI state
  ui/
    widgets/                # Reusable KPI cards, ratio display, charts, states
    screens/                # Dashboard, Expenses, Income, Analytics, Settings
```

## 25-Prompt Roadmap

| # | Phase | Deliverable |
| :---: | :--- | :--- |
| 1 | Setup | `IMPLEMENTATION_PLAN.md` + lightweight Flutter Material 3 starter project (`Source-Code/`) |
| 2 | Setup | Finance theme (Material 3 light & dark), color tokens, typography, responsive breakpoints |
| 3 | Setup | Domain folder skeleton & INR formatting/validation utilities |
| 4 | Data | Domain models (`MonthlyIncome`, `FoodExpense`, `FoodCategory`, `HouseholdSettings`) |
| 5 | Data | Common `BudgetStorageService` interface & repository contracts |
| 6 | Data | Android SQLite database helper, schema & migrations (`sqflite`) |
| 7 | Data | Android SQLite CRUD & monthly aggregate queries |
| 8 | Data | Lightweight Web storage fallback implementing `BudgetStorageService` |
| 9 | Data | `FoodRatioCalculator` & `BudgetRepository` (actual ratio, remaining income, edge cases) |
| 10 | State | Reactive controllers (selected month, incomes, expenses, dashboard summary) |
| 11 | Shell | Responsive navigation shell (`NavigationBar` / `NavigationRail` + quick-add trigger) |
| 12 | UI Kit | Reusable KPI cards, INR currency text, ratio indicator, empty/loading states |
| 13 | Screens | Dashboard KPI summary grid (Total Food Spend, Food Cost Ratio, Remaining Income, Split) |
| 14 | Screens | Dashboard Food Cost Ratio visual card with clearly labelled illustrative interpretation |
| 15 | Screens | Dashboard Expense Breakdown chart (Groceries vs Dining) & recent transactions |
| 16 | Screens | Add/Edit Expense modal/form with validation, category/subcategory & date picker |
| 17 | Screens | Expenses Ledger screen with search, Groceries/Dining filters, sort & edit/delete |
| 18 | Screens | Income Management screen (add/edit/delete monthly household income sources) |
| 19 | Screens | Analytics & Trends screen (multi-month food cost ratio & category comparisons) |
| 20 | Screens | Settings screen (theme mode, household profile, CSV export preview, clear data) |
| 21 | Polish | Optional sample household dataset loader for demo exploration |
| 22 | Polish | Responsive refinement across mobile, tablet, and desktop/web viewports |
| 23 | Polish | Accessibility labels, keyboard handling, form polish & smooth state transitions |
| 24 | Release | App branding (app label, icons, splash config) & documentation updates |
| 25 | Release | Final release build configuration & completion summary |

## Technical Notes & Risks

- **Zero-income edge case**: Ratio calculation must safely guard against division by zero and display a clear prompt when no monthly income is recorded.
- **No fixed ratio target**: Do not enforce a hardcoded 20% threshold; all ratio interpretations must be explicitly marked as illustrative.
- **Platform parity**: Both SQLite (Android) and web storage fallback (Chrome) must conform to the same `BudgetStorageService` contract.
- **Template integrity**: Do not modify college template configuration files (`.gitignore`, `CHANGELOG.md`, `opencode.json`, `PROMPT.md`, `README.md`, `setup/`, `apk/`, `assets/`).
