extends SceneTree
const Crown=preload("res://sim/crown.gd")
var checks:=0
var failures:=0
var ui
var path:="user://test_estate_%d.json"%OS.get_process_id()

func _initialize()->void:
 call_deferred("run")

func verify(ok:bool,label:String)->void:
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",label)

func take(g:RefCounted,id:String)->void:
 var estimate:int=g.forecast(id).close
 verify(g.trigger_decree(id),"approve "+id)
 verify(g.forecast().close==estimate and not g.trigger_decree(id),"post once "+id)

func restore(g:RefCounted)->void:
 verify(g.save_game(path),"write")
 var saved:Dictionary=g.read_save(path)
 verify(g.s==saved,"replay "+str(g.s.turn))
 if saved.size(): g.s=saved

func run()->void:
 var g:=Crown.new()
 var discussions:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/debate.json"))
 for key in g.rules:
  verify(key in discussions or key in g.estate,key+" debate")
 verify(g.forecast().close==2389800 and g.forecast("Fuel").close==2349800,"price")
 verify(not g.revealed("Trust") and not g.revealed("Rent"),"no premature leases")
 take(g,"Sun")
 take(g,"Heat")
 take(g,"Cells")
 verify(g.obligations(1).values().reduce(Crown.Economy.add,0)==190000 and g.obligations(2).values().reduce(Crown.Economy.add,0)==125000,"payments")
 var expected:int=g.reserve_outlook().stock
 verify(g.close_turn(1) and g.get_var("Energy")==expected and expected==4,"battery")
 verify(g.s.econ.history.back().imported_power==60,"construction")
 verify(g.close_turn(2) and g.s.econ.history.back().imported_power==60,"second instalment")
 verify(g.close_turn(3) and g.s.econ.history.back().power_bill==520000 and g.month_demand(12)==1,"imports and heat")
 restore(g)
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path=path
 for branch in 2:
  ui.start()
  var world=ui.realm
  ui.begin("kes_winter")
  ui.choose(branch)
  verify(world.get_var("bench" if branch==0 else "audit_bid")==1,"winter")
  for id in ["Notes","Strip","Reserve","Bond"]: take(world,id)
  verify(world.get_var("air_ready")==0 and world.close_turn(1),"no early flight")
  ui.begin("kes_spring")
  ui.choose(branch)
  verify(world.division("Appeal").bloc==4-2*branch,"appeal sponsors")
  take(world,"Radar")
  take(world,"Appeal")
  verify(world.close_turn(2) and world.get_var("air_ready")==1,"air corridor")
  ui.begin("kes_summer")
  ui.choose(branch)
  ui.close2050(3)
  var choice:=-1
  for i in ui.ink.current_choices.size():
   if ui.ink.current_choices[i].text.contains("north runway" if branch==0 else "engineers"): choice=i
  verify(choice>=0,"August alternative")
  if choice<0: continue
  ui.choose(choice)
  verify(world.run_months(3,"august"),"autumn")
  verify(world.readiness()==1-branch and not world.get_var("lit_port"),"distinct cargo")
  verify(not world.revealed("Rent"),"inspection required")
  ui.begin("kes_autumn")
  verify(ui.story_text.contains("new reviewer"),"licence outcome")
  ui.choose(branch)
  verify(world.revealed("Trust") and world.revealed("Rent"),"both bids")
  var cash:int=world.forecast().close
  var key:String=["Rent","Trust"][branch]
  take(world,key)
  verify(not world.revealed("Trust" if branch==0 else "Rent"),"exclusive")
  verify(world.close_turn(4) and world.get_var("Cash")==cash+[120000,-25000][branch],"lease cash")
  verify(world.next_year().contains("trainees" if branch else "advance"),"lease callback")
  restore(world)
  if branch==1: world.s.opinions.Chamber=-10
  ui.begin("december_call")
  verify(ui.story_text.contains("his resignation")==(world.votes()<106),"confidence result")
  ui.choose(branch)
  ui.finish_chapter()
  verify(world.next_year().contains("district hearing" if branch else "workforce plan"),"agenda")
  restore(world)
  if branch==1:
   world.set_flag("guard_mandate",true)
   verify(world.coup() and world.next_year().contains("No new royal orders"),"coup blocks agenda")
   ui.turn_card(4)
   verify(not ui.find_children("*","Button",true,false).any(func(b):return b.text=="Hear the result with Tal"),"no audience after coup")
  ui.horizon()
  await process_frame
 ui.start()
 ui.show_definition("Kes")
 verify(ui.definition_card.get_child(0).text.contains("Daran"),"inline definition")
 ui.hide_definition()
 verify(ui.definition_card==null,"dismiss hint")
 ui.signing("Fuel")
 var words:=PackedStringArray()
 for label in ui.find_children("*","Label",true,false): words.append(label.text)
 var paper:=" ".join(words)
 verify(paper.contains("Cost 40M") and paper.contains("2,389.8M") and paper.contains("2,349.8M") and not paper.contains("Inland +"),"signed prices")
 ui.briefing(0)
 for label in ui.find_children("*","Label",true,false): verify(not label.text.contains("−0"),"unsigned zero")
 for topic in 3:
  ui.economy_view(topic)
  await process_frame
 ui.commitments()
 for ext in ["",".auto"]: DirAccess.remove_absolute(ProjectSettings.globalize_path(path+ext))
 print("Estate checks ",checks," failures ",failures)
 quit(failures)
