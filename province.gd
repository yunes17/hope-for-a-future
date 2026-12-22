extends Control
signal chosen(town:String)
const PAPER=preload("res://assets/atlas.png")
const TITLE=preload("res://assets/title.ttf")
const BODY=preload("res://assets/body.ttf")
const INK=Color("102539")
const IVORY=Color("fff2ce")
const GOLD=Color("ecc47d")
const NAMES={"Daran":Vector2(162,161),"Venn":Vector2(409,173),"Cavo":Vector2(231,333),"Lyr":Vector2(450,334)}
const TOWNS={"Aster":Vector2(108,112),"Keld":Vector2(230,103),"Tor":Vector2(126,218),"Senna":Vector2(409,100),"Rusk":Vector2(523,201),"Lume":Vector2(374,233),"Isel":Vector2(143,321),"Marel":Vector2(408,398)}
const EDGE=[Vector2(24,128),Vector2(107,39),Vector2(168,32),Vector2(151,67),Vector2(249,21),Vector2(345,20),Vector2(403,53),Vector2(556,44),Vector2(464,125),Vector2(592,194),Vector2(560,200),Vector2(495,252),Vector2(597,295),Vector2(580,364),Vector2(473,403),Vector2(365,448),Vector2(235,480),Vector2(146,408),Vector2(175,360),Vector2(102,347),Vector2(77,374),Vector2(90,320),Vector2(158,288),Vector2(106,254),Vector2(55,300),Vector2(24,238),Vector2(96,130)]
var coast:=PackedVector2Array(EDGE)
var focused:="Venn"
var hover:=""
var lit:=false
var released:=false
var sound:="Survey boats"
var hospital:="Backup power"

func configure(g)->void:
 released=g.get_var("Port")>0
 lit=g.get_var("Grid")>0 and g.s.turn>int(g.s.signed.Grid)
 if lit: hospital="Grid connected"
 elif g.get_var("Fuel") and g.s.turn==1: hospital="Winter fuel"
 elif g.get_var("Grid"): hospital="Work funded"
 if g.get_var("Passage"): sound="Patrols" if not g.get_var("truce") else "Truce"
 elif g.get_var("accord"): sound="Joint survey"
 elif g.get_var("safe_return"): sound="Safe return"
 elif g.get_var("standstill"): sound="Standstill"
 elif g.get_var("Observers"): sound="Observers"
 mouse_exited.connect(func():hover="";queue_redraw())
 queue_redraw()

func locate(point:Vector2)->String:
 var p:=point*Vector2(832,520)/size
 if p.distance_to(Vector2(224,404))<38: return "Cavo"
 if p.distance_to(Vector2(474,246))<40: return "Venn"
 if not Geometry2D.is_point_in_polygon(p,coast): return ""
 if p.y<259: return "Daran" if p.x<294 else "Venn"
 return "Cavo" if p.x<332 else "Lyr"

func _gui_input(event:InputEvent)->void:
 if event is InputEventMouseMotion:
  hover=locate(event.position)
  mouse_default_cursor_shape=CURSOR_POINTING_HAND if hover!="" else CURSOR_ARROW
  tooltip_text="Open "+hover+" district report" if hover!="" else ""
  queue_redraw()
 if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.pressed:
  var target:=locate(event.position)
  if target!="": chosen.emit(target)

func letter(text:String,p:Vector2,sz:int=17,water:bool=false,big:bool=false)->void:
 var font:Font=TITLE if big else BODY
 var at:=p-Vector2(font.get_string_size(text,HORIZONTAL_ALIGNMENT_LEFT,-1,sz).x*0.5,0)
 draw_string_outline(font,at,text,HORIZONTAL_ALIGNMENT_LEFT,-1,sz,4 if big else 3,INK if water else IVORY)
 draw_string(font,at,text,HORIZONTAL_ALIGNMENT_LEFT,-1,sz,IVORY if water else INK)

func _draw()->void:
 draw_set_transform(Vector2.ZERO,0,size/Vector2(832,520))
 draw_texture_rect(PAPER,Rect2(0,0,832,520),false)
 for pair in [[55,253,176,277],[176,277,307,254],[307,254,403,263],[403,263,540,278]]:
  draw_dashed_line(Vector2(pair[0],pair[1]),Vector2(pair[2],pair[3]),Color("553815"),1.5,5)
 for key in TOWNS:
  var pt:Vector2=TOWNS[key]
  draw_circle(pt,5,IVORY)
  draw_circle(pt,3,INK)
  letter(key,pt-Vector2(0,10))
 for key in NAMES:
  var pt:Vector2=NAMES[key]
  letter(key.to_upper(),pt,31,false,true)
  if key==focused or hover==key:
   draw_line(pt+Vector2(-46,9),pt+Vector2(46,9),IVORY,6)
   draw_line(pt+Vector2(-46,9),pt+Vector2(46,9),Color("00635b") if key==focused else INK,4)
 letter("M E R A",Vector2(65,416),18,true)
 letter("KARSIN",Vector2(763,165),25,false,true)
 letter("East Sound",Vector2(643,235),21,true,true)
 letter("Gulf of Aven",Vector2(187,497),20,true,true)
 for pt in [Vector2(474,236),Vector2(224,379)]:
  draw_circle(pt,21,INK)
  draw_circle(pt,21,GOLD,false,2,true)
 draw_rect(Rect2(463,228,22,20),IVORY)
 draw_rect(Rect2(472,229,4,10),INK)
 draw_rect(Rect2(469,232,10,4),INK)
 for x in [465,473,481]: draw_rect(Rect2(x,241,4,5),Color("ffb536") if lit else INK)
 letter(hospital,Vector2(474,276),16)
 if not released:
  for x in range(213,237,5): draw_rect(Rect2(x,372,3,14),GOLD)
  draw_line(Vector2(210,388),Vector2(238,388),IVORY,3)
 else:
  draw_polyline(PackedVector2Array([Vector2(213,378),Vector2(222,386),Vector2(235,370)]),GOLD,3)
 letter("Dispatched" if released else "On hold",Vector2(224,418),16)
 for i in (3 if sound=="Patrols" else (2 if sound=="Joint survey" else 1)):
  var pt:=Vector2(642+i*18,266+i*13)
  draw_line(pt,pt+Vector2(0,-13),IVORY,2)
  draw_colored_polygon(PackedVector2Array([pt+Vector2(-15,-4),pt+Vector2(16,-4),pt+Vector2(9,3),pt+Vector2(-10,3)]),GOLD)
 letter(sound,Vector2(646,323),16,true)
 draw_rect(Rect2(2,2,828,516),GOLD,false,2)
