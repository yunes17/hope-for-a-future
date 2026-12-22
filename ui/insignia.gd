extends Control
var kind:String
func _init(symbol:String)->void:
 kind=symbol
 mouse_filter=MOUSE_FILTER_IGNORE

func _draw()->void:
 var gold:=Color("e8c587")
 var mid:=size*0.5
 if kind=="seal":
  draw_circle(mid+Vector2(2,4),40,Color("48201455"))
  draw_circle(mid,40,Color("721629"))
  draw_circle(mid,36,Color("aa3540"),false,4,true)
  draw_circle(mid,31,Color("511222"),false,2,true)
 if kind in ["seal","crest"]:
  draw_polyline(PackedVector2Array([mid+Vector2(-18,-9),mid+Vector2(-10,-1),mid+Vector2(0,-15),mid+Vector2(10,-1),mid+Vector2(18,-9),mid+Vector2(13,8),mid+Vector2(-13,8),mid+Vector2(-18,-9)]),gold,2,true)
  draw_line(mid+Vector2(-13,13),mid+Vector2(13,13),gold,2)
 elif kind=="Menu":
  for y in [-7,0,7]: draw_line(mid+Vector2(-10,y),mid+Vector2(10,y),gold,2)
 elif kind=="Save":
  draw_rect(Rect2(mid-Vector2(10,10),Vector2(20,20)),gold,false,2)
  draw_rect(Rect2(mid-Vector2(5,10),Vector2(10,7)),gold)
  draw_rect(Rect2(mid+Vector2(-6,2),Vector2(12,8)),gold,false,2)
 else:
  for i in [-1,1]:
   draw_polyline(PackedVector2Array([mid+Vector2(0,10),mid+Vector2(11*i,7),mid+Vector2(11*i,-10),mid+Vector2(0,-7),mid+Vector2(0,10)]),gold,2,true)
