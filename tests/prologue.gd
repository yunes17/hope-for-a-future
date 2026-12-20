extends SceneTree
const Prologue=preload("res://sim/prologue.gd")
const Reign=preload("res://sim/reign.gd")
var checks: int=0
var failures: int=0
var visited: Dictionary={}
var paths: Dictionary={}
var graph: Dictionary
var data: Dictionary

func check(condition: bool, description: String) -> void:
 checks+=1
 if not condition:
  failures+=1
  print("FAIL ",description)

func walk(id: String, ancestors: Array, path: Array) -> void:
 if id==Prologue.FINISH: return
 if not graph.nodes.has(id) or id in ancestors:
  check(false,"missing node or cycle: "+id)
  return
 if visited.has(id): return
 visited[id]=true
 paths[id]=path
 var n: Dictionary=graph.nodes[id]
 check(not n.body.is_empty() and not n.choices.is_empty(),"authored scene "+id)
 for variant in n.get("variants",[]):
  for key in variant.when:
   check(key in Reign.SEQ and int(variant.when[key])>=0 and int(variant.when[key])<data.q[key][1].size(),"valid variant "+id)
 for i in range(n.choices.size()):
  var c: Dictionary=n.choices[i]
  check(not c.text.is_empty(),"choice label "+id)
  for key in c.get("answer",{}):
   check(key in Reign.SEQ and int(c.answer[key])>=0 and int(c.answer[key])<data.q[key][1].size(),"valid choice answer "+id)
  walk(c.next,ancestors+[id],path+[i])

func finish(run: RefCounted, choices: Dictionary={}) -> void:
 for i in range(graph.nodes.size()+1):
  if run.complete(): return
  if not run.choose(choices.get(run.node_id,0),"  Jonathan  "): break
 check(run.complete(),"route terminates")

func _initialize() -> void:
 var sample=Prologue.new()
 graph=sample.graph
 data=Reign.new().data
 walk(graph.start,[],[])
 check(visited.size()==graph.nodes.size(),"all authored nodes reachable")
 # Exercise every edge from a real route, then ensure it can reach the desk.
 for id in paths:
  for i in range(graph.nodes[id].choices.size()):
   var run=Prologue.new()
   for j in paths[id]: check(run.choose(j,"Jonathan"),"reach "+id)
   check(run.node_id==id,"correct node")
   var before: Dictionary=run.answers.duplicate(true)
   var old_trail: Array=run.trail.duplicate(true)
   check(not run.choose(-1) and run.answers==before and run.trail==old_trail,"invalid choice no mutation")
   check(run.choose(i,"Jonathan"),"choose "+id)
   if not run.complete():
    check(run.back() and run.node_id==id and run.answers==before and run.trail==old_trail,"rollback "+id)
    check(run.choose(i,"Jonathan"),"rechoose "+id)
   finish(run)
   var g=Reign.new()
   check(run.apply_to(g.state) and g.valid(g.state),"valid completed route "+id)
   check(not run.choose(0) and not run.back(),"completed route sealed")
 var long_run=Prologue.new()
 finish(long_run,{"chair":2,"home":2,"study":2,"placement":4,"banks":0,"family_intro":1,"promise":0,"council":0})
 check(long_run.answers["1"]==2 and long_run.answers["4"]==4 and long_run.answers["3"]==0,"long route legacy mappings")
 check(long_run.scene_body(graph.nodes.family_intro).contains("Ren asked me about the chair"),"chair choice callback")
 check(long_run.scene_body(graph.nodes.ren_intro).contains("little radio"),"home callback")
 var g=Reign.new()
 check(long_run.apply_to(g.state) and g.state.king=="Jonathan","trimmed regnal name")
 g.toggle("S01")
 var slot: String="user://narrows_prologue_test_"+str(OS.get_process_id())+".json"
 check(g.save_game(slot),"new prologue saves")
 var restored=Reign.new()
 check(restored.restore(slot) and restored.state.prologue.trail==g.state.prologue.trail,"prologue history round trip")
 check(restored.resolve() and restored.state.union==51 and restored.state.equipment==74,"original bank and depot effects")
 check(restored.save_game(slot) and g.restore(slot) and g.state.closed,"post-quarter saved route")
 var malformed: Dictionary=g.state.duplicate(true)
 malformed.prologue.trail[0][0]="not_a_scene"
 check(not g.valid(malformed),"invalid history rejected")
 malformed=g.state.duplicate(true)
 malformed.answers["1"]=1
 check(not g.valid(malformed),"inconsistent history rejected")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 var short_run=Prologue.new()
 finish(short_run,{"kitchen":2,"family_intro":4,"family_return":1})
 check(short_run.answers["1"]==-1 and short_run.answers["3"]==-1 and short_run.answers["4"]==-1 and short_run.answers["6"]==-1,"optional memories left unspecified")
 check(short_run.answers.address>=0,"short route still takes oath")
 print("Prologue scenes: ",visited.size(),"; checks: ",checks,"; failures: ",failures)
 quit(failures)
