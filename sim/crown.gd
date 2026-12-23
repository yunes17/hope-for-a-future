extends RefCounted
const Policy=preload("res://sim/policy.gd")
const Annals=preload("res://sim/annals.gd")
const SLOT="user://hope036.json"
const Economy=preload("res://sim/economy.gd")
const Legacy=preload("res://sim/economy022.gd")
const Development=preload("res://sim/development.gd")
const Living=preload("res://sim/living.gd")
const Charter=preload("res://sim/charter.gd")
var legacy31:=Charter.new()
var current:=Charter.new()
var prior30:=Living.new()
var rules30:Dictionary
var original:=Development.new()
var original_rules:Dictionary
var previous:=Economy.new()
var previous_rules:Dictionary

var prior:=Legacy.new()
var model:RefCounted:
 get:
  if s.calibration=="022": return prior
  if s.calibration=="023": return previous
  if s.calibration=="029": return original
  if s.calibration=="030": return prior30
  if s.calibration=="031": return legacy31
  return current
const MONTHS=["January","February","March","April","May","June","July","August","September","October","November","December"]
const SEASONS=["January","April","July","October","December"]
var headlines: Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/gazette.json"))
var old_rules:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/v022/council.json"))
var rules:Dictionary:
 get:
  if s.calibration=="022": return old_rules
  if s.calibration=="023": return previous_rules
  if s.calibration=="029": return original_rules
  if s.calibration=="030": return rules30
  return current_rules
var estate:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/estate.json"))
var current_rules:Dictionary={}
var unlocks:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/unlocks.json"))
var s: Dictionary={"politics":2,"calibration":"032","identity":0,"risk":0,"deals":{},"months":[],"offset":0,"pending":"","schema":2050,"king":"Sam","turn":1,"flags":{},"opinions":{"River":0,"Lantern":0,"Tomas":0,"Elin":0,"Coast":0,"Inland":0,"Chamber":0},"pools":{"Energy":4,"Authority":8,"Cash":2800000},"signed":{},"news":[],"ledger":[],"debug":false}

var cabinet:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/cabinet.json"))
const VISITS=[["Elena","blind_review","recused"],["Rima","apprentice_chair","joint_minutes"],["Tarin","crew_line","official_line"],["Tal","shared_desk","tal_floor","separate_record"]]

func met(person:String)->bool:
 for entry in VISITS:
  if entry[0]!=person: continue
  for flag in entry.slice(1):
   if s.flags.get(flag,false): return true
 return false

func private_visit()->String:
 if s.calibration=="022" or s.turn>4 or s.pending!="": return ""
 var person:String=VISITS[s.turn-1][0]
 if met(person): return ""
 if person=="Tarin" and "crossing" not in hearing_ids(): return ""
 return person

func recollections(person:String)->Array:
 var notes:Array=[]
 for item in cabinet[person].memories:
  if get_var(item[0]): notes.append(item)
 if person=="Rima" and s.turn>=3 and get_var("yard_pact") and int(s.signed.get("Training",99))>2:
  notes.append(["missed_june",-1,"The June deadline passed without funding. She had to tell the tutors herself."])
 return notes

func rapport(person:String)->int:
 var value:=0
 for note in recollections(person): value+=int(note[1])
 return clampi(value,-3,4)

func sponsor(k:String)->String:
 if s.calibration=="022": return ""
 var person:=""
 if k in ["Notes","Bond"]: person="Elena"
 if k in ["Training","Clinics"]: person="Rima"
 if person!="" and met(person) and rapport(person)>=2: return person
 return ""

func personal_post()->String:
 if s.turn!=5: return ""
 var lines:=PackedStringArray()
 if met("Tal") and coup(): return "The clerk slips you the last page of the chamber minutes. Tal has signed it in the margin, next to the vote the guard tried to erase."
 if met("Tal") and national_result().begins_with("Civil war"): return "Tal sends a list of schools with intact kitchens. Beside each address someone has written how many people can eat there tonight."
 if modern() and not coup() and national_result()=="":
  if get_var("shared_call"): lines.append("Elin forwards a voicemail. Two voices say ‘On behalf of’ and dissolve into laughter. Underneath she’s written, ‘I kept the first take.’")
  elif get_var("shared_note"): lines.append("Elin has saved a copy of your joint reply in the family archive. She’s filed it under ‘Things Mum would have signed’." )
 if get_var("shared_desk"): lines.append("A photograph from Rima. Two women in their twenties carrying a green stool up a flight of stairs. On the back Elena has written, “Third floor. No lift.”")
 elif get_var("separate_record"): lines.append("Two envelopes from the cabinet. The ministers still disagree on the numbers. Both have underlined the same sentence about the early shift.")
 elif get_var("tal_floor"): lines.append("Tal sends you the crossword from the day of the debate. He’s filled in just one answer. Seven letters. Service.")
 if met("Tal") and rapport("Tal")>=2 and not get_var("shared_desk"):
  lines.append("Tal has added a line in his own hand. “The hotel was the Mirren. Ask for the onion soup if you’re ever there. I still make it on Sundays.”")
 if get_var("safe_return"): lines.append("At six, Tarin sends a recording. Two harbour masters count the boats home. A child says goodnight.")
 elif get_var("crew_line") and get_var("Passage"): lines.append("Tarin sends the crews’ last peacetime log. In the margin someone has written the names of the boats still waiting to come home.")
 return "\n\n".join(lines)

# Historic models use packed rows. Only this adapter knows the disk schema.
func read_policies(path:String)->void:
 var records:Dictionary=JSON.parse_string(FileAccess.get_file_as_string(path))
 for id in records:
  current_rules[id]=Policy.pack(records[id])

func policy(id:String)->Policy:
 return Policy.new(rules[id])

func _init()->void:
 current.fixed_math=true
 s.risk=randi_range(1,2147483646)
 read_policies("res://content/council.json")
 read_policies("res://content/extensions.json")
 previous_rules=current_rules.duplicate(true)
 for k in current.projects:
  var project:Dictionary=current.projects[k]
  current_rules[k]=project.rule
  briefs[k]=project.brief
  var parent:String=project.rule[10]
  if parent!="": unlocks[k]={"completed":parent,"quarters":current.projects[parent].rule[6]}
 original_rules=current_rules.duplicate(true)
 var additions:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/state030.json"))
 for k in additions:
  current_rules[k]=additions[k].rule
  briefs[k]=additions[k].brief
 var edits:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/updates030.json"))
 for k in edits:
  for field in edits[k]: current_rules[k][int(field)]=edits[k][field]
 rules30=current_rules.duplicate(true)
 for k in current.laws:
  current_rules[k]=current.laws[k].rule
  briefs[k]=current.laws[k].brief
 for key in estate:
  current_rules[key]=Policy.pack(estate[key])
  briefs[key]=estate[key].brief
 s.econ=model.initial()

func charter()->bool:
 return s.calibration in ["031","032"]

