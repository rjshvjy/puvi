# Feature Pack: STOCK
Generated: 2026-12-06T00:54:11.757Z
Routes: 3 | Tables: 8 | Files: 1

## Table of Contents
1. [API Endpoints](#api-endpoints)
2. [Database Dependencies](#database-dependencies)
3. [Backend Implementation](#backend-implementation)
4. [API Service Layer](#api-service-layer)
5. [Frontend Components](#frontend-components)
6. [Data Flow & Integration](#data-flow--integration)

## API Endpoints
```
# stock_lots
GET    /api/stock/lots
# stock_reconcile
GET    /api/stock/reconcile
# stock_sync
POST   /api/stock/sync
```

## Database Dependencies
| Table | Shared With | Risk | Impact |
|-------|-------------|------|--------|
| batch | batch-production, cost-management, masters-crud | 🔴 HIGH | Changes affect 10 other modules |
| blend_batches | blending, masters-crud, sku-production | 🔴 HIGH | Changes affect 5 other modules |
| inventory | batch-production, blending, masters-crud | 🔴 HIGH | Changes affect 8 other modules |
| kept | stock-ledger | 🟡 MEDIUM | Changes affect 1 other modules |
| ledger | stock-ledger | 🟡 MEDIUM | Changes affect 1 other modules |
| materials | batch-production, blending, masters-crud | 🔴 HIGH | Changes affect 11 other modules |
| stock_movements | sku-production, stock-ledger, unknown | 🔴 HIGH | Changes affect 3 other modules |
| used_in_packing | stock-ledger | 🟡 MEDIUM | Changes affect 1 other modules |

## Backend Implementation

## Data Flow & Integration
### 🔗 Cascading Dependencies
- **materials** (HIGH RISK)
  - Shared with: batch-production, blending, masters-crud, material-writeoff, opening-balance, purchase, sku-production, stock-ledger, system-config, writeoff-analytics, unknown
  - Impact: Changes will cascade to these modules
- **inventory** (HIGH RISK)
  - Shared with: batch-production, blending, masters-crud, material-writeoff, opening-balance, purchase, stock-ledger, unknown
  - Impact: Changes will cascade to these modules

### Integration Points

---
*End of Feature Pack*