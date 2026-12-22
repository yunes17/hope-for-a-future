extends SceneTree
var ui:Control
var failures:=0
var count:=0
func _initialize()->void:
 call_deferred("go")
func bounds(key:String)->void:
 for i in 4: await process_frame
 for n in ui.find_children("*","Control",true,false):
  if not n.is_visible_in_tree(): continue
  if n is ScrollContainer and n.get_parent()==ui:
   if n.position.y+n.size.y>820 or n.position.x+n.size.x>1360: print("outside ",key,n.position,n.size);failures+=1
   if n.get_h_scroll_bar().max_value>n.size.x+1: print("wide ",key,n.size,n.get_h_scroll_bar().max_value);failures+=1
  if n is Button:
   count+=1
   if n.size.y<48 or n.size.x<n.get_minimum_size().x or n.global_position.x+n.size.x>1361: print("button ",key,n.text,n.size,n.get_minimum_size());failures+=1
   if n.get_parent()==ui and n.position.y+n.size.y>820: print("bottom ",key,n.text);failures+=1
func go()->void:
 ui=load("res://main.tscn").instantiate()
 root.add_child(ui)
 ui.start()
 for action in [ui.board,ui.council,ui.briefing,ui.review2050,ui.gazette]:
  action.call()
  await bounds(action.get_method())
 for person in ui.realm.cabinet:
  ui.cabinet_view(person)
  await bounds(person)
 for town in ui.realm.districts:
  ui.district(town)
  await bounds(town)
  for tab in ["Residents","Industry","Laws & orders"]:
   ui.district(town,tab)
   await bounds(town+tab)
 ui.statutes()
 await bounds("law register")
 ui.dossier("Buy",true)
 await bounds("ownership")
 ui.works_view()
 await bounds("works")
 ui.dossier("University",true)
 await bounds("terms")
 for k in ["Battery","Drives"]:
  ui.dossier(k,true)
  await bounds(k)
 ui.realm.close_turn(1)
 ui.begin("kitchen_table")
 await bounds("kitchen_table")
 ui.dossier("Observers",true)
 await bounds("inspectors")
 ui.realm.set_flag("mera",true)
 ui.realm.close_turn(2)
 ui.realm.set_flag("accord",true)
 ui.dossier("Corridor",true)
 await bounds("corridor")
 ui.begin("heat_network")
 await bounds("heat_network")
 ui.realm.close_turn(3)
 ui.begin("sunday_home")
 await bounds("sunday_home")
 ui.start()
 ui.begin("carbon")
 await bounds("carbon")
 print(count," buttons, ",failures," bounds failures")
 quit(failures)
