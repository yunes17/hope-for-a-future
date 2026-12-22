extends SceneTree
const Crown=preload("res://sim/crown.gd")
var fails:=0
func _initialize():
 call_deferred("run")
func expect(ok:bool,where:String):
 if not ok:
  fails+=1
  print("FAIL ",where)
func run():
 var source=FileAccess.get_file_as_string("res://content/reign.json").trim_prefix("\ufeff")
 for job in 3:
  for tie in 3:
   for motive in 3:
    var g=Crown.new()
    var ink=InkStory.new(source,root.get_node("__InkRuntime"))
    for key in ["GetVar","SetFlag","TriggerDecree","Shift"]: ink.bind_external_function(key,g,key.to_snake_case(),false)
    ink.choose_path_string("winter")
    for i in [0,job,tie,motive,0]:
     ink.continue_story_maximally()
     ink.choose_choice_index(i)
    ink.continue_story_maximally()
    expect(ink.current_choices.size()==2,"ward option")
    expect(g.get_var("Authority")==8+int(job==1)+int(motive==1),"authority")
    expect(g.get_var("Energy")==4+2*int(job==0),"energy")
    expect(g.get_var("Chamber")==int(job==2),"accountant")
    expect(g.get_var("Elin")==[2,-1,1][tie]+int(motive==2)+2,"family")
    expect(g.get_var(["listen","command","family_first"][motive])==1,"motive")
    ink.choose_choice_index(0)
    ink.continue_story_maximally()
    expect(ink.current_choices.size()==1,"converges")
 var g=Crown.new()
 var path="user://hope_origin_test_"+str(OS.get_process_id())+".json"
 g.close_turn(1)
 var old=g.s.duplicate(true)
 for key in ["offset","months","pending","econ"]: old.erase(key)
 old.ledger[0][3]=2650000
 old.pools.Cash=2650000
 old.pools.erase("Energy")
 var f=FileAccess.open(path,FileAccess.WRITE)
 f.store_string(JSON.stringify(old))
 f.close()
 var migrated=g.read_save(path)
 expect(migrated.get("offset")==3,"legacy migration")
 g.s=migrated
 expect(g.close_turn(2) and g.s.months[0][0]==4,"no posted quarter repeated")
 expect(g.run_months(3) and not g.run_months(3),"blocked pending")
 expect(not g.trigger_decree("Ferries"),"no new orders during pause")
 expect(g.save_game(path),"save interruption")
 var restored=Crown.new()
 restored.s=restored.read_save(path)
 expect(restored.run_months(3,"august") and restored.s.ledger[2][2]==600000,"September debt")
 expect(not restored.run_months(3,"august"),"duplicate answer")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
 print("27 opening combinations and migration checks. Failures ",fails)
 quit(fails)
