# Run only on the frozen v0.1.0 baseline to establish comparison fixtures.
extends SceneTree
const Reign = preload("res://sim/reign.gd")

func _initialize():
 if ProjectSettings.get_setting("application/config/version") != "0.1.0":
  push_error("Capture is only allowed on the frozen v0.1.0 baseline.")
  quit(1)
  return
 var model = Reign.new()
 var keys = model.data.orders.keys()
 var base = model.state.duplicate(true)
 var digest = HashingContext.new()
 digest.start(HashingContext.HASH_SHA256)
 var legal = 0
 for mask in range(1 << keys.size()):
  model.state = base.duplicate(true)
  for j in range(keys.size()):
   if mask & (1 << j):
    model.toggle(keys[j])
    if keys[j] in Reign.OBJECTIONS: model.state.consent.append(keys[j])
  var quote = model.preview()
  var ok = model.resolve()
  if ok: legal += 1
  digest.update((JSON.stringify([mask, quote, ok, model.state])+"\n").to_utf8_buffer())
 var cases = []
 for specimen in [
  {"id":"no_orders","plan":[]},
  {"id":"grid_and_supply","plan":["I01","G01","P01"]},
  {"id":"financed_grid","plan":["I01","E01","P01"]},
  {"id":"clinic_exemption","plan":["E02","P01","L01"],"consent":["E02"]},
  {"id":"maintenance_experience","plan":["S01","H01","N01"],"answers":{"4":4,"3":0}},
  {"id":"project_and_disclosure","plan":["I01","M01","R01"],"consent":["R01"]},
  {"id":"missing_consent","plan":["P02"]},
  {"id":"conflicting_supply","plan":["P01","P02"],"consent":["P02"]},
  {"id":"missing_contract","plan":["M01"]},
 ]:
  model.state = base.duplicate(true)
  for k in Reign.SEQ: model.state.answers[k] = -1
  model.state.king = "King Test Arven"
  model.state.answers.merge(specimen.get("answers",{}),true)
  model.state.plan = specimen.plan
  model.state.consent = specimen.get("consent",[])
  var input = model.state.duplicate(true)
  var profile = model.profile()
  var quote = model.preview()
  var ok = model.resolve()
  cases.append({"id":specimen.id,"input":input,"profile":profile,"preview":quote,"resolved":ok,"output":model.state.duplicate(true)})
 var f = FileAccess.open("res://tests/fixtures/q1_baseline.json",FileAccess.WRITE)
 f.store_string(JSON.stringify({"source":"v0.1.0","engine":Engine.get_version_info().string,"keys":keys,"accepted_count":legal,"digest":digest.finish().hex_encode(),"cases":cases},"  "))
 f.close()
 print("Captured ",legal," accepted combinations and ",cases.size()," labeled fixtures.")
 quit()
