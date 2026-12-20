extends RefCounted
const SLOT="user://crown2050.json"
const SEASONS=["January","April","July","October","December"]
var headlines: Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/gazette.json"))
var rules: Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/council.json"))
var s: Dictionary={"schema":2050,"king":"Sam","turn":1,"flags":{},"opinions":{"River":0,"Lantern":0,"Tomas":0,"Elin":0,"Coast":0,"Inland":0,"Chamber":0},"pools":{"Authority":4,"Cash":2800000},"signed":{},"news":[],"ledger":[],"debug":false}

func get_var(key:String)->int:
 if key in s.signed: return 1
 return int(s.pools.get(key,s.opinions.get(key,s.flags.get(key,false))))

func set_flag(key:String,value:bool)->bool:
 if key in rules or key in s.pools or key in s.opinions: return false
 s.flags[key]=value
 return value

func shift(key:String,amount:int)->int:
 if key in s.opinions: s.opinions[key]=clampi(get_var(key)+amount,-10,10)
 return get_var(key)

func votes()->int:
 return 109+get_var("Chamber")-abs(get_var("Coast")-get_var("Inland"))-abs(get_var("River")-get_var("Lantern"))

func forecast(extra:String="")->Dictionary:
 var fees:=0
 for k in rules:
  if k!=extra and not s.signed.has(k): continue
  var r:Array=rules[k]
  if r[6]==0 or s.turn-int(s.signed.get(k,s.turn))<r[6]: fees+=int(r[4])*1000
 var due:=600000 if s.turn==3 and not s.signed.has("Bond") and extra!="Bond" else 0
 var net:=5000000-4600000-550000-fees-due
 return {"fees":fees,"due":due,"net":net,"close":get_var("Cash")+net}

func blocked(k:String)->String:
 if not rules.has(k) or s.turn>4: return "Session closed."
 var r:Array=rules[k]
 if k in s.signed: return "Already enacted."
 if s.turn>r[7]: return "The deadline has passed."
 if r.size()>10 and r[10]!="" and not s.signed.has(r[10]): return "First enact "+rules[r[10]][0]+"."
 if r.size()>11 and votes()<r[11]: return "Only %d of 106 votes secured. Publish the manifests or address regional grievances."%votes()
 if get_var("Authority")<r[5]: return "Insufficient authority. Recover two next quarter."
 if forecast(k).close<1500000: return "Would breach the 1,500M reserve. Seek refinancing or defer."
 return ""

func trigger_decree(k:String)->bool:
 if blocked(k)!="": return false
 var r:Array=rules[k]
 s.signed[k]=s.turn
 s.pools.Authority-=int(r[5])
 for key in r[8]: shift(key,int(r[8][key]))
 s.news.push_front(SEASONS[s.turn-1]+"   /   "+r[9])
 return true

func close_turn(expected:int)->bool:
 if expected!=s.turn or expected>4: return false
 var f:=forecast()
 s.ledger.append([s.pools.Cash,f.fees,f.due,f.close])
 s.pools.Cash=f.close
 if f.close<1500000:
  shift("Chamber",-3)
  s.news.push_front(headlines.breach)
 if s.turn==3: s.news.push_front(headlines.roll if get_var("Bond") else headlines.redeem)
 if s.turn==1 and not get_var("Fuel"):
  shift("Inland",-2)
  s.news.push_front(headlines.ward)
 if get_var("Grid") and s.turn==s.signed.Grid+1: s.news.push_front(headlines.repair)
 if s.turn==3: s.news.push_front(headlines.divide if abs(get_var("River")-get_var("Lantern"))>1 else headlines.united)
 s.turn+=1
 s.pools.Authority=mini(6,s.pools.Authority+2)
 return true

func outcome()->String:
 if votes()<106 and get_var("Tomas")>=4 and get_var("Elin")<0: return "Palace takeover. With Tal defeated, Tomas and the household seize the council chamber. Elin is refused entry. Your reign ends in a palace coup."
 if votes()<106: return "Confidence lost. Tal resigns and the Speaker begins coalition talks."
 if get_var("Grid") and abs(get_var("River")-get_var("Lantern"))<=1: return "The settlement holds. The ward has permanent power and both councils sign the winter accord."
 return "A narrow settlement. Tal survives the vote. "+("The grid is secured, but the faith councils remain divided." if get_var("Grid") else "Venn enters winter without a permanent connection.")

func save_game(path:String=SLOT)->bool:
 var file:=FileAccess.open(path+".tmp",FileAccess.WRITE)
 if not file: return false
 file.store_string(JSON.stringify(s))
 file.close()
 if read_save(path+".tmp").is_empty(): return false
 return DirAccess.rename_absolute(ProjectSettings.globalize_path(path+".tmp"),ProjectSettings.globalize_path(path))==OK

func read_save(path:String)->Dictionary:
 if not FileAccess.file_exists(path): return {}
 var v=JSON.parse_string(FileAccess.get_file_as_string(path))
 if not v is Dictionary or v.get("schema")!=2050 or not v.get("king") is String or not v.get("debug") is bool: return {}
 for k in ["flags","signed","opinions","pools"]:
  if not v.get(k) is Dictionary: return {}
 for k in ["news","ledger"]:
  if not v.get(k) is Array: return {}
 if not v.get("turn") is float or v.turn!=floor(v.turn) or v.turn<1 or v.turn>5 or v.ledger.size()!=v.turn-1: return {}
 v.schema=2050
 v.turn=int(v.turn)
 for k in v.flags:
  if not v.flags[k] is bool: return {}
 for k in ["opinions","pools"]:
  for key in s[k]:
   if not v[k].get(key) is float or v[k][key]!=floor(v[k][key]): return {}
   v[k][key]=int(v[k][key])
 for k in v.signed:
  if not rules.has(k) or not v.signed[k] is float or v.signed[k]<1 or v.signed[k]>v.turn or v.signed[k]!=floor(v.signed[k]): return {}
  v.signed[k]=int(v.signed[k])
 for item in v.news:
  if not item is String: return {}
 var cash:=2800000
 for row in v.ledger:
  if not row is Array or row.size()!=4: return {}
  for a in row:
   if not a is float: return {}
  if row[0]!=cash or row[3]!=cash-150000-row[1]-row[2]: return {}
  for i in 4: row[i]=int(row[i])
  cash=int(row[3])
 return v if v.pools.Cash==cash else {}
