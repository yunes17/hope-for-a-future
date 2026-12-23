extends SceneTree
const Atlas=preload("res://province.gd")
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
  if b.is_visible_in_tree(): verify(b.global_position.y+b.size.y<=821,context+" bottom "+b.text)

func run()->void:
 verify(ProjectSettings.get_setting("display/window/size/mode")==3,"fullscreen")
 verify(ProjectSettings.get_setting("display/window/stretch/aspect")=="expand","expand")
 # A headless display can report a square root even with --resolution.
 # Exercise the centred stage at the real logical width of a 16:9 display.
 var stage_width:=roundi(820.0*1920.0/1080.0)
 var display:=Control.new()
 root.add_child(display)
 display.size=Vector2(stage_width,820)
 ui=load("res://main.tscn").instantiate()
 display.add_child(ui)
 ui.save_path="user://cards_%d.json"%OS.get_process_id()
 verify(ui.find_children("*","Label",true,false).any(func(n):return n.text=="Hope for a Future" and n.get_theme_font_size("font_size")==52),"title size")
 button("Begin a reign    →").pressed.emit()
 await fits("accession")
 button("Answer the switchboard").pressed.emit()
 await fits("call")
 button(ui.ink.current_choices[0].text).pressed.emit()
 await fits("ruling")
 button("Go down to the kitchen").pressed.emit()
 await fits("kitchen")
 verify(ui.size==Vector2(1360,820) and absf(ui.position.x-48.5)<1 and absf(ui.position.y)<1,"16:9 stage "+str(ui.position))
 var reply:Button=button(ui.ink.current_choices[1].text)
 verify(reply.global_position.y+reply.size.y-ui.global_position.y>=780,"bottom replies")
 ui.choose(0)
 await fits("Elin")
 verify(ui.ambience.stream==null,"quiet after recording")
 verify(button(ui.ink.current_choices[0].text).alignment==HORIZONTAL_ALIGNMENT_LEFT,"reply alignment")
 verify(ui.find_children("*","Label",true,false).any(func(n):return n.text=="Elin"),"speaker")
 for pic in ui.find_children("*","TextureRect",true,false): verify(pic.size.x<=80,"portrait width")
 ui.board()
 var g=ui.realm
 var initial:=JSON.stringify(g.s)
 var atlas=ui.get_children().filter(func(n):return n is Atlas)[0]
 for town in atlas.NAMES: verify(atlas.locate(atlas.NAMES[town])==town,town+" map target")
 for town in g.districts:
  for area in g.districts[town].areas:
   if area in atlas.TOWNS: verify(atlas.locate(atlas.TOWNS[area])==town,area+" map target")
 verify(atlas.locate(Vector2(643,266))=="" and not atlas.lit and not atlas.released,"atlas opening")
 var model=ui.Crown.new()
 verify(model.trigger_decree("Port") and model.trigger_decree("Grid"),"order grid")
 var stage=ui.Map.new()
 stage.configure(model)
 verify(stage.released and not stage.lit,"freight first")
 stage.free()
 verify(model.close_turn(1),"commission")
 stage=ui.Map.new()
 stage.configure(model)
 verify(stage.lit,"hospital after commissioning")
 stage.free()
 verify(ui.find_children("*","Label",true,false).any(func(n):return "109 votes, 106 to pass" in n.text and "2,800M" in n.text),"majority and grouped cash")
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
 button("Affix the royal seal").pressed.emit()
 verify(g.get_var("Fuel")==1 and g.get_var("Authority")==7,"sign once")
 await create_timer(1.1).timeout
 verify(ui.board_open,"stamp returns to map")
 for t in range(1,5):
  verify(g.close_turn(t),"close for letter")
  var before:=JSON.stringify(g.s)
  ui.turn_card(t)
  await fits("letter "+str(t))
  verify(before==JSON.stringify(g.s),"letter is read-only")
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
