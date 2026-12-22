extends Control
signal chosen(town:String)
var focused:="Venn"
const NAMES=["Daran","Venn","Cavo","Lyr"]
const FONT=preload("res://assets/body.ttf")
var districts=[
 [Vector2(20,210),Vector2(102,102),Vector2(204,85),Vector2(260,30),Vector2(365,67),Vector2(328,220),Vector2(176,286),Vector2(48,270)],
 [Vector2(365,67),Vector2(455,47),Vector2(593,99),Vector2(665,197),Vector2(581,260),Vector2(480,239),Vector2(328,220)],
 [Vector2(48,270),Vector2(176,286),Vector2(328,220),Vector2(368,350),Vector2(308,421),Vector2(206,406),Vector2(156,453),Vector2(76,389)],
 [Vector2(328,220),Vector2(480,239),Vector2(581,260),Vector2(625,361),Vector2(556,401),Vector2(499,462),Vector2(393,423),Vector2(368,350)]]
func _draw():
 draw_set_transform(Vector2.ZERO,0,Vector2(1.18,1.18))
 draw_rect(Rect2(0,0,705,500),Color("102a3b"))
 for i in 16:
  draw_line(Vector2(i*48,0),Vector2(i*48,500),Color("193648"))
 for i in 11:
  draw_line(Vector2(0,i*48),Vector2(705,i*48),Color("193648"))
 for i in 4:
  var p=PackedVector2Array(districts[i])
  draw_colored_polygon(p,Color(["345953","435952","34505b","43546a"][i]))
  p.append(p[0])
  draw_polyline(p,Color("f4cf84" if NAMES[i]==focused else "acb69c"),3.0 if NAMES[i]==focused else 1.5,true)
 draw_polyline(PackedVector2Array([Vector2(258,40),Vector2(265,112),Vector2(353,194),Vector2(345,277),Vector2(384,339),Vector2(346,387)]),Color("77b1bd"),5,true)
 draw_string(FONT,Vector2(22,482),"G U L F    O F    A V E N",HORIZONTAL_ALIGNMENT_LEFT,-1,15,Color("95b8c8"))
 for path in [[[117,134],[193,164],[286,118],[427,92],[517,163],[585,204]],[[193,164],[132,244],[180,316],[210,365],[397,386],[518,351],[517,163]]]:
  for i in range(1,path.size()):
   var a:=Vector2(path[i-1][0],path[i-1][1])
   var b:=Vector2(path[i][0],path[i][1])
   draw_dashed_line(a,b,Color("dbbd888c"),1.6,6)
 for place in [["Aster",117,134],["Keld",286,118],["Tor",132,244],["Senna",427,92],["Rusk",585,204],["Lume",427,195],["Isel",180,316],["Marel",397,386]]:
  var pt:=Vector2(place[1],place[2])
  draw_circle(pt,4,Color("f2d08e"))
  draw_string(FONT,pt+Vector2(8,-5),place[0],HORIZONTAL_ALIGNMENT_LEFT,-1,15,Color("fff1ce"))
 draw_string(FONT,Vector2(647,38),"N",HORIZONTAL_ALIGNMENT_LEFT,-1,18,Color("eed59d"))
 draw_colored_polygon(PackedVector2Array([Vector2(654,45),Vector2(643,87),Vector2(654,77),Vector2(665,87)]),Color("eed59d"))
 draw_string(FONT,Vector2(465,488),"E A S T    S O U N D",HORIZONTAL_ALIGNMENT_LEFT,-1,15,Color("95b8c8"))

func _gui_input(event:InputEvent)->void:
 if event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
  for i in 4:
   if Geometry2D.is_point_in_polygon(event.position/1.18,PackedVector2Array(districts[i])):
    chosen.emit(NAMES[i])
    return