func authority_cap(state:Dictionary=s)->int:
 if state.calibration not in ["031","032"]: return 6
 return 8+int(state.flags.get("depot",false))+int(state.flags.get("command",false))+int(state.flags.get("mandate_earned",false))

func statute(topic:String)->String:
 return current.statute(s.signed,topic,s.turn) if charter() else ""

func volunteer_threshold()->int:
 return 50-4*int(statute("Security")=="Guard")-3*int(statute("Liberties")=="Privacy")

func occasions()->Array[String]:
 var items:Array[String]=[]
 if not charter() or s.turn>4 or s.pending!="": return items
 if s.calibration=="032":
  if s.turn==3 and (get_var("stay_work") or get_var("split_work")) and not (get_var("clip_public") or get_var("clip_private")): items.append("photograph")
  if s.turn==2 and not (get_var("bus_local") or get_var("bus_swap")): items.append("last_bus")
  if s.turn==4 and (get_var("bus_local") or get_var("bus_swap")) and not (get_var("bus_trial") or get_var("bus_evidence")): items.append("last_bus_return")
 if s.turn==1 and statute("Ownership")=="" and not (get_var("sale_hearing") or get_var("buy_hearing")): items.append("cabinet_law")
 if get_var("Knowledge") and not (get_var("campus_walk") or get_var("campus_floor")): items.append("inauguration")
 if s.turn==3 and (get_var("accord") or get_var("safe_return")) and not (get_var("Corridor") or get_var("summit_public") or get_var("summit_crew")): items.append("summit")
 if s.turn==4 and not (get_var("review_public") or get_var("review_local")):
  for k in current.laws:
   if s.signed.get(k,4)<4:
    items.append("law_review")
    break
 return items

func modern()->bool:
 return s.calibration in ["030","031","032"]

func recovery()->int:
 if charter(): return authority_cap()-get_var("Authority")
 if not modern(): return 2
 return 3+int(get_var("River")>0 and get_var("Lantern")>0)

func satisfaction()->int:
 var regions:=get_var("Coast")+get_var("Inland")
 var faith:=get_var("River")+get_var("Lantern")
 return clampi(s.econ.confidence+regions+faith-friction("Coast","Inland")-friction("River","Lantern"),0,100)

func reputation()->int:
 return get_var("summit_crew")+get_var("crew_line")+get_var("mera")+get_var("accord")+get_var("safe_return")+get_var("Observers")-get_var("Drives")-2*get_var("Passage")

func delivered(k:String)->bool:
 return modern() and k in s.signed and s.turn>s.signed[k]

func reaction(k:String)->String:
 var shifts:=PackedStringArray()
 for key in policy(k).effects:
  var amount:=int(policy(k).effects[key])
  if k not in s.signed: amount=clampi(get_var(key)+amount,-10,10)-get_var(key)
  shifts.append("%s %+d"%[key,amount])
 return "   •   ".join(shifts)

func karsin_response()->String:
 if get_var("Passage"): return "Mera has suspended freight talks for the rest of the year."
 if get_var("Corridor"): return "Karsin accepts the shared cargo seal. Mera guarantees the summer slots."
 if get_var("accord") or get_var("safe_return"):
  if s.turn>3: return "The summer insurance window closed without a freight agreement."
  if reputation()<2: return "Karsin wants cargo checks. Mera needs standing 2 to insure the route. Invite inspectors through Royal decrees → Diplomacy."
  return "Karsin will recognise a shared cargo seal. Mera offers summer freight cover through Assembly → Diplomacy."
 if get_var("standstill"): return "Karsin keeps the buoys in place. The ordinary standstill gives Mera no basis for freight insurance."
 if get_var("war_motion"): return "Mera pauses talks while the Assembly considers the crossing."
 if get_var("Observers"): return "Karsin accepts the inspection protocol. Mera still needs a joint survey or protected fishing passage."
 if get_var("Drives"): return "Karsin asks for evidence that civilian cargo is separate from the naval order. Independent checks can recover one point with Mera."
 return "Mera requires a joint survey or protected fishing passage and diplomatic standing of 2 for summer freight cover."

func development()->Dictionary:
 if s.calibration not in ["029","030","031","032"]: return {}
 return current.levels(s.signed,mini(4,s.turn))

func opens(k:String)->int:
 return int(s.signed.get(k,s.turn))+int(current.projects[k].rule[6])

func works_note(k:String)->String:
 var changes:=PackedStringArray()
 for key in current.projects[k].points:
  var n:=int(current.projects[k].points[key])
  var channel:Array=Development.CHANNELS[key]
  changes.append("%s +%d  •  %s capacity and orders +%d%%"%[key,n,channel[0],channel[1]*n])
 var opening:=opens(k)
 var stage:="Opens" if k in s.signed else "If approved now, opens"
 if opening<=s.turn: stage="Open since"
 return stage+" "+SEASONS[opening-1]+" 2050. Lasting effects"+"\n"+("\n".join(changes))

func growth_count(report:Dictionary)->int:
 return int(report.real>=20850000)+int(report.exports>=5080000)+int(report.jobs>=7750000)

func growth_goal()->int:
 return 2 if s.calibration in ["029","030","031","032"] else 3

func get_var(key:String)->int:
 if key=="Quarter": return s.turn
 if key=="Votes": return votes()
 if key.begins_with("law_"):
  var id:=key.trim_prefix("law_")
  return int(id in current.laws and statute(briefs[id][0])==id)
 if key=="air_ready": return int(s.turn>=3 and s.signed.has("Strip") and s.signed.has("Radar") and s.signed.Radar<s.turn)
 if key=="engineers_ready": return int(s.signed.has("Reserve") and s.signed.Reserve<s.turn)
 if key=="equipment_ready": return int(delivered("Drives"))
 if key=="battery_ready": return int(delivered("Battery") and not get_var("battery_used"))
 if key=="volunteers": return int(modern() and satisfaction()>=volunteer_threshold() and get_var("River")>0 and get_var("Lantern")>0)
 if key in Development.CHANNELS: return development().get(key,0)
 if cabinet.has(key): return rapport(key)
 if key=="joint_ready": return int(met("Elena") and met("Rima") and rapport("Elena")>=2 and rapport("Rima")>=2)
 if key=="crew_terms": return int(get_var("crew_line") and rapport("Tarin")>=2)
 if key=="funded_june": return int(int(s.signed.get("Training",99))<=2)
 if key in ["inflation","unemployment","food","housing","real_pay","confidence","rate"]: return s.econ[key]
 if key in s.signed: return 1
 return int(s.pools.get(key,s.opinions.get(key,s.flags.get(key,false))))

func set_flag(key:String,value:bool)->bool:
 if key in cabinet or key in rules or key in s.pools or key in s.opinions: return false
 if key=="equalise" and value and not get_var(key):
  var gap:=get_var("Coast")-get_var("Inland")
  shift("Inland" if gap>0 else "Coast",mini(2,absi(gap)))
 if value and not get_var(key) and headlines.has(key):
  s.news.push_front(SEASONS[s.turn-1]+"   /   "+headlines[key])
 s.flags[key]=value
 return value

