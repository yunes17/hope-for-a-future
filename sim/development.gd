extends "res://sim/economy.gd"
## Calibration 029. Completed works change productive capacity and orders once
## per monthly sample. Settlement sees the normal output, jobs and trade series.
const CHANNELS={"Knowledge":["Technology",3],"Engineering":["Manufacturing",1],"Logistics":["Transport",2]}
var projects:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/projects029.json"))

func levels(plan:Dictionary,q:int)->Dictionary:
 var result:={"Knowledge":0,"Engineering":0,"Logistics":0}
 for k in projects:
  if not plan.has(k) or plan[k]+projects[k].rule[6]>q: continue
  for key in projects[k].points: result[key]+=int(projects[k].points[key])
 return result

func month(e:Dictionary,plan:Dictionary,m:int,shortage:int,draw:int)->void:
 var gains:=levels(plan,ceili(m/3.0))
 var capacity:Dictionary=e.capacity
 var demand:Dictionary=e.demand
 e.capacity=capacity.duplicate()
 e.demand=demand.duplicate()
 for key in gains:
  var sector:String=CHANNELS[key][0]
  var factor:float=1.0+0.01*gains[key]*CHANNELS[key][1]
  e.capacity[sector]=roundi(capacity[sector]*factor)
  e.demand[sector]=roundi(demand[sector]*factor)
 super.month(e,plan,m,shortage,draw)
 e.capacity=capacity
 e.demand=demand
