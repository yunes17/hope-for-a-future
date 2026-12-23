extends RefCounted
var fixed_math:=false
const CPI_FACTORS=[1126000000, 1114919534, 1103948106, 1093084643, 1082328083, 1071677373, 1061131472, 1050689348, 1040349981, 1030112359, 1019975481, 1009938355]
## Currency in thousands. Indices in basis points, jobs in persons.
const WEIGHTS=[28,24,12,12,24]
var sectors:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/sectors.json"))

var industries:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/industries.json"))
# Allocate signed integer units by descending remainder. Source order breaks ties.
static func split_units(amount:int,weights:Dictionary)->Dictionary:
 var units:Dictionary={}
 var fractions:Dictionary={}
 var left:=amount
 var total:int=weights.values().reduce(add,0)
 if total==0: return units
 for key in weights:
  var numerator:int=amount*int(weights[key])
  units[key]=floori(float(numerator)/total)
  fractions[key]=numerator%total
  left-=units[key]
 for i in left:
  var winner=fractions.find_key(fractions.values().max())
  units[winner]+=1
  fractions.erase(winner)
 return units

func initial(first:int=1)->Dictionary:
 var e:Dictionary={"first":first,"reports":[],"history":[],"prices":[10000,10000,10000,10000,10000],"cpi":10000,"inflation":1260,"rate":800,"spread":320,"pay":10000,"real_pay":10000,"food":5500,"housing":4600,"confidence":48,"unemployment":1420,"fx":10000,"reserves":7200000,"domestic":40680000,"foreign":20000000,"growth":160,"annual":82000000,"jobs":{},"demand":{},"capacity":{},"productivity":10000,"receipts":[1600000,1500000,900000,500000,500000],"coupon":0,"rolling":[20500000,20500000,20500000,20500000]}
 for k in sectors:
  e.jobs[k]=int(sectors[k][1])*1000
  e.capacity[k]=roundi(sectors[k][0]*0.25)
  e.demand[k]=e.capacity[k]
 return e

static func basket(prices:Array)->int:
 var total:=0
 for i in 5: total+=prices[i]*WEIGHTS[i]
 return roundi(total*0.01)

static func active(plan:Dictionary,k:String,q:int,duration:int=99)->bool:
 return k in plan and plan[k]<=q and q-plan[k]<duration

static func budget(e:Dictionary,plan:Dictionary,q:int)->Dictionary:
 var tax:Array=e.receipts.duplicate()
 if active(plan,"Levy",q,2): tax[2]=roundi(tax[2]*1.1)
 var ops:Array=[1500000,950000+maxi(0,e.unemployment-1420)*250,800000,600000,450000,300000]
 if active(plan,"Tariff",q,2): ops[4]-=120000
 var interest:int=roundi((e.domestic-(1200000 if active(plan,"Notes",q-1) else 0))*0.015)+roundi(e.foreign*0.01)+e.coupon
 var issue:=1200000 if plan.get("Notes")==q else 0
 var net:int=tax.reduce(add,0)-ops.reduce(add,0)-interest
 return {"tax":tax,"ops":ops,"interest":interest,"issue":issue,"net":net,"revenue":tax.reduce(add,0),"operations":ops.reduce(add,0)}

static func add(a:int,b:int)->int: return a+b

static func installment(amount:int,m:int)->int:
 var base:=floori(amount/3.0)
 return amount-2*base if m%3==0 else base