func shift(key:String,amount:int)->int:
 if key in ["Energy","Authority"]: s.pools[key]=clampi(get_var(key)+amount,0,8 if key=="Energy" else authority_cap())
 if key in s.opinions: s.opinions[key]=clampi(get_var(key)+amount,-10,10)
 return get_var(key)

var briefs:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/briefs.json"))
var districts:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/districts.json"))

func friction(a:String,b:String)->int:
 var gap:=absi(get_var(a)-get_var(b))
 if s.calibration=="022" or s.get("old_final",false): return gap
 return clampi(ceili((gap-2)*0.5),0,3)

func votes()->int:
 return 109+get_var("Chamber")-friction("Coast","Inland")-friction("River","Lantern")

func house(k:String)->String:
 return "Assembly" if policy(k).votes>0 else "Royal decrees"

func docket(body:String,topic:String,town:String="")->Array[String]:
 var items:Array[String]=[]
 for k in visible_orders():
  if k in s.signed: continue
  if house(k)!=body or briefs[k][0]!=topic: continue
  if town!="" and policy(k).district!=town: continue
  items.append(k)
 return items

func division(k:String)->Dictionary:
 if not rules.has(k) or house(k)!="Assembly": return {}
 var extra:=0
 var rescue:=0
 var hearing:=0
 if s.calibration!="022":
  extra=int(briefs[k][3])
  if k=="Appeal" and get_var("appeal_backed"): extra+=2
  if (k=="Buy" and get_var("buy_hearing")) or (k=="Sell" and get_var("sale_hearing")): extra+=1
  if k in ["Notes","Bond","Tariff","Levy"] and forecast().close<1500000 and forecast(k).close>forecast().close: rescue=4
  if get_var("committee_"+k): hearing=3
 var deal:=4 if s.get("deals",{}).has(k) else 0
 var advocate:=sponsor(k)
 return {"deal":deal,"sponsor":advocate,"base":votes(),"bloc":extra,"rescue":rescue,"hearing":hearing,"total":votes()+deal+extra+rescue+hearing+int(advocate!="")}

func can_hear(k:String)->bool:
 if s.turn>4 or s.pending!="" or s.calibration=="022" or not revealed(k) or k in s.signed: return false
 if get_var("hearing_q%d"%s.turn) or get_var("committee_"+k): return false
 var tally:=division(k)
 return not tally.is_empty() and tally.total>=103 and tally.total<106

func hear(k:String)->bool:
 if not can_hear(k): return false
 set_flag("committee_"+k,true)
 set_flag("hearing_q%d"%s.turn,true)
 s.news.push_front(SEASONS[s.turn-1]+"   /   Three independents support "+policy(k).title+" after a public hearing. Their confidence votes remain open.")
 return true

func profile(town:String)->Dictionary:
 var d:Dictionary=districts[town].duplicate(true)
 d.population=d.areas.values().reduce(Economy.add,0)
 d.standing=get_var(d.bloc)
 d.output=0
 d.jobs=0
 d.lines=[]
 var last:Dictionary={} if s.econ.reports.is_empty() else s.econ.reports.back()
 for sector in model.sectors:
  if model.sectors[sector][5]!=town: continue
  var amount:int=s.econ.capacity[sector] if last.is_empty() else last.output[sector]
  var jobs:int=s.econ.jobs[sector]
  d.output+=amount
  d.jobs+=jobs
  if s.calibration=="022":
   d.lines.append([sector,amount,jobs])
  else:
   var parts:Dictionary=current.industries[sector]
   var values:Dictionary=Economy.split_units(amount,parts) if last.is_empty() else last.detail
   var people:Dictionary=Economy.split_units(jobs,parts) if last.is_empty() else last.employment
   for child in parts: d.lines.append([child,values[child],people[child]])
 return d

func grant(state:Dictionary,q:int)->int:
 if state.calibration!="032" or q>4: return 0
 for id in state.deals:
  if state.deals[id]+1==q:
   return 45000 if (int(state.risk)+q)%3==0 else 20000
 return 0

func can_offer(k:String)->bool:
 if s.calibration!="032" or s.turn>3 or s.pending!="" or k in s.signed or not revealed(k): return false
 if s.turn in s.deals.values() or house(k)!="Assembly": return false
 var tally:int=division(k).total
 return tally>=102 and tally<106

func negotiate(k:String)->bool:
 if not can_offer(k): return false
 s.deals[k]=s.turn
 if not trigger_decree(k):
  s.deals.erase(k)
  return false
 s.news.push_front("Four local deputies backed "+policy(k).title+". The district travel fund will cost 20M or 45M next quarter.")
 return true

func projection(k:String="")->Dictionary:
 if s.pending!="" or s.turn>4 or (k!="" and (k in s.signed or not revealed(k))): return {}
 var copy=get_script().new()
 copy.s=s.duplicate(true)
 if k!="": copy.apply_order(k)
 if not copy.close_turn(s.turn) or copy.s.econ.reports.is_empty(): return {}
 return {"cash":copy.get_var("Cash"),"jobs":copy.s.econ.reports.back().jobs,"prices":copy.s.econ.inflation,"confidence":copy.s.econ.confidence,"votes":copy.votes(),"energy":copy.get_var("Energy")}

func regional_response(report:Dictionary)->void:
 var net:=0
 for bloc in ["Coast","Inland"]:
  var actual:=0
  var base:=0
  for town in report.regional:
   if districts[town].bloc==bloc:
    actual+=report.regional[town][0]
    base+=report.regional[town][1]
  if base==0 or absi(actual-base)*100<base*3: continue
  var delta:=signi(actual-base)
  shift(bloc,delta)
  net+=delta
  s.news.push_front("%s output is %.1f%% %s the starting level. Local support %+d."%[bloc,100.0*absi(actual-base)/base,"above" if delta>0 else "below",delta])
 if absi(net)==2:
  shift("Chamber",signi(net))
  s.news.push_front("Both regions moved together. Tal’s support changes by %+d."%signi(net))

func obligations(q:int)->Dictionary:
 var bills:Dictionary={}
 if q<s.turn or q>4: return bills
 for k in s.signed:
  var r:=policy(k)
  if r.cost>0 and (r.quarters==0 or q-s.signed[k]<r.quarters): bills[r.title]=r.cost*1000
 if grant(s,q)>0: bills["Agreed travel grants"]=grant(s,q)
 if q==3 and not s.signed.has("Bond"): bills["September principal"]=600000
 return bills

