extends SceneTree
const Crown=preload("res://sim/crown.gd")
var data:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/cables.json"))
var seen:Dictionary={}
var failures:=0
var checks:=0

func expect(game:RefCounted,key:String)->void:
 var before:=JSON.stringify(game.s)
 var result:String=game.dispatch_id()
 checks+=1
 if result!=key or before!=JSON.stringify(game.s) or (key!="" and data.get(key,[]).size()!=2):
  failures+=1
  print("FAIL dispatch ",key," got ",result)
 if key!="": seen[key]=true

func _initialize()->void:
 var game=Crown.new()
 expect(game,"claim")
 game.close_turn(1)
 expect(game,"boarding")
 game.set_flag("refit",true)
 expect(game,"refit")
 game.close_turn(2)
 expect(game,"buoys")
 game.set_flag("war_motion",true)
 expect(game,"motion")
 game.close_turn(3)
 expect(game,"pause")
 game.close_turn(4)
 expect(game,"")
 for answer in ["accord","standstill"]:
  game=Crown.new()
  game.close_turn(1)
  game.set_flag("mera",true)
  expect(game,"mediator")
  game.close_turn(2)
  expect(game,"draft")
  if answer=="standstill":
   game.set_flag("crew_line",true)
   game.set_flag("safe_return",true)
  game.set_flag(answer,true)
  expect(game,"accord" if answer=="accord" else "safe")
 for action in ["truce","convoy","hold_line"]:
  game=Crown.new()
  game.trigger_decree("Notes")
  game.trigger_decree("Port")
  game.trigger_decree("Grid")
  game.close_turn(1)
  game.close_turn(2)
  game.set_flag("war_motion",true)
  if not game.trigger_decree("Passage"): failures+=1
  expect(game,"war")
  game.set_flag("air_drop",true)
  expect(game,"air")
  game.set_flag("air_drop",false)
  game.run_months(3)
  if action!="truce":
   game.set_flag("lit_port",true)
   game.shift("Energy",-2)
  game.run_months(3,"august")
  expect(game,"missed" if action=="truce" else "pier")
  game.set_flag(action,true)
  expect(game,{"truce":"truce","convoy":"lift","hold_line":"hold"}[action])
 game=Crown.new()
 game.s=game.read_save("res://tests/fixtures/old022.json")
 expect(game,"")
 if seen.size()!=data.size(): failures+=1
 print("Dispatch checks ",checks," failures ",failures)
 quit(failures)
