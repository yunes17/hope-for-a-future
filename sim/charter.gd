extends "res://sim/living.gd"
var laws:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/laws031.json"))

func statute(plan:Dictionary,topic:String,q:int)->String:
 var latest:=0
 var result:=""
 for k in laws:
  if laws[k].brief[0]!=topic or not plan.has(k): continue
  if plan[k]<=q and plan[k]>latest:
   latest=plan[k]
   result=k
 return result

func stake(plan:Dictionary,q:int)->int:
 var k:=statute(plan,"Ownership",q)
 if k=="Buy": return 2
 if k=="Sell": return 0
 return 1

func transfer(plan:Dictionary,q:int)->int:
 return (stake(plan,q-1)-stake(plan,q))*120000+120000*int(plan.get("Rent",0)==q)

func month(e:Dictionary,plan:Dictionary,m:int,shortage:int,draw:int)->void:
 var q:=ceili(m/3.0)
 var cap:Dictionary=e.capacity
 var demand:Dictionary=e.demand
 e.capacity=cap.duplicate()
 e.demand=demand.duplicate()
 for topic in ["Ownership","Education","Migration"]:
  var k:=statute(plan,topic,q)
  if k=="": continue
  for sector in laws[k].boost:
   var factor:float=1.0+laws[k].boost[sector]*0.01
   e.capacity[sector]=roundi(cap[sector]*factor)
   e.demand[sector]=roundi(demand[sector]*factor)
 super.month(e,plan,m,shortage,draw)
 e.capacity=cap
 e.demand=demand

func settle(e:Dictionary,plan:Dictionary,q:int,due:int,fees:int)->Dictionary:
 var report:=super.settle(e,plan,q,due,fees)
 report.assets=transfer(plan,q)
 report.cash_change+=report.assets
 return report