func forecast(extra:String="")->Dictionary:
 var plan:Dictionary=s.signed.duplicate()
 if extra!="" and extra in rules and not plan.has(extra): plan[extra]=s.turn
 var result:=Legacy.budget(s.econ,plan,s.turn) if s.calibration=="022" else Economy.budget(s.econ,plan,s.turn)
 var fees:=grant(s,s.turn)
 for k in plan:
  var r:=policy(k)
  if r.quarters==0 or s.turn-int(plan[k])<r.quarters: fees+=int(r.cost)*1000
 var due:=600000 if s.turn==3 and not plan.has("Bond") else 0
 if s.turn<s.econ.first: result.net=-150000
 result.assets=current.transfer(plan,s.turn) if charter() else 0
 result.fees=fees
 result.due=due
 result.close=get_var("Cash")+result.net+result.issue+result.assets-fees-due
 if s.pending!="": result.close+=s.months.back()[1]
 return result

func revealed(k:String)->bool:
 if not rules.has(k): return false
 if s.signed.has(k): return true
 var row:=policy(k)
 if k in estate and s.calibration!="032": return false
 if k in ["Trust","Rent"] and (s.turn!=4 or not get_var("lease_heard") or get_var("Trust") or get_var("Rent")): return false
 if k=="Appeal" and s.turn<2: return false
 if k=="Corridor" and (s.turn!=3 or not (get_var("accord") or get_var("safe_return")) or get_var("Passage")): return false
 if k=="Observers" and (get_var("war_motion") or s.turn<2 or get_var("Corridor") or get_var("Passage") or (get_var("standstill") and not get_var("safe_return"))): return false
 if k=="Drives" and get_var("refit"): return false
 if k=="Stores" and (get_var("Energy")>=2 or "fleet" not in hearing_ids()): return false
 if s.turn>row.deadline: return false
 if row.requires!="" and not s.signed.has(row.requires): return false
 var gate:Dictionary=unlocks.get(k,{})
 if s.turn<gate.get("start",1): return false
 if gate.has("completed"):
  if not s.signed.has(gate.completed) or s.ledger.size()<s.signed[gate.completed]+gate.quarters-1: return false
 if k=="Audit" and statute("Liberties")=="Open": return true
 if gate.has("any"):
  for flag in gate["any"]:
   if get_var(flag): return true
  return false
 return true

func visible_orders()->Array[String]:
 var result:Array[String]=[]
 for k in rules:
  if revealed(k): result.append(k)
 return result

func coup()->bool:
 return s.turn==5 and votes()<106 and get_var("guard_mandate")==1

func blocked(k:String)->String:
 if s.pending!="" or not rules.has(k) or s.turn>4: return "Session closed."
 var r:=policy(k)
 if k in s.signed: return "Already enacted."
 var reasons:=PackedStringArray()
 if s.turn>r.deadline: reasons.append("The deadline has passed.")
 if r.requires!="" and not s.signed.has(r.requires): reasons.append("First enact "+policy(r.requires).title+".")
 if not revealed(k): reasons.append("This proposal is not yet available.")
 if k in current.laws:
  var topic:String=briefs[k][0]
  var active_law:=statute(topic)
  if active_law!="" and s.signed[active_law]==s.turn: reasons.append("A law on this subject passed this quarter. Reconsider it next quarter.")
  if topic=="Security" and get_var("security_set"): reasons.append("The Speaker has already assigned protection for the vote.")
 if k=="Corridor" and reputation()<2: reasons.append("Mera requires standing 2. Invite independent inspectors under Royal decrees → Diplomacy.")
 if r.votes>0:
  var count:int=division(k).total
  if count<r.votes: reasons.append("%d votes secured. Find %d more for this bill."%[count,106-count])
 if get_var("Authority")<r.authority: reasons.append("Insufficient authority. Next quarter restores %d, capped at %d."%[recovery(),authority_cap()])
 var after:int=forecast(k).close
 var floor_cash:=900000 if s.calibration=="032" else 1500000
 var baseline:int=forecast().close
 if after<floor_cash and after<baseline:
  var gap:int=mini(floor_cash,baseline)-after
  reasons.append("Cash reserve. Raise at least %d thousand crowns first. Check domestic notes, refinancing or revenue bills."%gap)
 return " ".join(reasons)

func trigger_decree(k:String)->bool:
 if blocked(k)!="": return false
 return apply_order(k)

func apply_order(k:String)->bool:
 var r:=policy(k)
 if r.votes>0:
  var tally:=division(k)
  s.news.push_front(SEASONS[s.turn-1]+"   /   "+r.title+" passed with %d votes, including %d bill-specific votes."%[tally.total,tally.total-tally.base])
 var response:=reaction(k)
 s.signed[k]=s.turn
 if k=="Stores": shift("Energy",2)
 if k=="Extension": shift("Energy",1)
 s.pools.Authority-=int(r.authority)
 for key in r.effects: shift(key,int(r.effects[key]))
 s.news.push_front(SEASONS[s.turn-1]+"   /   "+r.news+("   •   "+response if modern() and response!="" else ""))
 return true

func month_supply(m:int)->int:
 return 1+int(get_var("Grid") and m>3*s.signed.Grid)+int(m<=3 and get_var("Fuel"))

func month_demand(m:int)->int:
 if m==12 and int(s.signed.get("Heat",99))+2<=4: return 1
 return 2 if m in [1,2,7,8,12] else 1

func reserve_outlook()->Dictionary:
 var stock:=get_var("Energy")
 var cuts:=PackedStringArray()
 for month in range(s.months.size()+s.offset+1,mini(s.turn*3,12)+1):
  stock+=month_supply(month)-month_demand(month)
  if stock<0: cuts.append(MONTHS[month-1])
  stock=clampi(stock,0,8)
 if s.signed.get("Cells")==s.turn: stock=mini(8,stock+2)
 return {"stock":stock,"cuts":cuts}

