extends SceneTree
var failures:=0
var checks:=0
var ui
var slot:="user://states_%d.json"%OS.get_process_id()
func check(ok:bool,label:String)->void:
 checks+=1
 if not ok:
  print("FAIL ",label)
  failures+=1
func audience(k:String,i:int)->void:
 check(k in ui.realm.hearing_ids(),"available "+k)
 ui.begin(k)
 if ui.chapter!=k or ui.ink.current_choices.size()<=i:
  check(false,"choices "+k+" "+str(i))
  return
 ui.choose(i)
 check(k not in ui.realm.hearing_ids(),"only once "+k)
 ui.finish_chapter()
func _initialize()->void:
 call_deferred("run")
func run()->void:
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path=slot
 for ending in ["victory","defeat","truce","power","rail","campus","withdraw"]:
  var peace:bool=ending in ["power","rail","campus"]
  ui.start()
  var g=ui.realm
  check(not g.trigger_decree("Passage"),"no premature war")
  if peace:
   for choice in [0,0,0,2,0,0,0]: ui.choose(choice)
   for b in ui.find_children("*","Button",true,false):
    if b.text.begins_with("Sign and"): b.pressed.emit()
   for choice in [0,0,0,1]: ui.choose(choice)
   ui.finish_chapter()
   check(g.get_var("engineer")==1 and g.get_var("family_first")==1,"opening")
  audience("caucus",0)
  var files:=["Tools","Training","Notes","Bond","Port","Grid"]
  if ending=="rail": files=["Fuel","Notes","Bond","Siding"]
  if ending=="campus": files=["Fuel","Notes","Bond","University"]
  for key in files:
   check(g.trigger_decree(key),key+" "+g.blocked(key))
  if peace:
   ui.close2050(1)
   ui.choose(0)
   ui.finish_chapter()
   ui.choose(0)
   ui.finish_chapter()
  else: g.close_turn(1)
  audience("shoal",0 if ending in ["power","rail","campus","defeat"] else 1)
  if peace:
   ui.close2050(2)
   ui.choose(1)
   ui.finish_chapter()
  else: g.close_turn(2)
  if ending=="campus": check(g.trigger_decree("Lab"),"campus expansion")
  audience("whip",0)
  check(not g.revealed("Passage"),"motion needed")
  audience("crossing",0 if peace else (2 if ending=="defeat" else 1))
  var war:bool=ending in ["victory","defeat","truce"]
  var baseline:int=g.forecast().close
  if war:
   check(g.trigger_decree("Passage"),"authorisation "+g.blocked("Passage"))
   check(g.forecast().close==baseline-180000,"first instalment")
  ui.close2050(3)
  ui.resume(slot+".auto")
  check(g.s.pending=="august","July checkpoint")
  ui.choose(0 if ending=="victory" else 1)
  ui.finish_chapter()
  check(g.get_var("Cash")==baseline-180000*int(war),"actual close")
  if war:
   check(g.forecast().fees==180000+15000,"second instalment plus refinancing")
   check(g.dispatch_id()==("pier" if ending=="victory" else "missed"),"actual August supply report")
   audience("fleet",{"victory":0,"defeat":1,"truce":2}[ending])
   check(g.dispatch_id()=={"victory":"lift","defeat":"hold","truce":"truce"}[ending],"fleet report")
   if ending=="truce":
    ui.briefing()
    var shown:=""
    for node in ui.find_children("*","Label",true,false): shown+=node.text
    check(shown.contains("recall") and not shown.contains("Hostilities with Karsin"),"ceasefire replaces fighting report")
    check(g.forecast().fees==195000 and g.s.news.any(func(item): return item.contains("Ceasefire")),"ceasefire news and costs")
  elif ending=="withdraw":
   check(g.get_var("standstill")==1 and not g.revealed("Passage"),"motion lapses")
  if peace:
   ui.choose(0)
   ui.finish_chapter()
  var winter:int=g.forecast().close
  g.close_turn(4)
  check(g.get_var("Cash")==winter and g.s.ledger.back()[1]==15000+int(war)*180000,"winter payment")
  var expected:String={"victory":"Victory over","defeat":"Defeat by","truce":"Ceasefire","power":"Economic powerhouse","rail":"Economic powerhouse","campus":"Economic powerhouse","withdraw":"survey season"}[ending]
  check(g.outcome().contains(expected),ending+" "+g.outcome())
  print(ending," ",g.votes()," ",g.get_var("Cash")," ",g.foreign_result().left(25))
  check(g.save_game(slot),"save "+ending)
  var result:String=g.outcome()
  ui.resume(slot)
  check(g.outcome()==result,"replay "+ending)
  await process_frame
 for action in [0,1]:
  ui.start()
  var g=ui.realm
  audience("caucus",1)
  g.close_turn(1)
  g.close_turn(2)
  check(g.get_var("Chamber")==0,"withdraw pledges")
  g.close_turn(3)
  audience("bread",action)
  g.close_turn(4)
  check(g.national_result().begins_with("Civil war" if action else "Economic crash"),"domestic crisis "+g.outcome())
  check(not g.coup(),"no family coup")
  await process_frame
 ui.start()
 var realm=ui.realm
 audience("caucus",1)
 check(realm.trigger_decree("Training"),"training")
 realm.close_turn(1)
 realm.close_turn(2)
 check(realm.get_var("Chamber")>=3,"funded yard")
 audience("whip",0)
 check(realm.get_var("Coast")==2,"labour delegation")
 ui.start()
 realm=ui.realm
 realm.shift("River",2)
 audience("caucus",2)
 check(realm.get_var("Lantern")==2,"faith balance")
 realm.close_turn(1)
 realm.close_turn(2)
 audience("whip",0)
 check(realm.get_var("Inland")==realm.get_var("Coast"),"district catch-up")
 for path in [slot,slot+".auto"]: DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
 print("State council checks ",checks," failures ",failures)
 quit(failures)