func month(e:Dictionary,plan:Dictionary,m:int,shortage:int,draw:int)->void:
 var q:=ceili(m/3.0)
 var gap:=float(shortage)/draw
 var heat:=1.0 if active(plan,"Tariff",q,2) else 0.0
 var relief:=1.0 if active(plan,"Rebate",q,2) else 0.0
 var grid:=active(plan,"Grid",q-1)
 var route:=1.0 if active(plan,"Ferries",q,1) or active(plan,"Freight",q,1) else (0.95 if m in [7,8] else 1.0)
 # Commercial energy contracts are included in the import bill. Strategic
 # reserves on the board only cover emergency loads.
 var imported_power:=60-(10 if grid else 0)-8*int(active(plan,"Sun",q-2))
 var domestic_power:=100-imported_power
 var pressure:float=(e.fx-10000)*0.00001
 var old:Array=e.prices
 var target:float=10000+700*heat+1300*gap-200*int(grid)+(e.fx-10000)*0.4
 var prices:Array=[roundi(old[0]*(1.005+pressure+gap*0.04-0.004*int(active(plan,"Water",q,2))-0.003*int(active(plan,"Ice",q,2)))),roundi(old[1]*(1.004-0.003*int(active(plan,"Rooms",q,2)))),roundi(0.5*(old[2]+target)),roundi(old[3]*(1.003+pressure+0.1*(1-route)+gap*0.02)),roundi(old[4]*1.003)]
 e.prices=prices
 e.cpi=basket(prices)
 if fixed_math:
  e.inflation=roundi((int(e.cpi)*int(CPI_FACTORS[m-1])-10000000000000)/1000000000.0)
 else:
  var base:=10000.0/pow(1.126,(13-m)/12.0)
  e.inflation=roundi(10000*(e.cpi/base-1))
 e.real_pay=roundi(e.pay*10000.0/e.cpi)
 var disposable:float=e.pay*(1.0-0.08-0.003*(e.rate-800)*0.01+relief*0.022)/0.92
 e.food=roundi(5500*disposable/prices[0])
 e.housing=roundi(4600*disposable/prices[1])
 var output:Dictionary={}
 var detail:Dictionary={}
 var changes:Dictionary={"Fisheries":0.08*int(active(plan,"Ice",q,2)),"Machinery":0.06*int(active(plan,"Tools",q-1)),"Health":0.04*int(active(plan,"Clinics",q,2)),"Tourism":0.03*int(active(plan,"Rooms",q,2)),"Technology":0.02*int(active(plan,"Training",q,2)),"Education":0.035*int(active(plan,"Training",q,2)),"Transport":0.03*int(active(plan,"Freight",q,1))}
 var total:=0
 var exports:=0
 var import_base:=0.0
 for k in sectors:
  var r:Array=sectors[k]
  var outage:=0.0 if k=="Public services" else gap
  var ceiling:float=e.capacity[k]*(1-r[2]*0.01*(1-route))*(1-r[3]*0.01*outage)
  var demand:float=e.demand[k]*(1.0+0.01*relief*int(k=="Market services"))
  var value:=roundi(minf(ceiling,demand))
  var children:=split_units(value,industries[k])
  for child in children:
   var extra:=roundi(children[child]*float(changes.get(child,0)))
   detail[child]=children[child]+extra
   value+=extra
  output[k]=value
  total+=value
  exports+=roundi(5000000*r[4]*0.01*route*value/(r[0]*0.25))
  import_base+=value*r[2]
 var power_bill:=imported_power*10000
 var imports:=roundi(4800000*route*import_base/base_inputs())+power_bill
 e.history.append({"detail":detail,"m":m,"domestic_power":domestic_power,"imported_power":imported_power,"power_bill":power_bill,"real":total,"exports":exports,"imports":imports,"cpi":e.cpi,"shortage":shortage,"output":output,"food":e.food,"housing":e.housing})

func base_inputs()->float:
 var total:=0.0
 for r in sectors.values(): total+=r[0]*0.25*r[2]
 return total