func run_months(expected:int,answer:String="")->bool:
 if expected!=s.turn or expected>4 or s.pending!=answer: return false
 if answer!="":
  if answer=="february":
   if get_var("listen") and get_var("ward_answered"): shift("Chamber",1)
   if get_var("ward_answered"):
    s.news.push_front("February   /   "+("Leda confirms the ward has heat." if get_var("called") else "The coast lends Venn a generator. A sailing is cancelled."))
  else:
   if get_var("air_drop"): s.news.push_front("August   ·   The air force flies stores from Kes. Ferry passengers wait until dawn.")
   elif get_var("evac"): s.news.push_front("August   ·   The reserve restores the passenger ramp. Freight stays ashore.")
   else: s.news.push_front("August   /   "+("One ramp ran on mobile power. The supply ship got away." if get_var("battery_used") else ("Harbour lights restored." if get_var("lit_port") else "Hundreds stranded at Cavo overnight.")))
  s.pending=""
 var f:=forecast()
 var start:int=2800000 if s.ledger.is_empty() else s.ledger.back()[3]
 while s.months.size()+s.offset<s.turn*3:
  var m:int=s.months.size()+s.offset+1
  var cost:int=-(Legacy.installment(f.net,m) if s.calibration=="022" else Economy.installment(f.net,m))-(f.issue+f.assets if m%3==0 else 0)+(f.fees+f.due if m%3==0 else 0)
  if m==7 and s.calibration!="022" and not (get_var("Passage") or get_var("accord") or get_var("standstill")):
   set_flag("standstill",true)
   shift("Coast",-2)

  var before:int=get_var("Energy")
  var supply:=month_supply(m)
  var demand:=month_demand(m)
  shift("Energy",supply-demand)
  var shortage:=maxi(0,demand-supply-before)
  if s.turn>=s.econ.first: model.month(s.econ,s.signed,m,shortage,demand)
  if shortage>0:
   shift("Chamber",-1)
   s.news.push_front(MONTHS[m-1]+"   /   Rolling cuts cost Tal one vote.")
  s.pools.Cash-=cost
  s.months.append([m,cost,s.pools.Cash,before,supply,demand,get_var("Energy")])
  if charter(): s.news.push_front(MONTHS[m-1]+"   ·   2050     "+Annals.entry(self,m,shortage>0))
  if m in [1,7]:
   s.pending="february" if m==1 else "august"
   return true
 if s.turn>=s.econ.first:
  var report:Dictionary=model.settle(s.econ,s.signed,s.turn,f.due,f.fees)
  if s.calibration=="032":
   regional_response(report)
   if grant(s,s.turn): s.news.push_front("District travel claims paid • %dM. Patients can claim a return fare to the regional hospital."%roundi(grant(s,s.turn)*0.001))
  if s.econ.confidence<45:
   shift("Chamber",-1)
   s.news.push_front("Household squeeze costs Tal a deputy. Food affordability stands at %.1f."%(s.econ.food*0.01))
  elif s.econ.confidence>=50:
   shift("Chamber",1)
   s.news.push_front("Household confidence recovers. One deputy returns to Tal.")
  s.news.push_front("Q%d    /    Inflation %.1f%%    •    Unemployment %.1f%%    •    Exports %.1fM"%[s.turn,s.econ.inflation*0.01,s.econ.unemployment*0.01,report.exports*0.001])
 f.close=s.pools.Cash
 s.ledger.append([start,f.fees,f.due,f.close])
 if s.turn==2 and get_var("yard_pact"):
  if not get_var("Training"):
   shift("Chamber",-3)
   s.news.push_front("June   /   The tutors go home. Rima releases three deputies from their pledge.")
  else: s.news.push_front("June   /   Training funded. Rima retains all three yard votes.")
 if s.turn==2 and get_var("command") and get_var("Port"):
  if charter(): set_flag("mandate_earned",true)
  shift("Authority",1)
  s.news.push_front("June   /   Port release strengthens the royal mandate.")
 if f.close<1500000:
  shift("Chamber",-3)
  s.news.push_front(headlines.breach)
 if s.turn==3: s.news.push_front(headlines.roll if get_var("Bond") else headlines.redeem)
 if s.turn==1 and not get_var("Fuel"):
  shift("Inland",-2)
  s.news.push_front(headlines.ward)
 if get_var("Grid") and s.turn==s.signed.Grid+1: s.news.push_front(headlines.repair)
 if s.turn==3: s.news.push_front(headlines.divide if abs(get_var("River")-get_var("Lantern"))>1 else headlines.united)
 if s.calibration in ["029","030","031","032"]:
  for k in current.projects:
   if k in s.signed and opens(k)==s.turn+1:
    s.news.push_front(SEASONS[s.turn]+"   /   "+current.projects[k].opening)
 if modern():
  if s.signed.get("Drives")==s.turn: s.news.push_front(SEASONS[s.turn]+"   /   Cavo returns two patrol boats to service. The engineer who used to swap the motor between them finally gets a weekend off.")
  if s.signed.get("Battery")==s.turn: s.news.push_front(SEASONS[s.turn]+"   /   The mobile battery passes its ramp test. The dispatcher keeps a socket free for the medicine lockers.")
 if s.signed.get("Cells")==s.turn:
  var added:=shift("Energy",2)
  s.news.push_front("Venn connects its new battery banks. Emergency stock now stands at %d of 8."%added)
 if s.signed.get("Sun",99)+1==s.turn: s.news.push_front("The estates finish wiring the roofs. Next quarter the utility can cancel eight units of foreign power.")
 s.turn+=1
 s.pools.Authority=mini(authority_cap(),s.pools.Authority+recovery())
 return true

func close_turn(expected:int)->bool:
 if not run_months(expected): return false
 if s.pending!="": return run_months(expected,s.pending)
 return true

func hearing_ids()->Array[String]:
 var result:Array[String]=[]
 if s.calibration=="022" or s.pending!="" or s.turn>4: return result
 match s.turn:
  1:
   if not (get_var("books_pact") or get_var("yard_pact") or get_var("faith_pact")): result.append("caucus")
  2:
   if not (get_var("mera") or get_var("refit")): result.append("shoal")
  3:
   if not (get_var("accord") or get_var("standstill") or get_var("war_motion")): result.append("crossing")
   if not get_var("hearing_done") and (get_var("books_pact") or get_var("yard_pact") or get_var("Coast")!=get_var("Inland")): result.append("whip")
  4:
   if get_var("Passage") and not (get_var("convoy") or get_var("truce") or get_var("hold_line")): result.append("fleet")
   if get_var("Cash")<1500000 and votes()<106 and not (get_var("clearance") or get_var("relief_talks")): result.append("bread")
 return result

func invitation()->String:
 if not modern() or s.pending!="": return ""
 if s.turn==2 and not (get_var("school_visit") or get_var("quiet_day")): return "kitchen_table"
 if s.turn==3 and not (get_var("joint_route") or get_var("estate_bus") or get_var("quay_bus")): return "heat_network"
 if s.turn==4 and not (get_var("shared_call") or get_var("shared_note")): return "sunday_home"
 return ""

func readiness()->int:
 var refitted:=get_var("refit") if not modern() or s.turn>=3 else 0
 return maxi(refitted,get_var("equipment_ready"))+maxi(get_var("lit_port"),get_var("air_drop"))+get_var("convoy")

func minister_advice(k:String)->String:
 if k in s.signed or s.calibration=="022": return ""
 match k:
  "Training":
   if get_var("yard_pact") and s.turn<=2: return "Rima Sol   /   The tutors have until June. Funding now keeps three yard deputies with Tal."
   if get_var("yard_pact"): return "Rima Sol   /   The June vote has passed. Training can still help students, but the deputies are free to vote as they please."
  "Passage":
   if get_var("air_ready"): return "Adel Renn   ·   Kes can cover the August shipment by air. We would still need serviceable patrols or a winter convoy."
   if get_var("Battery"): return "Tarin Vale   /   The mobile battery can run the August ramp without drawing on the grid. Dispatch it when the harbour calls."
   return "Tarin Vale   /   "+("Our patrols are ready. Either supply run will do." if get_var("refit") or get_var("equipment_ready") else "We lack working patrols. We need both the August pier and a winter convoy. Each takes two reserve units.")
  "Bond","Notes":
   if get_var("books_pact"): return "Elena Marović   /   I’ll publish the terms. Every crown we borrow goes on the books as debt."
  "Freight":
   if get_var("yard_pact"): return "Rima Sol   /   These are the same apprentices we brought before the committee. They travel on the morning boat."
  "Water","Ferries":
   var gap:=get_var("Inland")-get_var("Coast")
   if (k=="Water" and gap>=0) or (k=="Ferries" and gap<=0): return "Iven Tal   /   This favours a district that is already keeping pace. The other delegation will want its turn."
 return ""

