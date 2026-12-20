extends RefCounted

const PATH = "user://reign01.json"
const SEQ = ["chair","1","2","4","5","3","family","6","7","8","9","10","11","12","address"]
const OBJECTIONS = {"E02":"Labor will sign only if clinics are exempt. Save 40M per quarter instead of 60M. Administration falls by 3 instead of 5.","P02":"Justice requires publication of the entire tender. Authorize open bidding to secure Oris supply.","R01":"Energy requires a public conflict declaration from the acting director before appointment."}
const TRAITS = [
 [[0,2,1,0],[2,1,0,0],[0,-1,0,1],[0,1,0,0]],
 [[1,0,1,0],[0,0,-1,0],[0,1,0,1]],
 [[0,2,0,0],[1,0,0,2],[0,0,0,-2]],
 [[0,0,1,0],[1,0,0,0],[0,1,0,0]],
 [[2,0,0,0],[-2,0,0,0],[1,0,0,1],[-1,0,0,0]],
 [[0,0,1,0],[0,0,2,0],[0,0,1,0]],
 [[-1,0,0,-2],[1,0,0,1],[0,0,-1,2]],
 [[1,2,0,0],[0,-2,1,0],[0,-1,-2,0]]]
var data = JSON.parse_string(FileAccess.get_file_as_string("res://content/kingdom.json"))
var state = {"version":1,"king":"Sam","answers":{},"plan":[],"consent":[],"closed":false,"journal":[],"months":[],"cash":2800000,"debt":60680000,"capital":50,"legitimacy":62,"union":47,"equipment":65,"maintenance":58,"commitments":[]}

func answer(key):
 return int(state.answers.get(key,-1))

func line(key):
 return data.q[key][1][answer(key)] if answer(key)>=0 else "Kept private"

func profile():
 var axes = [0,0,0,0]
 for i in range(8):
  var a = answer(str(i+5))
  if a>=0:
   for j in range(4):
    axes[j]+=TRAITS[i][a][j]
 var words=[]
 for j in range(4):
  if abs(axes[j])>=2:
   words.append(["consultative","candid","warm","reforming"][j] if axes[j]>0 else ["independent","discreet","reserved","traditional"][j])
 return "Still taking shape" if words.is_empty() else ", ".join(words).capitalize()

func toggle(k):
 if state.closed or not data.orders.has(k): return
 if k in state.plan:
  state.plan.erase(k)
  state.consent.erase(k)
 else: state.plan.append(k)

func preview():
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
 result.close=2389800+1000*(result.financing-result.expense)
 if result.close<1500000: result.errors.append("Protected reserve breached.")
 return result

func resolve():
 var v=preview()
 if state.closed or not v.errors.is_empty(): return false
 var p=state.plan
 var next=state.duplicate(true)
 next.union+=4 if answer("3")==0 else 0
 for m in range(3):
  var opening=next.cash
  var receipts=[1666667,1666667,1666666][m]
  var operating=[1533333,1533333,1533334][m]
  var interest=[270067,270067,270066][m]
  var spend=v.expense*1000 if m==0 else 0
  var issued=v.financing*1000 if m==0 else 0
  next.cash+=receipts-operating-interest-spend+issued
  next.debt+=issued
  next.months.append([opening,receipts,operating,interest,spend,issued,next.cash])
 if next.cash!=v.close: return false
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
    var gain=9 if answer("4")==4 else 6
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
 state=next
 return true

func save_game(path=PATH):
 var f=FileAccess.open(path+".tmp",FileAccess.WRITE)
 if not f: return false
 f.store_string(JSON.stringify(state))
 f.close()
 if not valid(JSON.parse_string(FileAccess.get_file_as_string(path+".tmp"))): return false
 return DirAccess.rename_absolute(ProjectSettings.globalize_path(path+".tmp"),ProjectSettings.globalize_path(path))==OK

func valid(x):
 if not x is Dictionary or x.get("version")!=1: return false
 for key in state:
  if not x.has(key) and key not in ["contractor_trust","energy_trust"]: return false
 if not x.plan is Array or not x.answers is Dictionary or not x.king is String: return false
 for key in SEQ:
  if not x.answers.has(key) or not x.answers[key] is float or x.answers[key]<-1 or x.answers[key]>=data.q[key][1].size(): return false
 for k in x.plan:
  if not data.orders.has(k) or x.plan.count(k)>1: return false
 return true

func restore(path=PATH):
 if not FileAccess.file_exists(path): return false
 var x=JSON.parse_string(FileAccess.get_file_as_string(path))
 if not valid(x): return false
 for k in x:
  if x[k] is float: x[k]=int(x[k])
 state=x
 return true
