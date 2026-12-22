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
 theme.set_stylebox("normal","Button",style(PANEL,9))
 theme.set_stylebox("hover","Button",style("2c475c",9))
 theme.set_color("font_color","Button",Color(GOLD))
 add_child(ambience)
 ambience.stream=preload("res://assets/harbour.wav")
 ambience.volume_db=-13
 ambience.finished.connect(ambience.play)
 if DisplayServer.get_name()!="headless": ambience.play()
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
 place(bg,0,0,1360,820)

func column(x,y,w,h):
 var folio=preload("res://ui/folio.gd").new()
 place(folio,x,y,w,h)
 return folio.rows

func line(parent,s,sz=19,c=WHITE,serif=false):
 var n=Label.new()
 n.text=clean(s)
 n.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 n.add_theme_color_override("font_color",Color(c))
 n.add_theme_font_size_override("font_size",28 if sz>=23 else 18)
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
 return String.num(float(n)/1000.0,3).trim_suffix(".0")+"M"

func confirm_leave():
 var d=ConfirmationDialog.new()
 d.dialog_text="Return to the menu? Unsaved changes will be lost."
 add_child(d)
 d.confirmed.connect(menu)
 d.popup_centered()

func illustration(id:int)->void:
 var sheet:Texture2D=preload("res://assets/court.png")
 var area:=AtlasTexture.new()
 area.atlas=sheet
 var w:=sheet.get_width()/3.0
 var h:=sheet.get_height()/2.0
 area.region=Rect2((id%3)*w+2,floori(id/3.0)*h+2,w-4,h-4)
 last_art.texture=area

func toggle_sound()->void:
 ambience.stream_paused=not ambience.stream_paused
 menu()