# Read-only dispatch. The same flags drive the council and December result.
func dispatch_id()->String:
 if s.calibration=="022" or s.turn>4: return ""
 if get_var("Passage"):
  if get_var("truce"): return "truce"
  if get_var("convoy"): return "lift"
  if get_var("hold_line"): return "hold"
  if get_var("air_drop"): return "air"
  if s.turn==4: return "pier" if get_var("lit_port") else "missed"
  return "war"
 if get_var("accord"): return "accord"
 if get_var("safe_return"): return "safe"
 if get_var("standstill"): return "pause"
 if get_var("war_motion"): return "motion"
 if s.turn==3: return "draft" if get_var("mera") else "buoys"
 if get_var("refit"): return "refit"
 if get_var("mera"): return "mediator"
 if s.turn==2: return "boarding"
 return "claim"

func crisis_note()->String:
 var notes:=PackedStringArray()
 if s.calibration=="022": return ""
 if get_var("Passage"):
  if get_var("truce"): notes.append("Ceasefire signed. Winter demobilisation still costs 180M.")
  else: notes.append("War with Karsin   •   %d/2 supply conditions met. Working patrols, August supply and the final convoy each count once. Fewer than two means defeat."%readiness())
 elif get_var("accord"): notes.append("Mera accord   •   Both survey crews have access.")
 elif get_var("standstill"): notes.append("East Sound   •   Survey suspended under the standstill.")
 elif s.turn==3: notes.append("East Sound   •   Without an agreement or a funded crossing the crews must withdraw. Coastal support will fall.")
 if get_var("yard_pact") and s.turn<=2 and not get_var("Training"): notes.append("Rima needs training funded by June to keep three votes.")
 if s.turn<=4 and forecast().close<900000: notes.append("Crash risk   •   Below 900M in December, output under 19,500M will trigger a crash. Protect power and liquidity.")
 if get_var("clearance"): notes.append("Armed district units have split. A crash and a lost majority now mean civil war.")
 return "\n".join(notes)

func national_result()->String:
 if s.turn!=5 or s.calibration=="022" or s.econ.reports.is_empty(): return ""
 var r:Dictionary=s.econ.reports.back()
 if get_var("Cash")<900000 and r.real<19500000:
  if get_var("clearance") and votes()<106: return "Civil war. The economic crash leaves the guard unpaid. District commanders refuse the clearance order and seize the relief depots. Elin and Tomas open the palace to displaced families."
  return "Economic crash. Production has contracted and the Treasury cannot cover the next payroll cycle. The banks restrict withdrawals. At the Cavo yard, the Friday shift goes home before noon."
 if get_var("Cash")>=1500000 and growth_count(r)>=growth_goal() and votes()>=106 and not get_var("Passage"):
  if growth_count(r)==2:
   return "Economic powerhouse. Two of the three winter targets are met with the reserve intact. Varenna keeps its trading lanes open without sending the fleet."
  return "Economic powerhouse. Output, exports and employment have all cleared the winter targets with the reserve intact. For the first time in years, the yard is interviewing apprentices for a second shift."
 return ""

func foreign_result()->String:
 if get_var("Passage"):
  if get_var("truce"): return "Ceasefire with Karsin. The crews come home. The maritime claim remains unresolved."
  if readiness()>=2: return "Victory over Karsin. The patrols keep the lane open until Karsin withdraws its buoys. The first civilian boat through is carrying mail."
  return "Defeat by Karsin. The patrols run short of supplies. Under the armistice Varenna gives up access to East Sound."
 if get_var("accord"): return "The Mera accord holds. Fishers from both countries witness the first joint survey."
 if get_var("safe_return"): return "The survey is suspended. Both fishing fleets use the agreed check-in channel. The patrols leave their passage open."
 if get_var("standstill"): return "The survey season ends without a shot. Karsin still controls the lane."
 return ""

func next_year()->String:
 if s.turn!=5: return ""
 if coup(): return "The guard has taken the chamber. The Speaker asks the district courts to preserve the roll call. No new royal orders can be issued."
 if national_result().begins_with("Civil war"): return "The mayors offer a January meeting on safe routes for food deliveries. Neither side has agreed to disarm."
 var lines:=PackedStringArray()
 if national_result().begins_with("Economic crash"): lines.append("The banks will reopen only after a payroll guarantee. The first talks are set for 2 January.")
 elif votes()<106: lines.append("The Speaker needs a new coalition. Until then, the cabinet can pay existing contracts but cannot propose a new budget.")
 elif get_var("Passage"): lines.append("Tal wants a January vote on demobilisation. The crews are still waiting for their leave dates.")
 elif get_var("accord"): lines.append("Mera wants an answer on the first joint survey revenues. Tal proposes a public dividend.")
 else: lines.append("Tal has booked the first sitting in January for a debate on who sets rents on Crown land.")
 if get_var("Trust"): lines.append("At Kes, the mechanics vote on their first manager next week. A bench by the south door has been cleared for trainees.")
 elif get_var("Rent"): lines.append("The cargo operator has paid the first year in advance. The technicians need a new workshop. There is no second rent cheque in January.")
 elif get_var("lease_heard"): lines.append("The south hangar opens on a monthly licence. The operator has put the spring intake on hold.")
 if get_var("floor_heard") and get_var("Rent"): lines.append("The night shift has asked the carrier to put its bus guarantee in writing.")
 if get_var("bench") and get_var("Rent"): lines.append("Rima has attached your promise of workshop space to the first question of the new session.")
 if get_var("audit_bid") and get_var("Trust"): lines.append("The finance committee will ask why the published commercial bid lost to the cooperative.")
 if get_var("next_estate"): lines.append("Your first request for 2051 is a workforce plan for each Crown lease. Kes will be the first case.")
 elif get_var("next_budget"): lines.append("Your first request is a district hearing on the money already committed for 2051.")
 elif get_var("next_leave"): lines.append("The defence ministry has been asked to publish a timetable for relief crews and leave.")
 if get_var("duet"): lines.append("Elin sends you the rehearsal date. This time your name is printed alongside hers.")
 elif get_var("back_row"): lines.append("Two seats in the back row are reserved under Elin’s surname. She says the smaller one is yours.")
 return "\n\n".join(lines)

