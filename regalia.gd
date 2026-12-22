extends Control
## Vector brass inlay, drawn at logical resolution.
var emblem:=false
func _draw():
 var brass:=Color("d6ae6e")
 var dim:=Color("705c42")
 if emblem:
  draw_polyline(PackedVector2Array([Vector2(7,13),Vector2(14,35),Vector2(50,35),Vector2(57,13),Vector2(41,24),Vector2(32,6),Vector2(23,24),Vector2(7,13)]),brass,2,true)
  draw_line(Vector2(15,40),Vector2(49,40),brass,2)
  for pt in [Vector2(7,12),Vector2(32,5),Vector2(57,12),Vector2(32,27)]: draw_circle(pt,3,brass)
  return
 for y in [89,734]:
  draw_line(Vector2(38,y),Vector2(1320,y),dim,1)
  for x in [38,680,1320]:
   draw_colored_polygon(PackedVector2Array([Vector2(x-6,y),Vector2(x,y-4),Vector2(x+6,y),Vector2(x,y+4)]),brass)