func settle(e:Dictionary,plan:Dictionary,q:int,due:int,fees:int)->Dictionary:
 var b:=budget(e,plan,q)
 var last:Array=e.history.slice(-3)
 var real:=0
 var jobs:=0
 var detail:Dictionary={}
 var employment:Dictionary={}
 var regional:Dictionary={}
 var output:Dictionary={}
 for k in sectors:
  var r:Array=sectors[k]
  var y:=roundi((last[0].output[k]+last[1].output[k]+last[2].output[k])/3.0)
  output[k]=y
  real+=y
  var target:float=r[1]*1000*y/(r[0]*0.25)*10000/e.productivity
  if fixed_math:
   var scale:=int(r[0])*int(e.productivity)
   var wanted:=int(r[1])*40000000*y
   e.jobs[k]=roundi((65.0*int(e.jobs[k])*scale+35.0*wanted)/(100.0*scale))
  else:
   e.jobs[k]=roundi(lerpf(e.jobs[k],target,0.35))
  jobs+=e.jobs[k]
  var weights:Dictionary={}
  for child in industries[k]:
   weights[child]=last[0].detail[child]+last[1].detail[child]+last[2].detail[child]
  if weights.values().reduce(add,0)==0: weights=industries[k]
  detail.merge(split_units(y,weights))
  employment.merge(split_units(e.jobs[k],weights))
  var district:String=r[5]
  if not regional.has(district): regional[district]=[0,0]
  regional[district][0]+=y
  regional[district][1]+=roundi(r[0]*0.25)
  var work:=int(k=="Construction" and plan.get("Grid")==q)
  var boost:=int(k=="Agriculture" and active(plan,"Water",q,2))
  e.capacity[k]=roundi(e.capacity[k]*(1.004+0.01*boost)+work*50000)
  var growth:=clampf(0.4+0.04*(e.confidence-48)-0.0012*(e.rate-800)+boost-0.5*int(active(plan,"Levy",q,2) and k=="Manufacturing"),-8,8)
  e.demand[k]=roundi(e.demand[k]*(1+growth*0.01)+work*50000)
 e.productivity=roundi(e.productivity*1.002)
 e.unemployment=roundi(10000*(1-jobs/9000000.0))
 var exports:=roundi((last[0].exports+last[1].exports+last[2].exports)/3.0)
 var imports:=roundi((last[0].imports+last[1].imports+last[2].imports)/3.0)
 var balance:=exports-imports-200000+400000
 var change:=maxi(-e.reserves,roundi(balance*0.5))
 e.reserves+=change
 if b.issue>0: e.coupon=roundi(b.issue*(e.rate+e.spread)/40000.0)
 e.domestic+=b.issue-due
 e.fx=roundi(e.fx*(1+clampf((change-balance)/10000000.0-0.000025*(e.rate-800),-0.08,0.08)))
 e.foreign=2000*e.fx
 var nominal:=0
 var current:Dictionary={}
 for k in sectors:
  var price:int=e.prices[{"Agriculture":0,"Construction":1,"Energy":2,"Transport":3}.get(k,4)]
  current[k]=roundi(output[k]*price*0.0001)
  nominal+=current[k]
 e.rolling.pop_front()
 e.rolling.append(nominal)
 e.annual=e.rolling.reduce(add,0)
 e.growth=roundi(10000*(real/20500000.0-1))
 var ratio:float=100.0*(e.domestic+e.foreign)/e.annual
 e.spread=clampi(roundi(320+6*(ratio-74)),100,2000)
 var target_rate:=maxi(0,roundi(400+0.5*(e.inflation-400)-0.25*(e.unemployment-1000)))
 e.rate+=clampi(target_rate-e.rate,-100,100)
 var prior:int=10000 if e.reports.is_empty() else e.reports.back().cpi
 e.pay=roundi(e.pay*(1+0.6*(float(e.cpi)/prior-1)))
 var low_income:=roundi(10000.0*e.pay/(0.35*e.prices[0]+0.30*e.prices[1]+0.18*e.prices[2]+0.07*e.prices[3]+0.10*e.prices[4]))+int(active(plan,"Rebate",q,2))*350
 e.confidence=clampi(roundi(48+(e.food-5500)*0.02-(e.unemployment-1420)*0.025+(low_income-10000)*0.006),0,100)
 var income:float=jobs/7722000.0*e.pay*0.0001
 e.receipts=[roundi(1600000*income),roundi(1500000*income*(1+0.002*(e.confidence-48))),roundi(900000*nominal/20500000.0),roundi(500000*imports/5400000.0*e.fx/10000.0),roundi(500000*output.Energy/1640000.0)]
 b.merge({"detail":detail,"employment":employment,"current":current,"low_income":low_income,"deflator":roundi(10000.0*nominal/real),"q":q,"output":output,"regional":regional,"real":real,"nominal":nominal,"jobs":jobs,"imports":imports,"exports":exports,"cpi":e.cpi,"debt":e.domestic+e.foreign,"balance":b.net-fees,"principal":due,"cash_change":b.net-fees-due+b.issue})
 e.reports.append(b)
 return b
