extends RefCounted

## Read-only validation and financial preview.
const Ledger = preload("res://sim/quarter_ledger.gd")
const OBJECTIONS = {"E02":"Labor will sign only if clinics are exempt. Save 40M per quarter instead of 60M. Administration falls by 3 instead of 5.","P02":"Justice requires publication of the entire tender. Authorize open bidding to secure Oris supply.","R01":"Energy requires a public conflict declaration from the acting director before appointment."}

static func preview(state: Dictionary, data: Dictionary) -> Dictionary:
 var p=state.plan
 var result={"staff":0,"expense":0,"financing":600 if "E01" in p else 0,"errors":[]}
 for k in p:
  result.staff+=int(data.orders[k][2])
  result.expense+=int(data.orders[k][1])
  if k in OBJECTIONS and not k in state.consent: result.errors.append(k+" requires assent to the revised terms.")
 if result.staff>6: result.errors.append("Release %d staff before signing."%(result.staff-6))
 if "I01" in p and "O01" in p: result.errors.append("Sign the grid contract or seek an extension. Choose one.")
 if "P01" in p and "P02" in p: result.errors.append("Choose one supplier.")
 if "M01" in p and not "I01" in p: result.errors.append("Invoice disclosure requires the Venn contract.")
 result.close=Ledger.calculate(int(state.cash), int(state.debt), int(result.expense), int(result.financing)).cash
 if result.close<1500000: result.errors.append("Protected reserve breached.")
 return result
