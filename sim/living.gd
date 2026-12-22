extends "res://sim/development.gd"

## The corridor supplies the same seasonal route protection as the ferry fleet.
## Use a temporary operating plan. The real signature and fiscal ledger stay intact.
func month(e:Dictionary,plan:Dictionary,m:int,shortage:int,draw:int)->void:
 if m in [7,8] and active(plan,"Corridor",3,1):
  var routes:=plan.duplicate()
  routes["Ferries"]=3
  super.month(e,routes,m,shortage,draw)
 else:
  super.month(e,plan,m,shortage,draw)
