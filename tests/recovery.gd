extends SceneTree
const Crown=preload("res://sim/crown.gd")
const Economy=preload("res://sim/economy.gd")
var count:=0
var failures:=0

func check(value:bool,description:String)->void:
 count+=1
 if not value:
  failures+=1
  print("FAIL ",description)

func _initialize()->void:
 call_deferred("run")

func run()->void:
 var slot:="user://recovery_test_%d.json"%OS.get_process_id()
 var g=Crown.new()
 g.close_turn(1)
 g.close_turn(2)
 print("Q3 hold: ",g.forecast().close)
 for k in ["Levy","Tariff","Bond","Notes"]:
  var hold:int=g.forecast().close
  check(hold<1500000 and g.forecast(k).close>hold and g.blocked(k)=="","recovery "+k)
  var snap=g.s.duplicate(true)
  check(g.trigger_decree(k) and g.forecast().close>hold,"post "+k)
  g.s=snap
 g.s.pools.Cash=0
 for k in ["Bond","Notes"]:
  check(g.forecast(k).close<1500000 and g.blocked(k)=="","severe deficit "+k)
 var before=JSON.stringify(g.s)
 check(not g.trigger_decree("Clinics") and JSON.stringify(g.s)==before,"new unfunded spending rejected")
 g.shift("Chamber",-10)
 check(g.blocked("Notes").contains("votes"),"majority required")
 check(g.blocked("Port").contains("deadline"),"deadline required")
 check(g.blocked("Grid").contains("First enact"),"prerequisite")
 g=Crown.new()
 # This fixture was written by the original 0.2.2 build before changes.
 g.current_rules.Levy[4]=999
 g.current.sectors.Manufacturing[0]=1000
 var saved=g.read_save("res://tests/fixtures/old022.json")
 check(saved.get("calibration")=="022","historical replay independent of live balance")
 if not saved.is_empty():
  g.s=saved
  check(g.forecast().close==1059943 and g.forecast("Levy").close==1152038,"legacy prices")
  check(g.trigger_decree("Levy") and g.run_months(3),"legacy recovery")
  check(g.save_game(slot),"legacy checkpoint")
  var copy=Crown.new()
  copy.s=copy.read_save(slot)
  check(copy.run_months(3,"august") and copy.s.pools.Cash==1152038,"old calibration resumes")
  var bad=copy.s.duplicate(true)
  bad.calibration="unknown"
  var file=FileAccess.open(slot,FileAccess.WRITE)
  file.store_string(JSON.stringify(bad))
  file.close()
  check(g.read_save(slot).is_empty(),"unknown calibration rejected")
 for key in ["Ice","Tools","Clinics","Rooms","Training","Freight"]:
  var group={"Ice":"Fisheries","Tools":"Machinery","Clinics":"Health","Rooms":"Tourism","Training":"Education","Freight":"Transport"}[key]
  var policy=Crown.new()
  var baseline=Crown.new()
  var q:=3 if key=="Freight" else 1
  for world in [policy,baseline]:
   if q==3:
    world.trigger_decree("Notes")
    world.close_turn(1)
    world.close_turn(2)
    world.shift("Chamber",5)
  check(policy.trigger_decree(key),"eligible "+key)
  for t in range(q,5):
   for world in [baseline,policy]:
    var f=world.forecast()
    check(world.close_turn(t) and world.s.pools.Cash==f.close,"cash "+key)
    var report=world.s.econ.reports.back()
    check(report.detail.size()==19 and report.detail.values().reduce(Economy.add,0)==report.real and report.employment.values().reduce(Economy.add,0)==report.jobs,"national totals")
    for parent in world.current.industries:
     var y:=0
     var jobs:=0
     for child in world.current.industries[parent]:
      y+=report.detail[child]
      jobs+=report.employment[child]
     check(y==report.output[parent] and jobs==world.s.econ.jobs[parent],"industry reconciliation "+parent)
   if t==q+int(key=="Tools"):
    check(policy.s.econ.reports.back().detail[group]>baseline.s.econ.reports.back().detail[group],"real effect "+key)
   check(policy.save_game(slot) and not policy.read_save(slot).is_empty(),"replay "+key)
 var ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.start()
 ui.board()
 ui.industry_view()
 for i in 2:
  ui.start()
  ui.begin("ministers")
  ui.choose(i)
  ui.choose(i)
  ui.finish_chapter()
  check(ui.realm.get_var("briefed")==1,"ministerial audience")
  ui.realm.close_turn(1)
  ui.realm.close_turn(2)
  ui.begin("return_visit")
  ui.choose(0)
  ui.choose(i)
  ui.finish_chapter()
  check(ui.realm.get_var("followed")==1,"council follow-up")
  ui.industry_view()
  await process_frame
 for relationship in [-2,0,2]:
  ui.realm=Crown.new()
  ui.realm.s.turn=5
  ui.realm.shift("Elin",relationship)
  ui.realm.shift("Tomas",5)
  ui.realm.shift("Chamber",-5)
  ui.board()
  var words:=""
  for node in ui.find_children("*","Label",true,false): words+=node.text
  check(words.contains("A message from Elin"),"unconditional ending")
  check(not words.contains("ring once") and not ui.realm.coup(),"loyal family")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 print("Recovery, industries and narrative checks ",count," failures ",failures)
 quit(failures)
