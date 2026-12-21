extends SceneTree
const Crown=preload("res://sim/crown.gd")
var failures:=0
var checks:=0
var ui
func check(ok:bool,label:String)->void:
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",label)
func _initialize()->void:
 call_deferred("run")
func has_button(prefix:String)->bool:
 for b in ui.find_children("*","Button",true,false):
  if b.text.begins_with(prefix): return true
 return false
func accounts(g)->void:
 var y:=0
 var jobs:=0
 var residents:=0
 var seats:=0
 var govt:=0
 for town in g.districts:
  var d:Dictionary=g.profile(town)
  var local_y:=0
  var local_jobs:=0
  for row in d.lines:
   local_y+=row[1]
   local_jobs+=row[2]
  check(d.output==local_y and d.jobs==local_jobs,town+" reconciles")
  if not g.s.econ.reports.is_empty(): check(d.output==g.s.econ.reports.back().regional[town][0],"regional output")
  residents+=d.population
  seats+=d.seats
  govt+=d.coalition
  y+=d.output
  jobs+=d.jobs
 var first:bool=g.s.econ.reports.is_empty()
 check(residents==18400 and seats==210 and govt==112,"census and seats")
 check(y==(20500000 if first else g.s.econ.reports.back().real),"national output")
 check(jobs==(7722000 if first else g.s.econ.reports.back().jobs),"national employment")
func run()->void:
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.start()
 var g=ui.realm
 var slot:="user://briefing_%d.json"%OS.get_process_id()
 for plan in [[],["Port","Grid"],["Fuel"]]:
  var sample=Crown.new()
  for k in plan: sample.trigger_decree(k)
  for q in [1,2,3,4]:
   var snapshot:=JSON.stringify(sample.s)
   var outlook:=sample.reserve_outlook()
   check(snapshot==JSON.stringify(sample.s),"outlook read-only")
   sample.close_turn(q)
   check(sample.get_var("Energy")==outlook.stock,"projected reserves "+str(q))
   var cuts:=PackedStringArray()
   for row in sample.s.months.slice(-3):
    if row[3]+row[4]<row[5]: cuts.append(Crown.MONTHS[row[0]-1])
   check(cuts==outlook.cuts,"shortage months")
 var before:=JSON.stringify(g.s)
 for k in g.rules:
  check(g.briefs.has(k) and ui.desks.has(g.briefs[k][0]),"brief "+k)
  check(g.briefs[k].size()==(5 if g.house(k)=="Assembly" else 3),"classification "+k)
 for town in g.districts:
  ui.district(town)
  check(not has_button("Put to a vote") and not has_button("Affix"),"report only")
  await process_frame
 ui.briefing()
 ui.council()
 check(not has_button("Order machine tools"),"no mixed docket")
 ui.council("Assembly","Industry")
 check(has_button("Order machine tools") and not has_button("Issue domestic") and not has_button("Reopen the ice"),"portfolios")
 ui.council("Royal decrees","Industry")
 check(has_button("Reopen the ice") and not has_button("Order machine tools"),"separate authority")
 ui.dossier("Tools")
 check(has_button("Read cost") and not has_button("Put to a vote"),"background")
 ui.dossier("Tools",true)
 check(has_button("Put to a vote") and before==JSON.stringify(g.s),"non-mutating preview")
 accounts(g)
 g.shift("Coast",2)
 g.shift("Lantern",2)
 check(g.votes()==109,"tolerance")
 g.shift("Coast",1)
 check(g.votes()==108,"proportionate")
 g.shift("Chamber",-5)
 check(g.votes()==103 and g.division("Clinics").total==106 and g.blocked("Clinics")=="","cross-party")
 check(g.blocked("Port")=="" and not g.can_hear("Port"),"royal prerogative")
 check(g.division("Tools").total==105 and g.blocked("Tools").contains("votes"),"close division")
 check(g.hear("Tools") and g.votes()==103 and g.division("Tools").total==108,"public hearing")
 check(not g.hear("Tools") and not g.hear("Training"),"one sitting")
 check(g.save_game(slot),"hearing save")
 g.s=g.read_save(slot)
 check(g.trigger_decree("Tools") and not g.can_hear("Training"),"hearing persists")
 g.close_turn(1)
 check(g.can_hear("Levy"),"next quarter")
 accounts(g)
 g=Crown.new()
 g.close_turn(1)
 g.close_turn(2)
 g.shift("Chamber",-6)
 check(g.division("Tariff").rescue==4 and g.blocked("Tariff")=="","recovery agreement")
 g=Crown.new()
 g.s=g.read_save("res://tests/fixtures/old022.json")
 accounts(g)
 check(g.division("Levy").total==g.votes() and not g.can_hear("Levy"),"legacy parliament")
 g=Crown.new()
 ui.realm=g
 check(not g.revealed("Stores"),"no prewar stores")
 g.trigger_decree("Notes")
 g.trigger_decree("Bond")
 g.close_turn(1)
 g.close_turn(2)
 g.set_flag("war_motion",true)
 check(g.docket("Assembly","Defence")==["Passage"] and not g.docket("Assembly","Finance").has("Passage"),"defence vote only")
 check(g.trigger_decree("Passage") and not g.revealed("Stores"),"mandate")
 g.close_turn(3)
 check(g.docket("Royal decrees","Defence")==["Stores"],"depot conditional")
 ui.briefing()
 ui.council("Royal decrees","Defence")
 check(has_button("Release naval depot") and not has_button("Authorise"),"defence decree only")
 var cash:int=g.forecast().close
 check(g.trigger_decree("Stores") and g.get_var("Energy")==2 and not g.trigger_decree("Stores"),"depot stock")
 g.close_turn(4)
 check(g.get_var("Cash")==cash-45000 and g.save_game(slot),"depot cost and replay")
 ui.district("Cavo")
 ui.briefing()
 await process_frame
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 print("Briefing checks ",checks," failures ",failures)
 quit(failures)
