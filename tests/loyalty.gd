extends SceneTree
const Crown=preload("res://sim/crown.gd")
var checks:=0
var failures:=0
func check(ok:bool,msg:String)->void:
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",msg)
func _initialize()->void:
 call_deferred("run")
func shown(ui,title:String)->bool:
 for b in ui.find_children("*","Button",true,false):
  if b.text.begins_with(title): return true
 return false
func run()->void:
 var ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 var slot:="user://loyalty_%d.json"%OS.get_process_id()
 ui.save_path=slot
 for route in 2:
  for motive in ["family_first","listen","command"]:
   ui.start()
   var game=ui.realm
   game.set_flag(motive,true)
   game.shift("Elin",-2)
   ui.close2050(1)
   ui.resume(slot+".auto")
   game=ui.realm
   check(game.s.pending=="february" and game.s.months.size()==1,"January checkpoint")
   ui.choose(route)
   check(game.get_var("ward_answered")==1 and game.get_var("Elin")==-2,"emergency understood")
   check(game.get_var("lunch")==int(motive=="family_first"),"promise remembered")
   check(game.get_var("Energy")==[1,3][route] and game.get_var("Coast")==-route,"aid cost")
   ui.finish_chapter()
   check(game.s.turn==2 and game.s.months.size()==3 and game.get_var("Chamber")==int(motive=="listen"),"spring")
   await process_frame
 for mandate in 2:
  for defeat in [true,false]:
   ui.start()
   var world=ui.realm
   for t in [1,2,3]: world.close_turn(t)
   world.shift("Tomas",10)
   world.shift("Elin",-10)
   ui.begin("safeguards")
   ui.choose(mandate)
   check(world.get_var("security_set")==1 and world.get_var("guard_mandate")==mandate,"order")
   world.s.opinions.Chamber=-10 if defeat else 10
   world.close_turn(4)
   check(world.coup()==(defeat and mandate==1),"institutional coup")
   ui.board()
   var words:=""
   for n in ui.find_children("*","Label",true,false): words+=n.text
   check(words.contains("ring once")==world.coup(),"Elin calls")
   await process_frame
 ui.start()
 var g=ui.realm
 for key in ["Audit","Grid","Freight","Extension"]:
  var before:=JSON.stringify(g.s)
  check(not g.visible_orders().has(key) and not g.trigger_decree(key) and before==JSON.stringify(g.s),"hidden "+key)
 g.set_flag("manifest",true)
 check(g.revealed("Audit"),"foreman evidence")
 var old:Dictionary=g.read_save("res://tests/fixtures/old023.json")
 check(old.get("turn")==3 and old.get("calibration")=="023","import 023")
 var title:String=g.rules.Extension[0]
 for key in ["Notes","Port","Grid"]:
  check(g.trigger_decree(key),"pass "+key)
 for q in [1,2,3]:
  ui.district("Venn")
  check(not shown(ui,title),"district opens on context")
  ui.council("Assembly","Health","Venn")
  check(shown(ui,title)==(q==3),"district portfolio "+str(q))
  ui.council("Assembly","Health")
  check(shown(ui,title)==(q==3),"council quarter "+str(q))
  check(g.revealed("Freight")==(q==3),"summer only")
  if q<3:
   check(not g.trigger_decree("Extension"),"not finished")
   g.close_turn(q)
  await process_frame
 check(old.get("ledger")==g.s.ledger and old.get("months")==g.s.months and old.get("pools",{}).get("Cash")==g.get_var("Cash"),"retained financial history")
 check(old.get("flags",{}).get("called",false) and not old.flags.has("lunch"),"historic phone choice")
 check(g.save_game(slot),"save before expansion")
 var saved:Dictionary=g.read_save(slot)
 check(not saved.is_empty() and not saved.flags.has("lunch"),"no invented promises")
 g.s=saved
 var energy:int=g.get_var("Energy")
 var close:int=g.forecast().close
 check(g.trigger_decree("Extension"),"expansion "+g.blocked("Extension"))
 check(not g.trigger_decree("Extension") and g.get_var("Energy")==energy+1,"single grant")
 check(g.forecast().close==close-60000,"one payment forecast")
 g.close_turn(3)
 check(g.get_var("Cash")==close-60000 and g.forecast().fees==0,"posted once")
 check(g.save_game(slot) and g.read_save(slot).signed.has("Extension"),"replay expansion")
 check(not g.revealed("Freight"),"expired")
 for path in [slot,slot+".auto"]: DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
 print("Family and eligibility checks ",checks," failures ",failures)
 quit(failures)
