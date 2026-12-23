extends SceneTree
const Crown=preload("res://sim/crown.gd")
var ui
var failures:=0
var checks:=0

func verify(ok:bool,label:String)->void:
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",label)

func _initialize()->void:
 call_deferred("run")

func run()->void:
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 var file:="user://mandate_%s.json"%OS.get_process_id()
 ui.save_path=file
 var g=Crown.new()
 verify(ui.digits(-100)=="-100" and ui.digits(-1200)=="-1,200","signed numbers")
 for name in ["first","second","third"]:
  g.s.king=name
  verify(g.save_game(file+".auto"),"rotate")
 verify(g.read_save(file+".auto.2").king=="first","oldest")
 var broken:=FileAccess.open(file+".auto",FileAccess.WRITE)
 broken.store_string("{}")
 broken.close()
 ui.recover()
 verify(ui.realm.s.king=="second","recover newest valid")
 ui.realm=Crown.new()
 ui.realm.s.pools.Energy=0
 ui.realm.s.pools.Cash=1800000
 ui.enact("Tools")
 verify("Tools" in ui.realm.s.signed,"spending below target without emergency energy")
 ui.statutes("Passed bills")
 verify(ui.find_children("*","Button",true,false).any(func(b):return b.text.contains(ui.realm.policy("Tools").title)),"receipt")
 ui.realm.s.pools.Cash=900000
 ui.dossier("Buy",true)
 verify(ui.realm.blocked("Buy").contains("reserve") and ui.find_children("*","Button",true,false).any(func(b):return b.text.begins_with("Compare")),"blocked preview")
 ui.save_path=Crown.SLOT
 var source:=FileAccess.get_file_as_string("res://content/reign.ink")
 for raw in source.split("\n"):
  if "::" in raw:
   var who:=raw.get_slice("::",0).strip_edges().get_slice(":",1) if raw.begins_with("{") else raw.get_slice("::",0).strip_edges()
   verify(who in ui.FACES or who in ui.scenes.indent_only,"speaker "+who)
 var quarters:={"photograph":3,"last_bus":2,"last_bus_return":4,"law_review":4,"inauguration":4,"summit":3,"kitchen_table":2,"heat_network":3,"sunday_home":4,"shoal":2,"crossing":3,"whip":3,"fleet":4,"bread":4,"kes_spring":2,"kes_summer":3,"kes_autumn":4,"spring":2,"summer":3,"autumn":4,"december_call":5}
 for i in 4: quarters[g.cabinet[g.VISITS[i][0]].scene]=i+1
 for id in ui.ink_paths():
  ui.realm=Crown.new()
  g=ui.realm
  g.s.turn=quarters.get(id,1)
  if id=="photograph": g.set_flag("stay_work",true)
  if id=="last_bus_return": g.set_flag("bus_local",true)
  if id=="law_review": g.s.signed.Sell=1
  if id=="inauguration": g.s.signed.University=1
  if id=="summit": g.set_flag("accord",true)
  if id=="whip": g.set_flag("books_pact",true)
  if id=="fleet": g.s.signed.Passage=3
  if id=="bread":
   g.s.pools.Cash=1000000
   g.shift("Chamber",-8)
  if id=="december_call":
   g.s.turn=1
   for q in range(1,5): g.close_turn(q)
  ui.chapter=""
  ui.begin(id)
  verify(ui.chapter==id and ui.story_text!="","reachable "+id)
  verify(ui.private_name(id)!="" or (id in ui.CONTEXT and (id in ui.scenes.titles or id in ui.EVENTS or id in ui.INVITES or id in ui.HEARINGS)),"metadata "+id)
  for tick in 6: await process_frame
  var f=ui.get_node_or_null("Conversation")
  if f and f.sheets.size()>1:
   verify(f.sheets.back().size()>1,"reply context "+id)
 for k in ui.BRIDGES:
  verify(k in ui.ink_paths() and ui.BRIDGES[k][0] in ui.ink_paths(),"bridge "+k)
 for n in [0,1]:
  ui.reading_size=18+3*n
  ui.opening_call()
  for tick in 7: await process_frame
  var f=ui.get_node("Conversation")
  if f.sheets.size()>1: f.show_sheet(f.sheets.size()-1)
  var key:=InputEventKey.new()
  key.pressed=true
  key.keycode=KEY_1 if n==0 else KEY_2
  ui._unhandled_key_input(key)
  verify(ui.realm.get_var("stay_work" if n==0 else "split_work")==1,"phone keyboard")
  ui.begin("kes_summer")
  verify(ui.story_text.contains("missing page") and ui.story_text.contains("call-out" if n==0 else "urgent deliveries"),"June finding")
  ui.realm.s.turn=3
  ui.begin("photograph")
  ui.choose(n)
  verify("photograph" not in ui.realm.occasions() and ui.realm.get_var("clip_public" if n==0 else "clip_private")==1,"one correction")
  ui.realm.s.turn=4
  ui.begin("autumn")
  verify(ui.story_text.contains("printed the full" if n==0 else "committee envelope"),"autumn correction")
 for ext in [".auto",".auto.1",".auto.2"]: DirAccess.remove_absolute(ProjectSettings.globalize_path(file+ext))
 print("Mandate checks ",checks," failures ",failures)
 quit(failures)