func outcome()->String:
 var result:=PackedStringArray()
 for paragraph in [national_result(),foreign_result(),constitutional_result()]:
  if paragraph!="": result.append(paragraph)
 if get_var("trustee_named"):
  var finding:="Mira Senn’s company cancelled the duplicate freight charge. "
  finding+="The independent auditor now checks every family contract." if get_var("auditor") else "Tomas sends you the carrier list every month."
  if get_var("witness"): finding+=" Elin’s testimony secured a separate release procedure for urgent deliveries."
  if get_var("register"): finding+=" The committee published the three invoices with the correction."
  if get_var("trace"): finding+=" Dispatch now records a single delivery number from depot to ward."
  if get_var("ward_manager"): finding+=" Leda and the port manager agree on a weekend call list."
  if get_var("district_review"): finding+=" The districts publish a shared list of emergency contacts."
  result.append(finding)
 if get_var("bus_evidence"): result.append("The transport committee publishes the missed connections. Marek’s daughter recognises the bus stop in the photograph.")
 if get_var("bus_trial"): result.append("Venn keeps a late appointment slot for patients from Keld. Leda sends you the new timetable with the last bus circled.")
 return "\n\n".join(result)

func constitutional_result()->String:
 if coup(): return "After Tal loses the vote, General Varo bars the Speaker from the chamber and suspends the Charter. Tomas gets the signed result to Elin before the guard seals the building. Your reign ends in a military coup."
 if votes()<106: return "Confidence lost. Tal resigns and the Speaker begins coalition talks."
 if national_result()!="" or get_var("Passage"): return "Tal retains the confidence of the Assembly."
 if get_var("Grid") and abs(get_var("River")-get_var("Lantern"))<=1: return "The settlement holds. The ward has permanent power and both councils sign the winter accord."
 return "A narrow settlement. Tal survives the vote. "+("The grid is secured, but the faith councils remain divided." if get_var("Grid") else "Venn enters winter without a permanent connection.")

func save_game(path:String=SLOT)->bool:
 var file:=FileAccess.open(path+".tmp",FileAccess.WRITE)
 if not file: return false
 file.store_string(JSON.stringify(s))
 file.close()
 if read_save(path+".tmp").is_empty(): return false
 if path.ends_with(".auto"):
  # Preserve the live file until the verified replacement is ready.
  if not read_save(path).is_empty():
   if not backup(path+".1",path+".2") or not backup(path,path+".1"): return false
 return DirAccess.rename_absolute(ProjectSettings.globalize_path(path+".tmp"),ProjectSettings.globalize_path(path))==OK

func backup(source:String,dest:String)->bool:
 if read_save(source).is_empty(): return true
 var target:=ProjectSettings.globalize_path(dest)
 if DirAccess.copy_absolute(ProjectSettings.globalize_path(source),target+".part")!=OK: return false
 return DirAccess.rename_absolute(target+".part",target)==OK

func news_for_year(year:int)->Array[Array]:
 var entries:Array[Array]=[]
 var pattern:=RegEx.new()
 pattern.compile("^([A-Za-z]+) +[·/] +%d +(.+)"%year)
 for item in s.news:
  var found:=pattern.search(item)
  if found: entries.append([found.get_string(1),found.get_string(2)])
 return entries

