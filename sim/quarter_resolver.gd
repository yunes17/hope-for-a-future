extends RefCounted

## Resolves the compact quarter on a copy. No UI or persistence dependencies.
const Planner = preload("res://sim/order_planner.gd")
const Ledger = preload("res://sim/quarter_ledger.gd")
const Biography = preload("res://sim/biography.gd")

static func resolve(state: Dictionary, data: Dictionary) -> Dictionary:
 var v=Planner.preview(state, data)
 if state.closed or not v.errors.is_empty(): return {}
 var p=state.plan
 var next=state.duplicate(true)
 next.union+=4 if Biography.answer(state, "3")==0 else 0
 var ledger=Ledger.calculate(int(next.cash), int(next.debt), int(v.expense), int(v.financing))
 next.cash=ledger.cash
 next.debt=ledger.debt
 next.months.append_array(ledger.months)
 if next.cash!=v.close: return {}
 for k in p:
  var receipt=""
  match k:
   "I01":
    next.commitments.append("Rell Works   /   150M each in Q2, Q3 and Q4. Commissioning still required.")
    receipt="Deposit received. The Greens accept the pledge as fulfilled. No new power yet."
   "G01":
    next.union+=3
    receipt="Shared-meter credits reached tenants. Food affordability +4 for Q1 only. Union trust +3."
   "E01":
    next.commitments.append("Domestic notes   /   600M due Q1 2030. Interest 16.8M quarterly from April.")
    receipt="600M issued at 11.2%. Principal is financing."
   "E02":
    next.commitments.append("Vacancy freeze   /   Q2–Q3 payroll −40M and administration −3. Clinics exempt.")
    receipt="Labor accepted the clinical exemption."
   "P01","P02":
    var sela=k=="P01"
    next.commitments.append("Sela   /   60 units for 90M extra per quarter from Q3 2027 through Q2 2029." if sela else "Oris   /   40 units for 70M extra per quarter from Q3 2027 through Q2 2028.")
    receipt="Sela confirmed the renewal." if sela else "Open tender accepted. A 20-unit gap remains."
   "H01":
    next.capital-=2
    receipt="Mera will host survey talks with fishing representatives. Capital −2."
   "O01":
    next.capital-=5
    next.commitments.append("Greens   /   Fund Venn by Q1 2028.")
    receipt="Extension accepted. Capital −5."
   "L01":
    next.commitments.append("Contracting bill   /   Committee in Q2, vote in Q3.")
    receipt="Pending. Committee accepted the bill for review."
   "S01":
    var gain=9 if Biography.answer(state, "4")==4 else 6
    next.equipment+=gain
    next.maintenance+=5
    receipt="Equipment +%d. Maintenance +5."%gain
   "N01": receipt="Mera corroborated the survey report." if "H01" in p else "Partial. Without Mera the survey remains unverified."
   "M01":
    next.legitimacy+=3
    next.contractor_trust=46
    receipt="Invoices published. Legitimacy +3. Rell trust −4."
   "R01":
    next.energy_trust=54
    next.commitments.append("Acting director   /   Additional crew reserved for Q2.")
    receipt="Declaration published. Energy minister trust −4."
   "D01": receipt="Hospital service protected during Q1. Reserve expired in March."
  next.journal.append([k,receipt])
 if not ("P01" in p or "P02" in p): next.commitments.append("Supply   /   Replace 60 imported units before July.")
 if not ("I01" in p or "O01" in p): next.commitments.append("Greens   /   Fund Venn by September.")
 next.commitments.append("Treasury   /   600M principal due September 2027.")
 next.closed=true
 return next
