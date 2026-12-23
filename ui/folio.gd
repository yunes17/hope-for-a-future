extends Control
## Measure at actual column width before grouping complete rows into pages.
var rows:=VBoxContainer.new()
var sheets:Array[Array]=[]
var index:=0
var previous:Button
var forward:Button
var counter:Label
var settled:=false
var bottom_replies:=false

func _ready()->void:
 clip_contents=true
 rows.add_theme_constant_override("separation",10)
 add_child(rows)
 rows.set_anchors_preset(Control.PRESET_TOP_WIDE)
 paginate()

func paginate()->void:
 for frame in 3:
  await get_tree().process_frame
  if not is_inside_tree(): return
 if rows.get_combined_minimum_size().y<=size.y:
  if bottom_replies: rows.size.y=size.y
  settled=true
  return
 var limit:=size.y-62
 # Unwrap a long dossier into independent paragraphs.
 for child in rows.get_children():
  if child is PanelContainer and child.size.y>limit and child.get_child(0) is VBoxContainer:
   var offset:int=child.get_index()
   for part in child.get_child(0).get_children():
    part.reparent(rows,false)
    rows.move_child(part,offset)
    offset+=1
   rows.remove_child(child)
   child.queue_free()
 var used:=0.0
 sheets.append([])
 for item in rows.get_children():
  var height:float=ceilf(item.size.y)
  if used>0 and used+height>limit:
   sheets.append([])
   used=0
  sheets.back().append(item)
  used+=height+10
 # Move the question with its answers, even when the preceding card is full.
 if bottom_replies and sheets.size()>1:
  var tail:Array=sheets.back()
  var prior:Array=sheets[-2]
  var remaining:float=limit-used
  while prior.size()>1:
   var candidate:Control=prior.back()
   var needed:=ceilf(candidate.size.y)+10
   if needed>remaining or (tail.size()>1 and prior.size()<=3): break
   tail.push_front(prior.pop_back())
   remaining-=needed
 previous=Button.new()
 forward=Button.new()
 counter=Label.new()
 var nav:=HBoxContainer.new()
 add_child(nav)
 nav.position=Vector2(0,size.y-50)
 nav.size=Vector2(size.x,50)
 for widget in [previous,counter,forward]:
  nav.add_child(widget)
  widget.size_flags_horizontal=SIZE_EXPAND_FILL
 counter.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 previous.text="←"
 previous.tooltip_text="Previous card"
 forward.text="→"
 forward.tooltip_text="Next card"
 previous.accessibility_name=previous.tooltip_text
 forward.accessibility_name=forward.tooltip_text
 previous.pressed.connect(func(): show_sheet(index-1))
 forward.pressed.connect(func(): show_sheet(index+1))
 show_sheet(0)
 settled=true

func show_sheet(number:int)->void:
 var last:=index
 index=clampi(number,0,sheets.size()-1)
 for child in rows.get_children(): child.visible=child in sheets[index]
 counter.text="   ".join(PackedStringArray(range(sheets.size()).map(func(n):return "◆" if n==index else "◇"))) if sheets.size()<=8 else "More"
 counter.add_theme_color_override("font_color",Color("e8c587"))
 rows.size.y=size.y-62 if bottom_replies else 0.0
 if settled and is_visible_in_tree():
  var motion:=create_tween()
  motion.tween_property(rows,"position:x",0.0,0.16).from(-22.0 if number<last else 22.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
 previous.disabled=index==0
 forward.disabled=index==sheets.size()-1

var backdrop:Panel
var heading_box:Control

func fit_dialogue(panel:Panel,heading:Control)->void:
 backdrop=panel
 heading_box=heading
 while is_inside_tree() and not settled:
  await get_tree().process_frame
  if not is_inside_tree(): return
 resize_dialogue()

func resize_dialogue()->void:
 if not is_instance_valid(backdrop): return
 var height:=548.0 if not sheets.is_empty() else clampf(rows.get_combined_minimum_size().y+20,210,548)
 position.y=783-height
 size.y=height
 rows.size.y=height if sheets.is_empty() else height-62
 backdrop.position.y=position.y-70
 backdrop.size.y=height+89
 heading_box.position.y=position.y-57
