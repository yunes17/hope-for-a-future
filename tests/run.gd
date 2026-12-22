extends SceneTree
const Reign=preload("res://sim/reign.gd")
const Prologue=preload("res://sim/prologue.gd")
var failures=0
func press_text(ui, text: String) -> bool:
 for node in ui.find_children("*","Button",true,false):
  if node.text==text:
   node.pressed.emit()
   return true
 return false
func check(cond,msg):
 if not cond:
  failures+=1
  print("FAIL ",msg)

func _initialize():
 run.call_deferred()

func run():
 var ui=load("res://archive/2027/legacy.tscn").instantiate()
 root.add_child(ui)
 ui.slot="user://narrows_smoke_test_"+str(OS.get_process_id())+".json"
 ui.start()
 var g=ui.game
 check(ui.prologue.node_id=="arrival" and ui.name_input==null,"opening does not ask for name")
 check(press_text(ui,"Go inside"),"first action button")
 check(ui.prologue.node_id=="inheritance" and ui.name_input==null,"setting before identity")
 check(press_text(ui,"Follow the chamberlain"),"second action button")
 check(ui.prologue.node_id=="proclamation" and ui.name_input is LineEdit,"naming occurs in scene")
 ui.name_input.text="Jonathan"
 check(press_text(ui,"Confirm the proclamation"),"name confirmation button")
 check(ui.prologue.node_id=="chair","chair scene")
 check(press_text(ui,"“Ask Elin. She should have a say.”"),"choice bound to UI")
 check(ui.prologue.response.contains("ask her"),"immediate character response")
 check(press_text(ui,"←  Previous scene"),"reaction back button")
 check(ui.prologue.node_id=="chair" and ui.prologue.answers.chair==-1,"back undoes choice")
 check(press_text(ui,"“Leave it here tonight.”"),"revised choice")
 check(press_text(ui,"Continue"),"reaction continue")
 # Walk the short route; selected answers only, no questionnaire.
 var path={"kitchen":2,"family_intro":4,"family_return":1,"address":0}
 for step in range(40):
  if ui.prologue.complete(): break
  ui.story()
  await process_frame
  for sc in ui.get_children():
   if sc is ScrollContainer:
    check(sc.position.x+sc.size.x<=1361 and sc.position.y+sc.size.y<=821,"story viewport")
  var chosen=ui.prologue.current().choices[path.get(ui.prologue.node_id,0)]
  check(press_text(ui,chosen.text),"branch choice button")
  if not ui.prologue.complete() and not ui.prologue.response.is_empty():
   check(press_text(ui,"Continue"),"branch response button")
 check(g.state.king=="Jonathan" and g.answer("1")==-1 and g.answer("4")==-1,"identity and skipped memories")
 check(g.state.has("prologue") and ui.page=="Briefing","handover to desk")
 check(g.data.orders.size()==14,"data")
 # All scene views, including long option lists, must fit the configured viewport.
 var original=ui.prologue
 var route=Prologue.new()
 ui.prologue=route
 for step in range(40):
  if route.complete(): break
  ui.story()
  await process_frame
  await process_frame
  for sc in ui.get_children():
   if sc is ScrollContainer:
    check(sc.position.x+sc.size.x<=1361 and sc.position.y+sc.size.y<=821,"full story viewport "+route.node_id)
  route.choose(0,"Jonathan")
 check(route.complete(),"long UI route")
 ui.prologue=original
 ui.show_page("Briefing")
 for p in ["Briefing","Orders","Cabinet","Journal","Treasury","Archive","Review"]:
  ui.show_page(p)
  await process_frame
  await process_frame
  for sc in ui.get_children():
   if sc is ScrollContainer:
    check(sc.position.x+sc.size.x<=1361 and sc.position.y+sc.size.y<=821,"overflow "+p+str(sc.size))
 for k in g.data.orders:
  ui.select_order(k)
  await process_frame
  g.toggle(k)
  if k in Reign.OBJECTIONS:
   check(not g.resolve(),"missing consent")
   ui.consent(k)
  if k!="M01": check(g.preview().errors.is_empty(),"single "+k)
  g.toggle(k)
 for pair in [["I01","O01"],["M01"],["P01","P02"],["I01","G01","P01","H01"]]:
  g.state.plan=pair
  check(not g.resolve(),"conflict")
 g.state.plan=["I01","G01","P01"]
 check(g.save_game(ui.slot),"save")
 check(g.save_game(ui.slot),"overwrite")
 var restored=Reign.new()
 check(restored.restore(ui.slot),"restore")
 check(restored.resolve() and restored.state.cash==2079800,"reference")
 ui.commit()
 check(g.state.closed and not g.resolve(),"double")
 check(g.save_game(ui.slot) and restored.restore(ui.slot) and restored.state.closed,"load close")
 ui.load_slot()
 for p in ["Briefing","Treasury","Archive","Journal"]:
  ui.show_page(p)
  await process_frame
 for p in [[],["I01","E01","P01"]]:
  var sim=Reign.new()
  sim.state.plan=p
  check(sim.resolve() and sim.state.cash==(2389800 if p.is_empty() else 2799800),"fixture")
 DirAccess.remove_absolute(ProjectSettings.globalize_path(ui.slot))
 var model=Reign.new()
 var keys=model.data.orders.keys()
 var base=model.state.duplicate(true)
 var count=0
 for mask in range(16384):
  model.state=base.duplicate(true)
  for j in range(14):
   if mask & (1<<j):
    model.toggle(keys[j])
    if keys[j] in Reign.OBJECTIONS: model.state.consent.append(keys[j])
  var v=model.preview()
  var ok=model.resolve()
  check(ok==v.errors.is_empty(),"validation")
  if ok:
   count+=1
   check(model.state.months.size()==3 and model.state.journal.size()==model.state.plan.size(),"records")
   check(model.state.cash==2800000+5000000-4600000-810200-v.expense*1000+v.financing*1000,"ledger")
 print("Legal subsets: ",count)
 print("Failures: ",failures)
 quit(failures)
