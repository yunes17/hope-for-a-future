extends SceneTree
## No Control nodes, .tscn instances, or rendering calls.
const Reign = preload("res://sim/reign.gd")
const Planner = preload("res://sim/order_planner.gd")
const Resolver = preload("res://sim/quarter_resolver.gd")
const Ledger = preload("res://sim/quarter_ledger.gd")
const Saves = preload("res://io/legacy_save.gd")
const FIXTURE_PATH = "res://tests/fixtures/q1_baseline.json"
var failures: int = 0
var assertions: int = 0

func check(condition: bool, label: String) -> void:
 assertions += 1
 if not condition:
  failures += 1
  printerr("FAIL: ",label)

func _initialize() -> void:
 run.call_deferred()

func equivalent(a: Variant,b: Variant) -> bool:
 if a is Dictionary and b is Dictionary:
  if a.size()!=b.size(): return false
  for key in a:
   if not b.has(key) or not equivalent(a[key],b[key]): return false
  return true
 if a is Array and b is Array:
  if a.size()!=b.size(): return false
  for i in range(a.size()):
   if not equivalent(a[i],b[i]): return false
  return true
 if (a is int or a is float) and (b is int or b is float): return a==b
 return a==b

func run() -> void:
 var fixture: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(FIXTURE_PATH))
 var model = Reign.new()
 var old_content: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/legacy_content.json"))
 check(equivalent(model.data,old_content),"Legacy content IDs, indices and terms are unchanged")
 check(model.data.q.size()==15,"15 memory and address prompts")
 check(model.data.cab.size()==6,"six cabinet statements")
 check(model.data.orders.size()==14,"14 policy definitions")
 for key in Reign.SEQ:
  check(model.data.q.has(key) and not model.data.q[key][1].is_empty(),"nonempty prompt "+key)
 for code in model.data.orders:
  var order: Array = model.data.orders[code]
  check(order.size()==5 and order[1]>=0 and order[2]>0,"valid price and staff "+code)
 check(fixture["keys"]==model.data.orders.keys(),"frozen order sequence")
 var frozen_state: Dictionary = model.state.duplicate(true)
 var digest = HashingContext.new()
 digest.start(HashingContext.HASH_SHA256)
 var legal: int = 0
 var keys: Array = model.data.orders.keys()
 for mask in range(1<<keys.size()):
  model.state=frozen_state.duplicate(true)
  for j in range(keys.size()):
   if mask & (1<<j):
    model.toggle(keys[j])
    if keys[j] in Reign.OBJECTIONS: model.state.consent.append(keys[j])
  var before: String = JSON.stringify(model.state)
  var quote: Dictionary = Planner.preview(model.state,model.data)
  check(JSON.stringify(model.state)==before,"preview is pure "+str(mask))
  var next: Dictionary = Resolver.resolve(model.state,model.data)
  check(JSON.stringify(model.state)==before,"resolver leaves input intact "+str(mask))
  var ok: bool = model.resolve()
  check(ok==not next.is_empty(),"facade uses resolver "+str(mask))
  if ok:
   legal+=1
   check(equivalent(model.state,next),"facade commits candidate "+str(mask))
   var rows: Array = model.state.months
   check(rows.size()==3,"monthly postings "+str(mask))
   var cash: int = 2800000
   var principal: int = 60680000
   for row in rows:
    check(row[0]==cash,"opening continuity "+str(mask))
    cash += int(row[1])-int(row[2])-int(row[3])-int(row[4])+int(row[5])
    principal += int(row[5])
    check(row[6]==cash,"cash conservation "+str(mask))
   check(model.state.cash==cash and model.state.debt==principal,"closing balances "+str(mask))
   check(model.state.cash==2800000+5000000-4600000-810200-int(quote.expense)*1000+int(quote.financing)*1000,"independent quarterly identity "+str(mask))
   check(model.state.journal.size()==model.state.plan.size(),"one receipt per order "+str(mask))
  else:
   check(JSON.stringify(model.state)==before,"rejected package is pure "+str(mask))
  digest.update((JSON.stringify([mask,quote,ok,model.state])+"\n").to_utf8_buffer())
 var actual_digest: String = digest.finish().hex_encode()
 check(legal==int(fixture.accepted_count),"baseline legal count")
 check(actual_digest==fixture.digest,"entire baseline result digest")
 print("Order packages: 16384; accepted: ",legal,"; baseline digest: ",actual_digest)
 var file_path: String = "user://narrows_foundation_test_"+str(OS.get_process_id())+".json"
 for c in fixture.cases:
  model.state=c.input.duplicate(true)
  check(model.profile()==c.profile,"profile "+c.id)
  check(equivalent(model.preview(),c.preview),"preview "+c.id)
  check(model.resolve()==c.resolved,"resolution "+c.id)
  check(equivalent(model.state,c.output),"output "+c.id)
  check(Saves.validate(c.input,model.data),"valid baseline input "+c.id)
  check(Saves.validate(c.output,model.data),"valid baseline output "+c.id)
  for snapshot in [c.input,c.output]:
   model.state=snapshot.duplicate(true)
   check(model.save_game(file_path),"save "+c.id)
   var restored = Reign.new()
   check(restored.restore(file_path),"restore "+c.id)
   check(equivalent(restored.state,snapshot),"schema 1 round trip "+c.id)
   check(equivalent(restored.preview(),model.preview()),"read result "+c.id)
 var legitimate: Dictionary = fixture.cases[1].output.duplicate(true)
 model.state=legitimate.duplicate(true)
 check(model.save_game(file_path),"valid file before corruption")
 var prior_bytes: String = FileAccess.get_file_as_string(file_path)
 var invalid: Dictionary = legitimate.duplicate(true)
 invalid.months[1][6]+=1
 model.state=invalid
 check(not model.save_game(file_path),"reject corrupt ledger on write")
 check(FileAccess.get_file_as_string(file_path)==prior_bytes,"failed save preserves existing valid file")
 model.state=legitimate.duplicate(true)
 var invalid_types: Dictionary = legitimate.duplicate(true)
 invalid_types.answers["1"]=0.5
 check(not Saves.validate(invalid_types,model.data),"reject fractional answer")
 invalid_types=legitimate.duplicate(true)
 invalid_types["cash"]="not money"
 check(not Saves.validate(invalid_types,model.data),"reject invalid balance type")
 var f=FileAccess.open(file_path,FileAccess.WRITE)
 f.store_string("{broken")
 f.close()
 check(not model.restore(file_path),"reject malformed JSON")
 check(equivalent(model.state,legitimate),"failed restore retains live state")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(file_path))
 var example: Dictionary = Ledger.calculate(2800000,60680000,310,0)
 check(example.cash==2079800,"ledger reference")
 check(example.months[0]==[2800000,1666667,1533333,270067,310000,0,2353267],"January rounding")
 print("Foundation checks: ",assertions,"; failures: ",failures)
 quit(0 if failures==0 else 1)
