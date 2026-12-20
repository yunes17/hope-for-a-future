extends Control
var districts=[
 [Vector2(20,210),Vector2(102,102),Vector2(204,85),Vector2(260,30),Vector2(365,67),Vector2(328,220),Vector2(176,286),Vector2(48,270)],
 [Vector2(365,67),Vector2(455,47),Vector2(593,99),Vector2(665,197),Vector2(581,260),Vector2(480,239),Vector2(328,220)],
 [Vector2(48,270),Vector2(176,286),Vector2(328,220),Vector2(368,350),Vector2(308,421),Vector2(206,406),Vector2(156,453),Vector2(76,389)],
 [Vector2(328,220),Vector2(480,239),Vector2(581,260),Vector2(625,361),Vector2(556,401),Vector2(499,462),Vector2(393,423),Vector2(368,350)]]
func _draw():
 draw_rect(Rect2(0,0,705,500),Color("102a3b"))
 for i in 16:
  draw_line(Vector2(i*48,0),Vector2(i*48,500),Color("193648"))
 for i in 11:
  draw_line(Vector2(0,i*48),Vector2(705,i*48),Color("193648"))
 for i in 4:
  var p=PackedVector2Array(districts[i])
  draw_colored_polygon(p,Color(["345953","435952","34505b","43546a"][i]))
  p.append(p[0])
  draw_polyline(p,Color("acb69c"),2,true)
 draw_polyline(PackedVector2Array([Vector2(258,40),Vector2(265,112),Vector2(353,194),Vector2(345,277),Vector2(384,339),Vector2(346,387)]),Color("77b1bd"),5,true)
 draw_string(ThemeDB.fallback_font,Vector2(22,482),"G U L F    O F    A V E N",HORIZONTAL_ALIGNMENT_LEFT,-1,15,Color("95b8c8"))
