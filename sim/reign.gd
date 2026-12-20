extends RefCounted

## Facade retained for the original UI and schema-1 saves.
const Biography = preload("res://sim/biography.gd")
const Planner = preload("res://sim/order_planner.gd")
const Resolver = preload("res://sim/quarter_resolver.gd")
const Saves = preload("res://io/legacy_save.gd")
const PATH = Saves.PATH
const SEQ = Biography.SEQ
const OBJECTIONS = Planner.OBJECTIONS
var data = JSON.parse_string(FileAccess.get_file_as_string("res://content/kingdom.json"))
var state = {"version":1,"king":"Sam","answers":{},"plan":[],"consent":[],"closed":false,"journal":[],"months":[],"cash":2800000,"debt":60680000,"capital":50,"legitimacy":62,"union":47,"equipment":65,"maintenance":58,"commitments":[]}

func answer(key: String) -> int:
 return Biography.answer(state,key)

func line(key: String) -> String:
 return Biography.line(state,data,key)

func profile() -> String:
 return Biography.profile(state)

func toggle(k):
 if state.closed or not data.orders.has(k): return
 if k in state.plan:
  state.plan.erase(k)
  state.consent.erase(k)
 else: state.plan.append(k)

func preview() -> Dictionary:
 return Planner.preview(state,data)

func resolve() -> bool:
 var next=Resolver.resolve(state,data)
 if next.is_empty(): return false
 state=next
 return true

func save_game(path: String = PATH) -> bool:
 return Saves.write(path,state,data)

func valid(x: Variant) -> bool:
 return Saves.validate(x,data)

func restore(path: String = PATH) -> bool:
 var loaded=Saves.read(path,data)
 if loaded.is_empty(): return false
 state=loaded
 return true
