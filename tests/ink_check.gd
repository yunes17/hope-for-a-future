extends SceneTree
var failures:=0
var checks:=0
func check(ok:bool,msg:String):
 checks+=1
 if not ok:
  failures+=1
  print("FAIL ",msg)
func _initialize():
 call_deferred("run")
func layout(ui):
 await process_frame
 await process_frame
 for n in ui.get_children():
  if n is Button:
   check(n.size.x>=n.get_minimum_size().x and n.size.y>=48 and n.position.y+n.size.y<=820 and n.position.x+n.size.x<=1360,"navigation "+n.text+str(n.size))
  if n is ScrollContainer:
   check(n.position.y+n.size.y<=820,"scroll bounds")
func run():
 var ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.save_path="user://crisis_test_%d.json"%OS.get_process_id()
 for friendly in [true,false]:
  ui.start()
  var g=ui.realm
  for i in range(7):
   await layout(ui)
   check(ui.ink.current_choices.size()>0,"opening choices")
   ui.choose(0 if friendly else (1 if i==2 else ui.ink.current_choices.size()-1))
  var field=ui.find_children("*","LineEdit",true,false)[0]
  field.text="Alex"
  for b in ui.find_children("*","Button",true,false):
   if b.text.begins_with("Sign and"): b.pressed.emit()
  check(g.s.king=="Alex","signature")
  ui.choose(0)
  ui.choose(0 if friendly else 1)
  check(ui.ink.current_choices.size()==1 and not ui.story_text.contains("Forty million"),"Tal before order")
  ui.choose(0)
  ui.choose(0 if friendly else 1)
  ui.finish_chapter()
  check(ui.board_open and g.get_var("Fuel")==int(friendly),"Ink decree")
  await layout(ui)
  for fn in [ui.council,ui.treasury_view,ui.economy_view,ui.accounts_view,ui.gazette,ui.inspect_state,ui.review2050,ui.board]:
   fn.call()
   await layout(ui)
  ui.glossary()
  await layout(ui)
  for k in g.rules:
   ui.dossier(k)
   await layout(ui)
  if friendly:
   for knot in ["quay","bedside"]:
    ui.begin(knot)
    check(ui.ink.current_choices.size()==2,"map audience")
    ui.choose(0)
    ui.finish_chapter()
   check(g.get_var("manifest")==1 and g.get_var("ward_call")==1,"pin conversations")
  check(not g.trigger_decree("Grid"),"grid needs release")
  if friendly:
   for k in ["Port","Audit","Bond","Grid"]:
    check(g.trigger_decree(k),"enact "+k+g.blocked(k))
    check(not g.trigger_decree(k),"block duplicate")
  for i in range(1,5):
   ui.board()
   ui.save2050()
   var old=JSON.stringify(g.s)
   ui.resume()
   check(old==JSON.stringify(g.s),"reload "+str(i))
   var expected=g.forecast().close
   ui.close2050(i)
   if i in [1,3]:
    check(g.s.pending!="","mid-quarter pause")
    ui.resume(ui.save_path+".auto")
    check(g.s.pending!="" and g.s.months.size()==i*3-2,"checkpoint")
    ui.choose(0 if friendly else (1 if i==2 else ui.ink.current_choices.size()-1))
    ui.finish_chapter()
   check(g.s.months.size()==i*3,"three monthly postings")
   check(g.s.pools.Cash==expected and not g.close_turn(i),"post once")
   if i<4:
    await layout(ui)
    if i==1: check(ui.ink.current_choices.size()==(3 if friendly else 2),"Elin branch")
    ui.choose(0 if friendly and i!=2 else ui.ink.current_choices.size()-1)
    ui.finish_chapter()
  print(g.outcome())
  if friendly: check(g.outcome().contains("settlement holds"),"settlement")
  else: check(g.outcome().contains("Confidence lost"),"constitutional defeat")
  check((g.votes()>=106)==friendly,"contrasting vote")
  ui.board()
  await layout(ui)
  ui.save2050()
  ui.resume()
  check(g.s.turn==5,"closed save")
  ui.accounts_view()
  await layout(ui)
  ui.economy_view()
  await layout(ui)
 DirAccess.remove_absolute(ProjectSettings.globalize_path(ui.save_path))
 DirAccess.remove_absolute(ProjectSettings.globalize_path(ui.save_path+".auto"))
 print("2050 checks ",checks," failures ",failures)
 quit(failures)
