extends SceneTree
const Crown=preload("res://sim/crown.gd")
var failures:=0
var count:=0
func check(ok:bool,label:String)->void:
 count+=1
 if not ok:
  failures+=1
  print("FAIL ",label)

func _initialize()->void:
 var slot:="user://test_works_%d.json"%OS.get_process_id()
 var g=Crown.new()
 var snapshot:=JSON.stringify(g.s)
 check(not g.revealed("Lab") and not g.trigger_decree("Lab"),"no campus")
 var preview:=g.winter_plan("University")
 check(JSON.stringify(g.s)==snapshot,"pure preview")
 check(g.trigger_decree("University") and not g.trigger_decree("University"),"one approval")
 check(g.forecast().fees==75000 and g.get_var("Knowledge")==0,"commitment")
 check(g.run_months(1) and g.save_game(slot),"February checkpoint")
 g.s=g.read_save(slot)
 check(g.run_months(1,"february") and not g.revealed("Lab"),"one quarter still due")
 check(g.forecast().fees==75000 and g.close_turn(2),"second payment")
 check(g.get_var("Knowledge")==2 and g.revealed("Lab"),"open campus")
 check(g.s.news.count("July   /   "+g.current.projects.University.opening)==1,"opening once")
 check(g.forecast().fees==0 and g.close_turn(3) and g.close_turn(4),"permanent without fee")
 check(g.get_var("Cash")==preview.cash and g.s.econ.reports.back()==preview.report,"projection agrees with unchanged plan")
 for q in [1,2,3,4]:
  var plan={"University":1,"Lab":3,"Foundry":1,"Siding":2}
  var e=g.current.initial()
  var m:int=q*3
  g.current.month(e,plan,m,0,1)
  var row:Dictionary=e.history.back()
  check(row.output.Technology==[820000,820000,869200,893800][q-1],"knowledge %d"%q)
  check(row.output.Manufacturing==[4100000,4100000,4182000,4223000][q-1],"industry %d"%q)
  check(row.output.Transport==(2132000 if q>=3 else 2050000),"rail %d"%q)
  check(row.real==row.detail.values().reduce(func(a,b):return a+b),"GDP once")
  check(e.capacity.Technology==820000 and e.demand.Manufacturing==4100000,"no compounding")
 var wins:=0
 var strict:=0
 for path in [[],["Foundry"],["Siding"],["University","Lab"],["Foundry","Siding"]]:
  g=Crown.new()
  for k in ["Fuel","Notes","Bond"]+path:
   if k!="Lab": check(g.trigger_decree(k),"enact "+k)
  check(g.close_turn(1) and g.close_turn(2),"summer")
  if "Lab" in path: check(g.trigger_decree("Lab"),"timely lab")
  check(g.run_months(3) and g.save_game(slot),"August save")
  g.s=g.read_save(slot)
  check(g.run_months(3,"august") and g.close_turn(4),"settle")
  var report:Dictionary=g.s.econ.reports.back()
  var marks:=g.growth_count(report)
  print(path,"  ",marks,"/3  ",report.real," ",report.exports," ",report.jobs)
  if marks>=2: wins+=1
  if marks==3: strict+=1
  check(g.save_game(slot) and g.read_save(slot)==g.s,"replay")
 check(wins>strict and strict>0 and wins<5,"wider but selective economic qualification")
 var prior=g.read_save("res://tests/fixtures/old023.json")
 g.s=prior
 check(not g.revealed("University") and g.growth_goal()==3 and g.development().is_empty(),"023 preserved")
 g=Crown.new()
 g.close_turn(1)
 g.close_turn(2)
 check(not g.revealed("University") and not g.revealed("Foundry"),"no unfinished starts")
 g.s.turn=5
 g.s.econ.reports=[{"real":20850000,"exports":5080000,"jobs":7749999}]
 g.s.pools.Cash=1500000
 g.s.opinions.Chamber=0
 check(g.national_result().begins_with("Economic powerhouse"),"two thresholds")
 g.s.pools.Cash-=1
 check(g.national_result()=="","reserve remains binding")
 g.s.pools.Cash+=1
 g.s.signed.Passage=3
 check(g.national_result()=="","peace remains binding")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 print("Development checks ",count," failures ",failures)
 quit(failures)
