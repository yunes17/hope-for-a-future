extends Control
const BODY=preload("res://assets/body.ttf")
const TITLE=preload("res://assets/title.ttf")
const ART=preload("res://assets/palace.png")
const BG="0b1424"
const PANEL="16283e"
const GOLD="e8c587"
const WHITE="f8f3e7"
const MUTED="abc1cf"
const GREEN="92d7bf"
var slot:="user://reign01.json"
var notice:=""
var ambience:=AudioStreamPlayer.new()
const Mark=preload("res://ui/insignia.gd")
const KITCHEN=preload("res://assets/kitchen.png")
const SOUNDS={"harbour":preload("res://assets/harbour.wav"),"kettle":preload("res://assets/kettle.wav"),"assembly":preload("res://assets/assembly.wav")}
var muted:=false
var reading_size:=18
var content
var last_art:TextureRect

func menu()->void:
 pass

func clean(value:String)->String:
 return value.replace(" / ","  ·  ").replace("/"," of ").replace("appropriations","approved funds").replace("appropriation","funding").replace("debt service","debt payments").replace("liquidity","cash").replace("coupon","interest payment").replace("jurisdiction","area").replace("ratify","approve")

func _ready():
 theme=Theme.new()
 theme.default_font=BODY
 theme.default_font_size=18
 theme.set_color("font_color","TooltipLabel",Color("fff6df"))
 theme.set_font("font","TooltipLabel",BODY)
 theme.set_font_size("font_size","TooltipLabel",18)
 var tip:StyleBoxFlat=style("081627",12)
 tip.border_color=Color(GOLD)
 theme.set_stylebox("panel","TooltipPanel",tip)
 theme.set_stylebox("normal","Button",style(PANEL,9))
 theme.set_stylebox("hover","Button",style("2c475c",9))
 theme.set_color("font_color","Button",Color(GOLD))
 add_child(ambience)
 ambience.volume_db=-13
 ambience.finished.connect(func():
  if not muted and ambience.stream: ambience.play())
 menu()

func style(color,pad=14):
 var s=StyleBoxFlat.new()
 s.bg_color=Color(color)
 s.set_corner_radius_all(3)
 if pad>0:
  s.set_border_width_all(1)
  s.border_color=Color("95774d" if color==GOLD else "46516a")
  if pad==18:
   s.border_width_left=3
   s.border_color=Color("8a734f")
 s.set_content_margin_all(pad)
 return s

func place(n,x,y,w,h):
 add_child(n)
 n.position=Vector2(x,y)
 n.size=Vector2(w,h)
 return n

func clear():
 for n in get_children():
  if n==ambience: continue
  remove_child(n)
  n.queue_free()
 var bg=ColorRect.new()
 bg.color=Color(BG)
 place(bg,-4096,-4096,9552,9012)
 bg.mouse_filter=Control.MOUSE_FILTER_IGNORE

func column(x,y,w,h):
 var folio=preload("res://ui/folio.gd").new()
 place(folio,x,y,w,h)
 return folio.rows

func line(parent,s,sz=19,c=WHITE,serif=false):
 var n=Label.new()
 n.text=clean(s)
 n.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 n.add_theme_color_override("font_color",Color(c))
 n.add_theme_font_size_override("font_size",sz if sz>=40 else (28 if sz>=23 else reading_size))
 if serif and sz>=23: n.add_theme_font_override("font",TITLE)
 parent.add_child(n)
 return n

func card(parent):
 var panel=PanelContainer.new()
 panel.add_theme_stylebox_override("panel",style(PANEL,18))
 parent.add_child(panel)
 var v=VBoxContainer.new()
 v.add_theme_constant_override("separation",7)
 panel.add_child(v)
 return v

func btn(parent,s,fn,primary=false,selected=false):
 var n=Button.new()
 n.text=clean(s)
 n.accessibility_name=n.text
 n.tooltip_text=n.text
 n.alignment=HORIZONTAL_ALIGNMENT_CENTER
 n.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 n.custom_minimum_size.y=48
 n.add_theme_stylebox_override("normal",style(GOLD if primary else ("24524f" if selected else PANEL),9))
 n.add_theme_stylebox_override("hover",style("ffe0aa" if primary else "2c475c",9))
 n.add_theme_stylebox_override("pressed",style("33545d",9))
 n.add_theme_color_override("font_color",Color(BG if primary else WHITE))
 n.add_theme_color_override("font_hover_color",Color(BG if primary else GOLD))
 n.add_theme_color_override("font_focus_color",Color(BG if primary else WHITE))
 n.pressed.connect(fn)
 parent.add_child(n)
 return n

func art(x,w):
 var t=TextureRect.new()
 last_art=t
 t.texture=ART
 t.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
 t.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_COVERED
 place(t,x,0,w,820)
 var edge=ColorRect.new()
 edge.color=Color(GOLD)
 place(edge,x,0,2,820)