func read_save(path:String)->Dictionary:
 if not FileAccess.file_exists(path): return {}
 var v=JSON.parse_string(FileAccess.get_file_as_string(path))
 if not v is Dictionary or v.get("schema")!=2050 or not v.get("king") is String or not v.get("debug") is bool: return {}
 for k in ["flags","signed","opinions","pools"]:
  if not v.get(k) is Dictionary: return {}
 for k in ["news","ledger"]:
  if not v.get(k) is Array: return {}
 if not v.get("turn") is float or v.turn!=floor(v.turn) or v.turn<1 or v.turn>5 or v.ledger.size()!=v.turn-1: return {}
 v.calibration=v.get("calibration","022" if v.has("econ") else "023")
 if not v.calibration in ["022","023","029","030","031","032"]: return {}
 var archived:bool=v.calibration=="022"
 var tables:Dictionary=old_rules if archived else current_rules
 var engine:RefCounted=current
 if v.calibration=="031": engine=legacy31
 if v.calibration=="032" or v.has("risk") or v.has("deals") or v.has("identity"):
  if v.calibration!="032" and v.get("deals",{})!={}: return {}
  if not v.get("risk") is float or v.risk!=floor(v.risk) or v.risk<1 or v.risk>2147483646: return {}
  if not v.get("identity") in [0.0,1.0,2.0] or not v.get("deals") is Dictionary: return {}
  v.risk=int(v.risk)
  v.identity=int(v.identity)
  var taken_quarters:Array[int]=[]
  for id in v.deals:
   if not tables.has(id) or tables[id].size()!=12 or not v.signed.has(id) or v.signed[id]!=v.deals[id] or not v.deals[id] in [1.0,2.0,3.0] or int(v.deals[id]) in taken_quarters: return {}
   v.deals[id]=int(v.deals[id])
   taken_quarters.append(v.deals[id])
 if archived: engine=prior
 if v.calibration=="030":
  engine=prior30
  tables=rules30
 if v.calibration=="029":
  engine=original
  tables=original_rules
 if v.calibration=="023":
  engine=previous
  tables=previous_rules
 if (v.get("politics",1)!=1 and v.get("politics",1)!=2) or not v.get("old_final",false) is bool: return {}
 if v.turn==5 and v.get("politics",1)==1: v.old_final=true
 v.politics=2
 v.schema=2050
 v.turn=int(v.turn)
 if not v.has("months"):
  v.months=[]
  v.offset=(v.turn-1)*3
  v.pending=""
  v.pools.Energy=4.0
 if not v.months is Array or not v.get("pending") in ["","february","august"]: return {}
 if not (v.get("offset") is float or v.get("offset") is int) or v.offset!=floor(v.offset) or v.offset<0 or v.offset>12 or int(v.offset)%3!=0: return {}
 v.offset=int(v.offset)
 if v.pending!="" and not ((v.pending=="february" and v.turn==1) or (v.pending=="august" and v.turn==3)): return {}
 if v.months.size()+v.offset!=(v.turn-1)*3+int(v.pending!=""): return {}
 for k in v.flags:
  if not v.flags[k] is bool: return {}
 for visit in VISITS:
  var chosen:=0
  for flag in visit.slice(1):
   if v.flags.get(flag,false): chosen+=1
  if chosen>1: return {}
 if v.flags.get("safe_return",false) and not (v.flags.get("standstill",false) and v.flags.get("crew_line",false)): return {}
 for k in ["opinions","pools"]:
  for key in s[k]:
   if not v[k].get(key) is float or v[k][key]!=floor(v[k][key]): return {}
   v[k][key]=int(v[k][key])
 for k in v.signed:
  if not tables.has(k) or not v.signed[k] is float or v.signed[k]<1 or v.signed[k]>mini(v.turn,tables[k][7]) or v.signed[k]!=floor(v.signed[k]): return {}
  v.signed[k]=int(v.signed[k])
 if v.signed.has("Trust") and v.signed.has("Rent"): return {}
 for id in ["Trust","Rent"]:
  if v.signed.has(id) and (v.signed[id]!=4 or not v.flags.get("lease_heard",false)): return {}
 if v.flags.get("air_drop",false) and (v.turn<4 or not v.signed.has("Strip") or not v.signed.has("Radar") or v.flags.get("lit_port",false)): return {}
 if v.flags.get("evac",false) and (v.turn<4 or not v.signed.has("Reserve") or v.flags.get("lit_port",false) or v.flags.get("air_drop",false)): return {}
 if v.calibration in ["031","032"]:
  var changed:Dictionary={}
  for k in v.signed:
   if k not in current.laws: continue
   var stamp:String=briefs[k][0]+str(v.signed[k])
   if stamp in changed: return {}
   changed[stamp]=true
  if v.flags.get("mandate_earned",false) and (not v.flags.get("command",false) or v.turn<3 or not v.signed.has("Port")): return {}
  for pair in [["bus_swap","bus_local"],["bus_evidence","bus_trial"],["sale_hearing","buy_hearing"],["summit_public","summit_crew"],["campus_walk","campus_floor"],["review_public","review_local"]]:
   if v.flags.get(pair[0],false) and v.flags.get(pair[1],false): return {}
 if v.flags.get("bus_evidence",false) or v.flags.get("bus_trial",false):
  if v.turn<4 or not (v.flags.get("bus_swap",false) or v.flags.get("bus_local",false)): return {}
 if v.calibration in ["030","031","032"]:
  for group in [["school_visit","quiet_day"],["shared_call","shared_note"],["joint_route","estate_bus","quay_bus"]]:
   var taken:=0
   for key in group: taken+=int(v.flags.get(key,false))
   if taken>1: return {}
  if v.signed.get("Observers",2)<2: return {}
  if v.flags.get("battery_used",false) and (not v.signed.has("Battery") or not v.flags.get("lit_port",false) or v.turn<4): return {}
  if v.signed.has("Corridor"):
   var safe:bool=v.flags.get("safe_return",false)
   var joint:bool=v.flags.get("accord",false)
   var rep:=int(v.flags.get("summit_crew",false))+int(v.flags.get("crew_line",false))+int(v.flags.get("mera",false))+int(joint)+int(safe)+int(v.signed.has("Observers"))-int(v.signed.has("Drives"))
   if v.signed.Corridor!=3 or not (safe or joint) or rep<2 or v.signed.has("Passage"): return {}
 if v.signed.has("Lab") and (not v.signed.has("University") or v.signed.Lab<v.signed.University+tables.University[6]): return {}
 if v.signed.has("Stores") and (not v.signed.has("Passage") or v.signed.Stores!=4): return {}
 if v.signed.has("Passage") and (v.signed.Passage!=3 or not v.flags.get("war_motion",false) or v.flags.get("accord",false) or v.flags.get("standstill",false)): return {}
 if v.signed.has("Extension") and (not v.signed.has("Grid") or v.signed.Extension<v.signed.Grid+2): return {}
 for item in v.news:
  if not item is String: return {}
 var cash:=2800000
 for row in v.ledger:
  if not row is Array or row.size()!=4: return {}
  for a in row:
   if not a is float: return {}
  if row[0]!=cash: return {}
  for i in 4: row[i]=int(row[i])
  cash=int(row[3])
 if v.pools.Energy<0 or v.pools.Energy>8 or v.pools.Authority<0 or v.pools.Authority>authority_cap(v): return {}
 var running:int=2800000 if v.offset==0 else v.ledger[floori(float(v.offset)/3.0)-1][3]
 for i in v.months.size():
  var row=v.months[i]
  if not row is Array or row.size()!=7: return {}
  for j in 7:
   if not row[j] is float or row[j]!=floor(row[j]): return {}
   row[j]=int(row[j])
  var m:int=i+v.offset+1
  if row[0]!=m or row[2]!=running-row[1] or row[6]!=clampi(row[3]+row[4]-row[5],0,8): return {}
  if m%3==0:
   if row[2]!=v.ledger[floori(float(m)/3.0)-1][3]: return {}

  running=row[2]
 if v.pools.Cash!=running: return {}
 var first:int=v.turn+int(v.pending!="")
 if v.has("econ"):
  if not v.econ is Dictionary or not v.econ.get("first") is float: return {}
  first=int(v.econ.first)
  if first<1 or first>v.turn+int(v.pending!="") or (first-1)*3<v.offset: return {}
 var econ:Dictionary=engine.initial(first)
 if first>3 and not v.signed.has("Bond"): econ.domestic-=600000
 for i in v.ledger.size():
  var entry:Array=v.ledger[i]
  if i+1<first and entry[3]!=entry[0]-150000-entry[1]-entry[2]: return {}
 for row in v.months:
  var m:int=row[0]
  var q:=ceili(m/3.0)
  if q<first:
   if m%3!=0 and row[1]!=50000: return {}
   continue
  engine.month(econ,v.signed,m,maxi(0,row[5]-row[4]-row[3]),row[5])
  var budget:=Legacy.budget(econ,v.signed,q) if archived else Economy.budget(econ,v.signed,q)
  var expected:int=-(Legacy.installment(budget.net,m) if archived else Economy.installment(budget.net,m))
  if m%3==0:
   var entry:Array=v.ledger[q-1]
   var fees:=grant(v,q)
   for k in v.signed:
    var r:Array=tables[k]
    if Economy.active(v.signed,k,q,int(r[6]) if r[6] else 99): fees+=int(r[4])*1000
   var due:=600000 if q==3 and not Economy.active(v.signed,"Bond",q) else 0
   if fees!=entry[1] or due!=entry[2]: return {}
   expected+=fees+due-budget.issue
   if v.calibration in ["031","032"]: expected-=current.transfer(v.signed,q)
   var report:Dictionary=engine.settle(econ,v.signed,q,due,fees)
   if entry[3]-entry[0]!=report.cash_change: return {}
  if row[1]!=expected: return {}
 if v.has("econ") and v.econ!=JSON.parse_string(JSON.stringify(econ)): return {}
 v.econ=econ
 return v

## Conditional projection. Never invent future audiences or emergency draws.
func winter_plan(extra:String="")->Dictionary:
 if s.calibration not in ["029","030","031","032"] or s.pending!="" or s.turn>4: return {}
 var copy=get_script().new()
 copy.s=s.duplicate(true)
 if extra!="" and not copy.trigger_decree(extra): return {}
 while copy.s.turn<=4:
  if not copy.close_turn(copy.s.turn): return {}
 var cuts:=PackedStringArray()
 for month in copy.s.months.slice(s.months.size()):
  if month[3]+month[4]<month[5]: cuts.append(MONTHS[month[0]-1])
 return {"votes":copy.votes(),"cash":copy.get_var("Cash"),"report":copy.s.econ.reports.back(),"cuts":cuts}
