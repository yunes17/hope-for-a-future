extends Control
## Draw a circular crop directly from the portrait sheet.
var portrait:AtlasTexture
func _init(image:AtlasTexture)->void:
 portrait=image
 custom_minimum_size=Vector2(44,44)
 size_flags_vertical=SIZE_SHRINK_BEGIN
 mouse_filter=MOUSE_FILTER_IGNORE

func _draw()->void:
 var points:=PackedVector2Array()
 var uv:=PackedVector2Array()
 var area:=portrait.region
 for step in 48:
  var unit:=Vector2.RIGHT.rotated(TAU*step/48.0)
  points.append(Vector2(22,22)+unit*20)
  uv.append((area.position+Vector2(area.size.x*0.5,area.size.y*0.37)+unit*area.size.x*0.47)/portrait.atlas.get_size())
 draw_colored_polygon(points,Color.WHITE,uv,portrait.atlas)
 draw_circle(Vector2(22,22),21,Color("d2b074"),false,1.5,true)