func money(n):
 var value:=absi(int(n))
 var parts:=String.num(value*0.001,1).split(".")
 var whole:String=parts[0]
 var i:=whole.length()-3
 while i>0:
  whole=whole.insert(i,",")
  i-=3
 if value>0 and value<50: return ("−" if n<0 else "")+"<0.1M"
 return ("−" if n<0 else "")+whole+("."+parts[1] if parts.size()>1 and parts[1]!="0" else "")+"M"

func confirm_leave():
 var d=ConfirmationDialog.new()
 d.dialog_text="Return to the menu? Unsaved changes will be lost."
 add_child(d)
 d.confirmed.connect(menu)
 d.popup_centered()

func portrait(id:int)->AtlasTexture:
 var sheet:Texture2D=preload("res://assets/court.png")
 var area:=AtlasTexture.new()
 area.atlas=sheet
 var w:=sheet.get_width()/3.0
 var h:=sheet.get_height()/2.0
 area.region=Rect2((id%3)*w+2,floori(id/3.0)*h+2,w-4,h-4)
 return area

func illustration(id:int)->void:
 last_art.texture=portrait(id)

func toggle_sound()->void:
 muted=not muted
 menu()

func centered(parent:Control,value:String,large:=false,tint:=WHITE)->Label:
 var label:Label=line(parent,value,28 if large else 18,tint,large)
 label.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 return label

func frame_at(x:int,y:int,w:int,h:int,tint:=PANEL,edge:=GOLD)->Panel:
 var panel:=Panel.new()
 var ink_style:StyleBoxFlat=style(tint,8)
 ink_style.border_color=Color(edge).darkened(0.45)
 ink_style.set_corner_radius_all(10)
 ink_style.border_width_top=3
 panel.add_theme_stylebox_override("panel",ink_style)
 panel.mouse_filter=Control.MOUSE_FILTER_IGNORE
 place(panel,x,y,w,h)
 return panel

func stat_tile(x:int,y:int,w:int,label:String,value:String,tint:=GREEN)->void:
 frame_at(x,y,w,106,"122438",tint)
 var stack=column(x+8,y+15,w-16,82)
 centered(stack,label,false,MUTED)
 centered(stack,value,true,tint)

func speaker_card(parent:Control,who:String,pic:int)->VBoxContainer:
 var row:=HBoxContainer.new()
 row.add_theme_constant_override("separation",16)
 parent.add_child(row)
 if pic>=0:
  row.add_child(preload("res://ui/face.gd").new(portrait(pic)))
 else:
  var spacer:=Control.new()
  spacer.custom_minimum_size.x=44
  spacer.mouse_filter=Control.MOUSE_FILTER_IGNORE
  row.add_child(spacer)
 var words:=VBoxContainer.new()
 words.size_flags_horizontal=SIZE_EXPAND_FILL
 row.add_child(words)
 var plate:=HBoxContainer.new()
 words.add_child(plate)
 var label:Label=line(plate,who,18,GREEN if who=="You" else GOLD)
 label.autowrap_mode=TextServer.AUTOWRAP_OFF
 var roles:={"Nara Vey":"Private secretary","Irsa Dalen":"President of Karsin","Sera Orr":"Aircraft mechanic","Davin Orr":"Workshop supervisor","Adel Renn":"Defence minister","Ina Ser":"Justice minister","Milo Arven":"Transport minister","Elin":"Your sister","Tomas":"Your uncle · Head of the household","Iven Tal":"Prime minister","Leda":"Night nurse at Venn","Nela Vos":"Ferry dispatcher at Isel","Marek":"Machinist from Keld","Elena Marović":"Finance minister","Rima Sol":"Labour minister","Tarin Vale":"Foreign minister"}
 if roles.has(who):
  var role:Label=line(plate,"   ·   "+roles[who],18,MUTED)
  role.size_flags_horizontal=SIZE_EXPAND_FILL
 return words

func soundscape(track:String)->void:
 var target:AudioStream=SOUNDS.get(track)
 if target!=ambience.stream:
  ambience.stop()
  ambience.stream=target
 if muted or target==null: ambience.stop()
 elif not ambience.playing and DisplayServer.get_name()!="headless": ambience.play()

func scenery(texture:Texture2D)->void:
 var painting:=Panel.new()
 var paper:=StyleBoxTexture.new()
 paper.texture=texture
 painting.add_theme_stylebox_override("panel",paper)
 painting.mouse_filter=MOUSE_FILTER_IGNORE
 place(painting,0,0,1360,820)
 var shade:=ColorRect.new()
 shade.color=Color("08152655")
 shade.mouse_filter=MOUSE_FILTER_IGNORE
 place(shade,0,0,1360,820)
