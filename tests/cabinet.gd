extends SceneTree
const Crown=preload("res://sim/crown.gd")
var checks:=0
var failures:=0
var ui
var slot:="user://ministers_%d.json"%OS.get_process_id()
func check(ok:bool,label:String):
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",label)
func _initialize():
 call_deferred("run")
func meet(person:String,first:int,last:int):
 var g=ui.realm
 var t:int=g.s.turn
 var key:String=g.cabinet[person].scene
 check(g.private_visit()==person,"invitation "+person)
 var before:=JSON.stringify(g.s)
 ui.council()
 ui.cabinet_view(person)
 check(before==JSON.stringify(g.s),"read only")
 ui.begin(key)
 check(ui.ink.current_choices.size()==2,"opening "+person)
 ui.choose(first)
 check(not ui.story_text.is_empty() and ui.ink.current_choices.size()>=2,"follow up "+person)
 ui.choose(last)
 check(g.met(person) and g.private_visit()=="","resolved "+person)
 check(g.s.turn==t,"calendar")
 ui.finish_chapter()
 var receipt:=JSON.stringify(g.s)
 ui.begin(key)
 check(ui.board_open and receipt==JSON.stringify(g.s),"no replay")
 check(g.save_game(slot),"save "+person)
 ui.resume(slot)
 check(receipt==JSON.stringify(g.s),"reload "+person)
func run():
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path=slot
 for path in [0,1]:
  ui.start()
  var g=ui.realm
  var open_votes:int=g.votes()
  meet("Elena",path,path)
  check(g.division("Bond").total==open_votes+1+int(path==0),"finance")
  check(g.division("Training").sponsor=="","no spillover")
  ui.dossier("Bond",true)
  g.close_turn(1)
  check(g.private_visit()=="Rima","spring")
  meet("Rima",path,path)
  check(g.division("Clinics").sponsor==("Rima" if path==0 else ""),"labour")
  check(g.get_var("joint_ready")==int(path==0),"joint readiness")
  g.close_turn(2)
  meet("Tarin",path,path)
  ui.begin("crossing")
  check(ui.ink.current_choices.size()==3-path,"crew clause")
  var coast:int=g.get_var("Coast")
  ui.choose(0)
  check(g.get_var("standstill")==1 and g.get_var("Coast")==coast-1-path,"coastal consequence")
  ui.finish_chapter()
  g.close_turn(3)
  var chamber:int=g.get_var("Chamber")
  meet("Tal",path,0)
  check(g.get_var("Chamber")==mini(10,chamber+2*int(path==0)),"joint confidence")
  check(g.get_var("tal_floor")==path,"ordinary appearance")
  g.close_turn(4)
  check(g.personal_post()!="" and g.private_visit()=="","december")
  ui.board()
  ui.cabinet_view()
  check(g.save_game(slot),"closed save")
  await process_frame
 ui.start()
 var late=ui.realm
 late.set_flag("yard_pact",true)
 late.trigger_decree("Notes")
 late.trigger_decree("Bond")
 late.close_turn(1)
 late.close_turn(2)
 check(late.trigger_decree("Training"),"late training")
 check(late.get_var("funded_june")==0,"deadline")
 ui.begin("whip")
 check(ui.story_text.contains("won’t ask") and ui.ink.current_choices.size()==1,"no retroactive favour")
 ui.choose(0)
 ui.finish_chapter()
 ui.begin("crossing")
 ui.choose(0)
 ui.finish_chapter()
 check(late.private_visit()=="","Tarin expires after hearing")
 late.close_turn(3)
 meet("Tal",1,1)
 check(late.get_var("separate_record")==1,"dissent")
 var g=Crown.new()
 g.s=g.read_save("res://tests/fixtures/old022.json")
 check(g.private_visit()=="" and g.sponsor("Notes")=="","legacy")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 print("Cabinet checks ",checks," failures ",failures)
 quit(failures)
