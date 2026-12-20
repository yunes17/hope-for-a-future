extends RefCounted

## Compact v0.1 first-quarter ledger. Amounts are integer thousands of crowns.
## These schedules are fixtures until dated obligations arrive in v0.1.2/3.
const RECEIPTS = [1666667, 1666667, 1666666]
const OPERATIONS = [1533333, 1533333, 1533334]
const INTEREST = [270067, 270067, 270066]

static func calculate(opening_cash: int, opening_debt: int, expense_m: int, financing_m: int) -> Dictionary:
 var cash: int = opening_cash
 var debt: int = opening_debt
 var months: Array = []
 for month in range(3):
  var opening: int = cash
  var receipts: int = RECEIPTS[month]
  var operations: int = OPERATIONS[month]
  var interest: int = INTEREST[month]
  var expense: int = expense_m * 1000 if month == 0 else 0
  var financing: int = financing_m * 1000 if month == 0 else 0
  cash += receipts - operations - interest - expense + financing
  debt += financing
  months.append([opening, receipts, operations, interest, expense, financing, cash])
 return {"cash":cash, "debt":debt, "months":months}
