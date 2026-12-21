extends SceneTree
const Economy=preload("res://sim/economy.gd")
const Crown=preload("res://sim/crown.gd")
var failures:=0
var count:=0
func check(ok:bool,description:String)->void:
 count+=1
 if not ok:
  failures+=1
  print("FAIL ",description)

func _initialize():
 var sample=Crown.new()
 var model=sample.model
 var f=sample.forecast()
 check(f.close==2389800 and f.interest==810200 and f.operations==4600000 and f.revenue==5000000,"opening totals")
 check(Economy.basket([10000,10000,11000,10000,10000])==10120,"basket shock")
 var normal=model.initial()
 var outage=model.initial()
 var tariff=model.initial()
 for m in range(1,4):
  model.month(normal,{},m,0,2)
  model.month(outage,{},m,1,2)
  model.month(tariff,{"Tariff":1},m,0,2)
 var base=model.settle(normal,{},1,0,0)
 var poor=model.settle(outage,{},1,0,0)
 var reduced=model.settle(tariff,{"Tariff":1},1,0,0)
 check(base.real==20500000 and base.exports==5000000 and base.imports==5400000 and base.jobs==7722000,"opening national totals")
 check(poor.output.Manufacturing==2562500 and poor.output["Public services"]==base.output["Public services"],"priority and power loss once")
 check(outage.unemployment>normal.unemployment and poor.exports<base.exports and outage.receipts[0]<normal.receipts[0],"output to jobs and tax")
 check(reduced.balance-base.balance==120000 and reduced.low_income<base.low_income and tariff.cpi>normal.cpi,"support pass through")
 check(Economy.budget(tariff,{"Tariff":1},3).operations==Economy.budget(tariff,{},3).operations,"expiry")
 var slot="user://eco_check_"+str(OS.get_process_id())+".json"
 for mask in 32:
  var g=Crown.new()
  var actions=["Notes","Tariff","Levy","Rebate","Bond"]
  for i in actions.size():
   if mask & (1<<i):
    var before=JSON.stringify(g.s)
    var offer=g.forecast(actions[i])
    check(before==JSON.stringify(g.s),"pure preview")
    if g.trigger_decree(actions[i]):
     check(g.forecast().close==offer.close and not g.trigger_decree(actions[i]),"no double enactment")
  for q in range(1,5):
   var forecast=g.forecast()
   var opening=g.s.pools.Cash
   check(g.close_turn(q) and g.s.pools.Cash==forecast.close,"forecast")
   var report=g.s.econ.reports.back()
   check(report.cash_change==g.s.pools.Cash-opening and report.cash_change==report.balance+report.issue-report.principal,"cash identity")
   check(report.real==report.output.values().reduce(Economy.add,0) and report.nominal==report.current.values().reduce(Economy.add,0),"sector sums")
   check(report.debt==40680000+1200000*g.get_var("Notes")-600000*int(q>=3 and not g.get_var("Bond"))+2000*g.s.econ.fx,"debt bridge")
   check(g.save_game(slot),"save "+str(mask)+" "+str(q))
   var restored=g.read_save(slot)
   check(JSON.stringify(restored)==JSON.stringify(g.s),"replay "+str(mask)+" "+str(q))
   if g.get_var("Notes"):
    check(report.issue==(1200000 if q==1 else 0),"loan once")
    if q==1: check(report.interest==810200 and g.s.econ.coupon==33600,"lagged interest")
  if mask==0:
   var bad=g.s.duplicate(true)
   bad.econ.reports[0].real+=1
   var file=FileAccess.open(slot,FileAccess.WRITE)
   file.store_string(JSON.stringify(bad))
   file.close()
   check(g.read_save(slot).is_empty(),"corrupt GDP")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(slot))
 print("Economic checks ",count," failures ",failures)
 quit(failures)
