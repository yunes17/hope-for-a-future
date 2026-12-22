extends SceneTree
const Crown=preload("res://sim/crown.gd")
var checks:=0
var failures:=0
var ui
func check(ok:bool,msg:String)->void:
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",msg)

func _initialize()->void:
 call_deferred("run")

func talk(k:String,first:int,last:int)->void:
 ui.begin(k)
 check(ui.chapter==k and ui.ink.current_choices.size()==2,k+" start")
 ui.choose(first)
 check(ui.ink.current_choices.size()>last,k+" decision")
 ui.choose(last)
 ui.finish_chapter()
 check(ui.realm.invitation()=="",k+" consumed")

func run()->void:
 var slot:="user://living_test_%d.json"%OS.get_process_id()
 var g=Crown.new()
 check(g.modern() and g.recovery()==0 and g.satisfaction()==48,"start")
 check(g.trigger_decree("Foundry") and g.get_var("Inland")==1 and g.get_var("Engineering")==0,"support before production")
 check(not g.trigger_decree("Foundry") and g.get_var("Inland")==1,"no repetition")
 check(g.trigger_decree("Halls") and g.recovery()==2 and g.satisfaction()==53,"absolute faith support")
 check(g.trigger_decree("Battery") and not g.get_var("battery_ready"),"waiting")
 check(g.close_turn(1) and g.get_var("Authority")==8 and g.get_var("battery_ready"),"recovery and delivery")
 check(g.close_turn(2) and g.get_var("Engineering")==2 and g.get_var("Authority")==8,"completion and cap")
 g=Crown.new()
 check(not g.revealed("Observers") and not g.revealed("Corridor"),"no premature deal")
 for k in ["Notes","Drives","Battery","Fuel","Bond"]:
  check(g.trigger_decree(k),"pass "+k)
 check(g.readiness()==0 and g.reputation()==-1,"naval signal before readiness")
 g.close_turn(1)
 check(g.readiness()==1,"drives delivered")
 g.set_flag("refit",true)
 check(g.readiness()==1,"no double credit")
 g.set_flag("refit",false)
 g.set_flag("mera",true)
 g.close_turn(2)
 g.set_flag("accord",true)
 check(g.revealed("Corridor") and g.blocked("Corridor").contains("inspectors"),"reputation gate")
 check(g.trigger_decree("Observers") and g.reputation()==2 and g.trigger_decree("Corridor"),"trade ratification")
 check(not g.trigger_decree("Corridor") and g.karsin_response().contains("accepts"),"rival response")
 var e=g.current.initial()
 var no=g.current.initial()
 var both=g.current.initial()
 for m in [7,8,9]:
  g.current.month(e,g.s.signed,m,0,2)
  g.current.month(no,{},m,0,2)
  g.current.month(both,{"Ferries":3,"Corridor":3},m,0,2)
  check(e.history.back().exports>=no.history.back().exports and e.history==both.history,"shipping cap")
 check(e.history[0].exports>no.history[0].exports,"effective agreement")
 check(g.run_months(3) and g.save_game(slot),"agreement checkpoint")
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path=slot
 ui.resume(slot)
 g=ui.realm
 var stock:int=g.get_var("Energy")
 check(ui.chapter=="august" and ui.ink.current_choices.size()==3,"mobile choice")
 ui.choose(2)
 check(g.get_var("battery_used")==1 and g.get_var("Energy")==stock and g.readiness()==2,"battery logistics")
 ui.finish_chapter()
 check(g.save_game(slot) and g.read_save(slot)==g.s,"battery replay")
 for choice in [0,1]:
  ui.start()
  g=ui.realm
  if choice==0:
   for k in ["Notes","Fuel","University","Halls"]: check(g.trigger_decree(k),k)
  g.close_turn(1)
  talk("kitchen_table",choice,choice)
  g.close_turn(2)
  check(g.get_var("volunteers")==1-choice,"participation gate")
  var votes:int=g.get_var("Chamber")
  talk("heat_network",choice,choice)
  check(g.get_var("Chamber")==votes+2*(1-choice),"joint endorsement")
  g.close_turn(3)
  ui.begin("sunday_home")
  check(ui.story_text.contains("Daran student")==(choice==0),"completion callback")
  ui.choose(choice)
  ui.choose(choice)
  ui.finish_chapter()
  check(g.invitation()=="" and g.get_var("Elin")==2,"family")
  check(g.save_game(slot) and g.read_save(slot)==g.s,"story replay")
  await process_frame
 g=Crown.new()
 for k in ["Notes","Bond","Drives"]: check(g.trigger_decree(k),"second route "+k)
 g.close_turn(1)
 g.set_flag("refit",true)
 g.close_turn(2)
 g.set_flag("crew_line",true)
 g.set_flag("safe_return",true)
 g.set_flag("standstill",true)
 check(g.reputation()==1 and g.trigger_decree("Observers") and g.trigger_decree("Corridor"),"crew diplomacy restores eligibility")
 check(g.save_game(slot) and g.read_save(slot)==g.s,"protected route replay")
 g=Crown.new()
 for k in ["Tools","Notes","Bond","Drives","Battery","Fuel"]: check(g.trigger_decree(k),"naval route "+k)
 g.close_turn(1)
 g.close_turn(2)
 g.set_flag("war_motion",true)
 check(g.trigger_decree("Passage") and not g.revealed("Corridor"),"naval mandate")
 check(g.run_months(3) and g.save_game(slot),"war checkpoint")
 ui.resume(slot)
 g=ui.realm
 ui.choose(ui.ink.current_choices.size()-1)
 ui.finish_chapter()
 ui.begin("fleet")
 ui.choose(ui.ink.current_choices.size()-2)
 ui.finish_chapter()
 check(g.get_var("hold_line")==1 and g.readiness()==2 and g.close_turn(4) and g.foreign_result().begins_with("Victory"),"drives and battery win without final convoy")
 check(g.save_game(slot) and g.read_save(slot)==g.s,"war replay")
 g=Crown.new()
 g.s.calibration="029"
 g.s.pools.Authority=4
 check(g.recovery()==2 and not g.revealed("Battery"),"prior rules")
 check(g.trigger_decree("Foundry") and g.get_var("Inland")==0,"prior approval")
 check(g.close_turn(1) and g.save_game(slot) and g.read_save(slot)==g.s,"prior replay")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 print("Living kingdom checks ",checks," failures ",failures)
 quit(failures)
