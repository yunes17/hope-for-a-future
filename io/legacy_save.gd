extends RefCounted

## Retains the original path and schema. Reject malformed saves without mutating the live session.
const PATH = "user://reign01.json"
const Biography = preload("res://sim/biography.gd")
const Prologue = preload("res://sim/prologue.gd")
const Planner = preload("res://sim/order_planner.gd")
const Ledger = preload("res://sim/quarter_ledger.gd")
const INTEGER_KEYS = ["cash","debt","capital","legitimacy","union","equipment","maintenance"]

static func whole(value: Variant) -> bool:
 return (value is int) or (value is float and is_finite(value) and abs(value) <= 9007199254740991.0 and value == floor(value))

static func validate(x: Variant, data: Dictionary) -> bool:
 if not x is Dictionary or x.get("version") != 1: return false
 if not x.get("king") is String or not x.get("answers") is Dictionary or not x.get("closed") is bool: return false
 for key in ["plan","consent","journal","months","commitments"]:
  if not x.get(key) is Array: return false
 for key in INTEGER_KEYS:
  if not whole(x.get(key)): return false
 for key in ["contractor_trust","energy_trust"]:
  if x.has(key) and not whole(x[key]): return false
 for key in Biography.SEQ:
  var choice: Variant = x.answers.get(key)
  if not whole(choice) or choice < -1 or choice >= data.q[key][1].size(): return false
 if x.has("prologue"):
  var run=Prologue.replay(x.prologue)
  if run == null: return false
  for key in Biography.SEQ:
   if int(x.answers[key]) != run.answers[key]: return false
 for code in x.plan:
  if not code is String or not data.orders.has(code) or x.plan.count(code) != 1: return false
 for code in x.consent:
  if not code is String or not code in x.plan or not Planner.OBJECTIONS.has(code): return false
 for note in x.commitments:
  if not note is String: return false
 if not x.closed:
  return x.months.is_empty() and x.journal.is_empty() and x.cash==2800000 and x.debt==60680000
 if x.months.size() != 3 or x.journal.size() != x.plan.size(): return false
 var last_cash: int = 2800000
 var debt: int = 60680000
 for row in x.months:
  if not row is Array or row.size() != 7: return false
  for amount in row:
   if not whole(amount): return false
  if row[0] != last_cash or row[6] != row[0]+row[1]-row[2]-row[3]-row[4]+row[5]: return false
  last_cash = int(row[6])
  debt += int(row[5])
 if x.cash != last_cash or x.debt != debt: return false
 var opening: Dictionary = x.duplicate(true)
 opening.cash=2800000
 opening.debt=60680000
 var terms: Dictionary = Planner.preview(opening,data)
 if not terms.errors.is_empty() or terms.close!=x.cash: return false
 var expected: Dictionary = Ledger.calculate(2800000,60680000,int(terms.expense),int(terms.financing))
 for m in range(3):
  for n in range(7):
   if expected.months[m][n]!=x.months[m][n]: return false
 if expected.debt!=x.debt: return false
 for i in range(x.journal.size()):
  var receipt: Variant = x.journal[i]
  if not receipt is Array or receipt.size() != 2 or receipt[0] != x.plan[i] or not receipt[1] is String: return false
 return true

static func decode_file(path: String) -> Variant:
 if not FileAccess.file_exists(path): return null
 var decoder = JSON.new()
 if decoder.parse(FileAccess.get_file_as_string(path)) != OK: return null
 return decoder.data

static func write(path: String, state: Dictionary, data: Dictionary) -> bool:
 if not validate(state,data): return false
 var f = FileAccess.open(path+".tmp",FileAccess.WRITE)
 if not f: return false
 f.store_string(JSON.stringify(state))
 f.close()
 if not validate(decode_file(path+".tmp"),data): return false
 return DirAccess.rename_absolute(ProjectSettings.globalize_path(path+".tmp"),ProjectSettings.globalize_path(path))==OK

static func read(path: String, data: Dictionary) -> Dictionary:
 if not FileAccess.file_exists(path): return {}
 var x: Variant = decode_file(path)
 if not validate(x,data): return {}
 for key in x:
  if x[key] is float and whole(x[key]): x[key]=int(x[key])
 if x.has("prologue"):
  x.prologue.version=int(x.prologue.version)
  for entry in x.prologue.trail: entry[1]=int(entry[1])
 return x
