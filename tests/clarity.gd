extends SceneTree
const Crown=preload("res://sim/crown.gd")
const Folio=preload("res://ui/folio.gd")
var failures:=0
var count:=0
var ui
var file:="user://clarity_%d.json"%OS.get_process_id()
var pages:=0

func _initialize()->void:
 call_deferred("run")

func check(ok:bool,reason:String)->void:
 count+=1
 if ok: return
 failures+=1
 if failures<25: print("FAIL ",reason)

func inspect(label:String)->void:
 for frame in 6: await process_frame
 for folio in ui.get_children():
  if not folio is Folio: continue
  check(folio.settled,label+" settled")
  for n in maxi(1,folio.sheets.size()):
   if not folio.sheets.is_empty(): folio.show_sheet(n)
   for frame in 2: await process_frame
   pages+=1
   for row in folio.rows.get_children():
    if not row.visible: continue
    var limit:float=folio.size.y-(60 if not folio.sheets.is_empty() else 0)
    check(row.position.y+row.size.y<=limit+1 and row.size.x<=folio.size.x+1,label+" "+str(row)+" "+str(row.position+row.size)+" exceeds "+str(folio.size))
 for node in ui.find_children("*","Control",true,false):
  if node is Button or node is Label: check(not node.text.contains("/"),label+" slash "+node.text)

func random_campaigns()->void:
 var rng:=RandomNumberGenerator.new()
 rng.seed=32915
 for trial in 40:
  var g=Crown.new()
  g.s.risk=trial+1
  for q in range(1,5):
   for step in rng.randi_range(0,4):
    var choices:Array[String]=[]
    for k in g.visible_orders():
     if k in g.s.signed: continue
     var why:String=g.blocked(k)
     if g.forecast(k).close>=g.forecast().close: check(not why.contains("deepen"),"reserve "+k)
     if why.is_empty(): choices.append(k)
    if choices.is_empty(): break
    var key:String=choices[rng.randi_range(0,choices.size()-1)]
    var before:=JSON.stringify(g.s)
    var estimate:=g.projection(key)
    check(JSON.stringify(g.s)==before,"preview purity")
    check(g.trigger_decree(key) and not g.trigger_decree(key),"single enactment "+key)
    check(g.projection()==estimate,"impact matches "+key)
   var close:int=g.forecast().close
   check(g.close_turn(q) and g.get_var("Cash")==close,"cash reconciliation")
   check(g.authority_cap()==g.get_var("Authority"),"refill")
   check(g.save_game(file) and g.read_save(file)==g.s,"reload trial %d Q%d"%[trial,q])
   var total:=0
   for town in g.districts: total+=g.profile(town).jobs
   check(total==g.s.econ.reports.back().jobs,"district jobs")

func run()->void:
 var old=Crown.new()
 var legacy:=old.read_save("res://tests/fixtures/old031.json")
 check(legacy.get("pending")=="august" and legacy.get("calibration")=="031","previous save")
 if not legacy.is_empty():
  old.s=legacy
  check(old.get_var("Cash")==2569945 and old.run_months(3,"august") and old.close_turn(4) and old.save_game(file),"031 continuation")
 for seed_value in range(1,13):
  var g=Crown.new()
  g.s.risk=seed_value
  g.shift("Chamber",-6)
  check(g.can_offer("Tools") and g.negotiate("Tools") and not g.negotiate("Tools"),"binding vote")
  check(g.division("Tools").total==110 and g.votes()==104,"vote isolation")
  check(g.save_game(file),"pact save")
  var loaded:=g.read_save(file)
  if not loaded.is_empty(): g.s=loaded
  check(g.close_turn(1) and g.grant(g.s,2)==(45000 if seed_value%3==1 else 20000),"delayed cost")
  check(g.close_turn(2) and g.save_game(file) and g.grant(g.s,3)==0,"pay once")
 var example=Crown.new()
 example.s.pools.Authority=0
 example.s.pools.Cash=1000000
 example.shift("Chamber",-10)
 var reasons:=example.blocked("Buy")
 check(reasons.contains("authority") and reasons.contains("votes") and reasons.contains("reserve"),"all blockers "+reasons)
 example.regional_response({"regional":{"Venn":[104,100],"Cavo":[105,100]}})
 check(example.get_var("Inland")==1 and example.get_var("Coast")==1 and example.get_var("Chamber")==-9,"regional response")
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path=file
 await inspect("menu")
 ui.start()
 await inspect("winter")
 for action in [ui.board,ui.briefing,ui.treasury_view,ui.gazette,ui.economy_view,ui.industry_view,ui.accounts_view,ui.review2050,ui.council,ui.works_view,ui.statutes]:
  action.call()
  await inspect(action.get_method())
 ui.works_view("New projects")
 await inspect("plans")
 for town in ui.realm.districts:
  for tab in ["Overview","Residents","Industry","Laws & orders"]:
   ui.district(town,tab)
   await inspect(town+tab)
 for k in ui.realm.visible_orders():
  ui.dossier(k,true)
  await inspect(k)
 ui.compare("Buy","")
 await inspect("compare")
 check(ui.realm.trigger_decree("Sell") and "Sell" not in ui.realm.docket("Assembly","Ownership"),"separate register")
 ui.statutes("In force")
 await inspect("enacted")
 for origin in ["engineer","accounts","depot"]:
  ui.start()
  ui.realm.set_flag(origin,true)
  for q in range(1,5):
   ui.begin("tal_check")
   check(ui.ink.current_choices.size()==(3 if q==1 else 2),"Tal "+origin+str(q))
   ui.resume(file+".auto")
   check(ui.chapter=="tal_check" and ui.realm.get_var("tal_q%d"%q)==1,"restart meeting")
   ui.choose(0)
   ui.finish_chapter()
   check(ui.realm.get_var("trace")==1,"trace "+origin)
   if q==4:
    ui.begin("autumn")
    await inspect("autumn")
    ui.choose(0)
    ui.finish_chapter()
    check(ui.realm.outcome().contains("Mira Senn"),"trustee")
   ui.realm.close_turn(q)
  ui.board()
  await inspect("finale")
 random_campaigns()
 for ext in ["",".auto",".tmp"]: DirAccess.remove_absolute(ProjectSettings.globalize_path(file+ext))
 print("Clarity checks ",count," pages ",pages," campaigns 40 failures ",failures)
 quit(failures)
