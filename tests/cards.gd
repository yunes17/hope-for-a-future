extends SceneTree
const Folio=preload("res://ui/folio.gd")
var ui
var checks:=0
var failures:=0
func verify(ok:bool,what:String)->void:
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",what)

func _initialize()->void:
 call_deferred("run")

func button(caption:String)->Button:
 for b in ui.find_children("*","Button",true,false):
  if b.text==caption: return b
 return null

func fits(context:String)->void:
 for frame in 7: await process_frame
 for group in ui.get_children():
  if not group is Folio or not group.visible: continue
  var extent:float=group.size.y-(60 if group.sheets.size()>0 else 0)
  for index in maxi(1,group.sheets.size()):
   if not group.sheets.is_empty():
    group.show_sheet(index)
    verify(group.forward.text=="→" and group.previous.text=="←",context+" arrows")
   for tick in 2: await process_frame
   for item in group.rows.get_children():
    if item.visible: verify(item.position.y+item.size.y<=extent+1 and item.size.x<=group.size.x+1,context+" content "+str(item.position+item.size))
 for b in ui.find_children("*","Button",true,false):
  if b.is_visible_in_tree(): verify(b.global_position.y+b.size.y<=root.get_visible_rect().size.y+1,context+" bottom "+b.text)

func run()->void:
 verify(ProjectSettings.get_setting("display/window/size/mode")==3,"fullscreen")
 verify(ProjectSettings.get_setting("display/window/stretch/aspect")=="expand","expand")
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path="user://cards_%d.json"%OS.get_process_id()
 ui.start()
 await fits("kitchen")
 ui.choose(0)
 await fits("Elin")
 verify(ui.find_children("*","Label",true,false).any(func(n):return n.text=="Elin"),"speaker")
 for pic in ui.find_children("*","TextureRect",true,false): verify(pic.size.x<=80,"portrait width")
 ui.board()
 var g=ui.realm
 var initial:=JSON.stringify(g.s)
 for i in 4:
  ui.focus_district(1)
  await fits(ui.region)
  verify(button("Read the national briefing")==null and button("Speak with Prime Minister Tal")==null and button(ui.EVENTS.cabinet_law)==null,"map free of invitations")
 for i in 6:
  ui.briefing(i)
  await fits(ui.SUBJECTS[i])
  verify(button("←")!=null and button("→")!=null,"navigation")
 ui.signing("Fuel")
 await fits("signature")
 verify(initial==JSON.stringify(g.s),"views are pure")
 button("Return without signing").pressed.emit()
 verify(initial==JSON.stringify(g.s),"cancel")
 button("Review for signature").pressed.emit()
 button("Affix the royal seal").pressed.emit()
 verify(g.get_var("Fuel")==1 and g.get_var("Authority")==7,"sign once")
 for option in 2:
  ui.start()
  g=ui.realm
  verify(g.close_turn(1) and "last_bus" in g.occasions(),"spring invitation")
  ui.begin("spring")
  await fits("spring")
  button("Quarter letters").pressed.emit()
  await fits("letters")
  button("Back to conversation").pressed.emit()
  ui.begin("last_bus")
  await fits("bus")
  ui.choose(option)
  ui.finish_chapter()
  verify("last_bus" not in g.occasions(),"single visit")
  verify(g.close_turn(2) and "last_bus_return" not in g.occasions() and g.close_turn(3),"wait until October")
  verify("last_bus_return" in g.occasions(),"returned")
  ui.begin("last_bus_return")
  ui.resume(ui.save_path+".auto")
  verify(ui.story_text.contains("swap" if option==0 else "blood tests"),"remembered route")
  ui.choose(option)
  ui.finish_chapter()
  verify(g.close_turn(4) and g.outcome().contains("Marek" if option==0 else "timetable"),"December callback")
  ui.treasury_view()
  await fits("closing statement")
  ui.treasury_view(true)
  await fits("monthly record")
  for i in 6: ui.briefing(i)
 DirAccess.remove_absolute(ProjectSettings.globalize_path(ui.save_path+".auto"))
 print("Card checks ",checks," failures ",failures)
 quit(failures)
