extends Control
const Reign=preload("res://sim/reign.gd")
const Prologue=preload("res://sim/prologue.gd")
const BODY=preload("res://assets/body.ttf")
const TITLE=preload("res://assets/title.ttf")
const ART=preload("res://assets/palace.png")
const BG="0b1424"
const PANEL="16283e"
const GOLD="e8c587"
const WHITE="f8f3e7"
const MUTED="abc1cf"
const GREEN="92d7bf"
var game=Reign.new()
var prologue: RefCounted
var name_input: LineEdit
var page="Briefing"
var detail="I01"
var notice=""
var slot=Reign.PATH
var left
var right
var content

func _ready():
 theme=Theme.new()
 theme.default_font=BODY
 theme.default_font_size=18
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
  remove_child(n)
  n.queue_free()
 var bg=ColorRect.new()
 bg.color=Color(BG)
 place(bg,0,0,1360,820)

func column(x,y,w,h):
 var sc=ScrollContainer.new()
 sc.horizontal_scroll_mode=ScrollContainer.SCROLL_MODE_DISABLED
 sc.follow_focus=true
 place(sc,x,y,w,h)
 var v=VBoxContainer.new()
 v.size_flags_horizontal=SIZE_EXPAND_FILL
 v.add_theme_constant_override("separation",12)
 sc.add_child(v)
 return v

func line(parent,s,sz=19,c=WHITE,serif=false):
 var n=Label.new()
 n.text=s
 n.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 n.add_theme_color_override("font_color",Color(c))
 n.add_theme_font_size_override("font_size",sz)
 if serif or sz>=23: n.add_theme_font_override("font",TITLE)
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
 n.text=s
 n.add_theme_font_override("font",TITLE)
 n.add_theme_font_size_override("font_size",22)
 n.alignment=HORIZONTAL_ALIGNMENT_LEFT
 n.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 n.custom_minimum_size.y=48
 n.add_theme_stylebox_override("normal",style(GOLD if primary else ("24524f" if selected else PANEL)))
 n.add_theme_stylebox_override("hover",style("ffe0aa" if primary else "2c475c"))
 n.add_theme_stylebox_override("pressed",style("33545d"))
 n.add_theme_color_override("font_color",Color(BG if primary else WHITE))
 n.add_theme_color_override("font_hover_color",Color(BG if primary else GOLD))
 n.add_theme_color_override("font_focus_color",Color(BG if primary else WHITE))
 n.pressed.connect(fn)
 parent.add_child(n)
 return n

func art(x,w):
 var t=TextureRect.new()
 t.texture=ART
 t.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
 t.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_COVERED
 place(t,x,0,w,820)
 var edge=ColorRect.new()
 edge.color=Color(GOLD)
 place(edge,x,0,2,820)

func menu():
 clear()
 art(550,810)
 var v=column(64,119,430,650)
 line(v,"V A R E N N A      /      2 0 2 7",16,GOLD)
 line(v,"Hope for a Future",46,WHITE,true)
 line(v,"C R O W N   &   K I N G D O M",18,GOLD)
 line(v,"\nThe Queen is dead. Tomorrow you take the oath. Tonight, her chair is still at the head of the table.\n",24,MUTED)
 btn(v,"Begin a reign      →",start,true)
 if FileAccess.file_exists(slot): btn(v,"Continue from save",load_slot)
 btn(v,"Exit",get_tree().quit)
 line(v,notice if notice else ("The first quarter     /     v"+str(ProjectSettings.get_setting("application/config/version"))),15,MUTED)

func start():
 game=Reign.new()
 prologue=Prologue.new()
 detail="I01"
 notice=""
 story()

func pick(i: int):
 var entered: String = name_input.text if is_instance_valid(name_input) else prologue.king
 if not prologue.choose(i,entered): return
 if prologue.complete():
  if prologue.apply_to(game.state): show_page("Briefing")
 elif not prologue.response.is_empty(): story(true)
 else: story()

func previous():
 var last_name: String = prologue.king
 if prologue.back():
  if prologue.current().get("name",false): prologue.king=last_name
  story()

func story(reaction: bool = false):
 clear()
 name_input=null
 var scene: Dictionary = prologue.current()
 if reaction: scene=prologue.graph.nodes[prologue.history.back().node]
 var illustrated: bool = scene.get("art",false)
 if illustrated: art(855,505)
 var x: int = 65 if illustrated else 190
 var width: int = 735 if illustrated else 980
 var v=column(x,44,width,686)
 line(v,scene.scene,16,GOLD)
 line(v,scene.title,50,WHITE,true)
 if scene.has("speaker"): line(v,scene.speaker,18,GOLD,true)
 line(v,prologue.scene_body(scene),22)
 if reaction:
  var selected: Dictionary = scene.choices[int(prologue.trail.back()[1])]
  line(v,selected.text,22,MUTED)
  line(v,prologue.response,24)
  btn(v,"Continue",story.bind(false),true)
 if not reaction and scene.get("name",false):
  name_input=LineEdit.new()
  name_input.max_length=40
  name_input.placeholder_text="Regnal name"
  name_input.text=prologue.king
  name_input.custom_minimum_size.y=56
  v.add_child(name_input)
  name_input.grab_focus()
  name_input.select_all()
 if not reaction:
  for i in range(scene.choices.size()):
   btn(v,scene.choices[i].text,pick.bind(i),scene.choices.size()==1)
 var foot=column(x,751,width,64)
 var nav=HBoxContainer.new()
 nav.add_theme_constant_override("separation",12)
 foot.add_child(nav)
 if not prologue.history.is_empty():
  var back_button=btn(nav,"←  Previous scene",previous)
  back_button.custom_minimum_size.x=190
 btn(nav,"Return to menu",confirm_leave)

func show_page(p,msg=""):
 page=p
 notice=msg
 desk()

func load_slot():
 if game.restore(slot):
  show_page("Archive" if game.state.closed else "Briefing","Save loaded.")
 else:
  notice="Save could not be read."
  menu()

func save_slot():
 notice="Saved locally." if game.save_game(slot) else "Save failed. Check available storage."
 desk()

func money(n):
 return String.num(float(n)/1000.0,3).trim_suffix(".0")+"M"

func desk():
 clear()
 var s=game.state
 var v=game.preview()
 left=column(28,37,222,760)
 line(left,"HOPE FOR A FUTURE",15,GOLD)
 line(left,"Varenna",43,WHITE,true)
 line(left,"Q2   /   2027" if s.closed else "Q1   /   2027",17,MUTED)
 for p in ["Briefing","Cabinet","Treasury","Journal","Archive"]+( [] if s.closed else ["Orders","Review"] ):
  btn(left,p,show_page.bind(p),false,page==p)
 btn(left,"Save game",save_slot)
 btn(left,"Main menu",confirm_leave)
 var top=column(288,35,1028,100)
 line(top,"THE ROYAL DESK     /     "+("APRIL" if s.closed else "JANUARY")+"    2027",15,GOLD)
 line(top,page,46,WHITE,true)
 right=column(1010,146,315,647)
 var panel=card(right)
 line(panel,"CLOSING TREASURY" if s.closed else "OPENING TREASURY",14,GOLD)
 line(panel,money(s.cash),38,WHITE,true)
 if not s.closed:
  line(panel,"Projected close    "+money(v.close),18,GREEN)
  line(panel,"Staff assigned     %d / 6"%v.staff)
  line(panel,"Orders drafted     "+str(s.plan.size()))
  btn(right,"Review orders   →",show_page.bind("Review"),true)
  for e in v.errors: line(right,e,17,"ffb09b")
 else:
  line(panel,"First quarter complete",18,GREEN)
  line(right,"This preview ends at the April briefing. Explore your record or start a new reign.",17,MUTED)
 if notice: line(right,notice,18,GREEN)
 line(right,"SEPTEMBER     /     600M DUE",15,GOLD)
 line(right,"Civic Renewal and the Greens hold 112 of 210 seats. Tal needs 106 to govern.",17,MUTED)
 content=column(288,146,690,647)
 match page:
  "Orders": orders()
  "Review": review()
  "Cabinet":
   line(content,"Iven Tal   /   Prime Minister",30,GOLD,true)
   line(content,"“I can get you a majority, Your Majesty. I can’t get you another winter on the same transformer.”")
   for c in game.data.cab:
    var box=card(content)
    line(box,c[0],22,GOLD,true)
    line(box,"“"+c[2].split("“")[1])
  "Journal":
   line(content,"King "+s.king,31,GOLD,true)
   line(content,game.profile(),20,GREEN)
   if game.answer("1")>=0: line(content,"Home   /   "+["Cavo","Daran","Venn","Lyr"][game.answer("1")],18,MUTED)
   if game.answer("4")==4: line(content,"Depot experience   /   +3 equipment from maintenance",17,GREEN)
   if s.has("prologue"):
    var record=Prologue.replay(s.prologue)
    if record != null:
     line(content,"The road to the throne",26,GOLD,true)
     for note in record.journal_entries(): line(content,note,19)
   else:
    for key in Reign.SEQ:
     if game.answer(key)<0: continue
     line(content,{"chair":"THE EMPTY CHAIR","1":"CHILDHOOD","2":"EDUCATION","3":"BANK CLOSURES","4":"PUBLIC SERVICE","5":"A MISTAKE","6":"REN","7":"TRUSTEES","8":"A PRIVATE PROMISE","9":"THE COUNCIL","10":"DAWN","11":"CORRESPONDENCE","12":"DISAGREEMENT","family":"THE FAMILY","address":"FIRST ADDRESS"}[key],14,GOLD)
     line(content,game.line(key))
  "Treasury": treasury()
  "Archive":
   if not s.closed: line(content,"Drafts remain unsigned. Confirm the quarter to create your first historical record.")
   elif s.journal.is_empty(): line(content,"No new orders signed.")
   for j in s.journal:
    var b=card(content)
    line(b,j[0]+"    "+game.data.orders[j[0]][0],21,GOLD)
    line(b,j[1])
   for a in s.commitments: line(content,a,18,MUTED)
  _: briefing()

func confirm_leave():
 var d=ConfirmationDialog.new()
 d.dialog_text="Return to the menu? Unsaved changes will be lost."
 add_child(d)
 d.confirmed.connect(menu)
 d.popup_centered()

func briefing():
 var s=game.state
 line(content,"King "+s.king,32,WHITE,true)
 if s.closed:
  line(content,"A letter from Leda",31,GOLD,true)
  line(content,"“The brackets arrived at the hospital. Should I tell the night shift we can move the fridge back?”" if "I01" in s.plan else "“I put a strip of red tape on the backup socket. The new nurses know which one to use now.”",23)
  line(content,"The reserve protected the ward through March." if "D01" in s.plan else "The hospital still depends on the backup circuit.")
  if game.answer("1")==2: line(content,"At the bottom of Leda’s letter is a postscript. “I found a knob for that old radio. Where should I send it?”",18,GOLD)
  if game.answer("8")==0: line(content,"Private promise   /   "+("The ward received its reserve." if "D01" in s.plan else "The ward is still waiting. Your deadline is June."),17,MUTED)
  for c in s.commitments: line(content,c,18,MUTED)
  btn(content,"Read the decision register",show_page.bind("Archive"),true)
 else:
  line(content,"The second transformer",34,GOLD,true)
  line(content,"At 06:10 the west wing of Venn hospital goes dark. Leda wheels the vaccine refrigerator into the corridor and plugs it into a red socket.",22)
  line(content,["Your address put the grid contract on the public agenda. Tal wants a signature by June.","An independent hospital hearing is on the April agenda.","You left the announcement to Tal. The coalition pledge still stands."][game.answer("address")],18,GREEN)
  line(content,"The Greens expect a funded project by September. The Sela energy contract expires in June. The Treasury owes 600M in September.")
  if s.has("prologue"):
   match game.answer("9"):
    0: line(content,"The junior analyst attached her figures: 2,800M in cash, of which 1,500M is protected reserve.",18,GREEN)
    1: line(content,"Your annotated Treasury copy is waiting. Opening cash is 2,800M, with 1,500M protected.",18,GREEN)
    2: line(content,"The clerk attached the opposition's questions: two deputies have asked who owns Rell Works. The answer has not been verified.",18,GREEN)
    3: line(content,"Tal's office prepared the summary below. You can inspect the full proposal book before signing.",18,GREEN)
  btn(content,"Open the proposal book   →",show_page.bind("Orders"),true)
  line(content,"Pressure and rumor",26,GOLD,true)
  line(content,"Street  /  Tenants worry bill credits will go to landlords. Unverified.\n\nAssembly  /  Two deputies have asked who owns Rell Works. Unverified.\n\nMera  /  The envoy expects support for a shared survey. Moderate confidence.",17,MUTED)

func treasury():
 var s=game.state
 line(content,"January – March   /   millions of crowns",25,GOLD,true)
 for item in ["Opening cash     2,800","Revenue     +5,000","Operations     −4,600","Interest     −810.2","Policy costs     −"+str(game.preview().expense),"Net financing     +"+str(game.preview().financing),"Protected reserve     1,500","Debt principal     "+money(s.debt)]:
  line(content,item)
 if s.closed:
  for i in range(3):
   var m=s.months[i]
   line(content,["January","February","March"][i]+"     "+money(m[0])+"   →   "+money(m[6]),18,GREEN)
  line(content,"Political capital %d   /   Legitimacy %d   /   Union trust %d\nEquipment %d   /   Maintenance %d"%[s.capital,s.legitimacy,s.union,s.equipment,s.maintenance],17,MUTED)
 else: line(content,"Free room before orders     889.8M",20,GREEN)

func select_order(k):
 detail=k
 show_page("Orders")

func change_order(k):
 game.toggle(k)
 show_page("Orders")

func consent(k):
 game.state.consent.append(k)
 show_page("Review")

func orders():
 remove_child(content.get_parent())
 content.get_parent().queue_free()
 var list=column(288,146,294,647)
 var box=column(599,146,380,647)
 for k in game.data.orders:
  var b=btn(list,("✓   " if k in game.state.plan else "")+k+"   "+game.data.orders[k][0],select_order.bind(k),k==detail,k in game.state.plan)
  b.add_theme_font_size_override("font_size",16)
 var o=game.data.orders[detail]
 line(box,detail,16,GOLD)
 line(box,o[0],32,WHITE,true)
 line(box,"%dM     /     %d staff"%[o[1],o[2]],20,GREEN)
 line(box,o[3],18,MUTED)
 line(box,o[4])
 if detail in Reign.OBJECTIONS: line(box,Reign.OBJECTIONS[detail],17,GOLD)
 btn(box,"Remove from draft" if detail in game.state.plan else "Add to draft",change_order.bind(detail),true)
 if detail in game.state.plan: btn(box,"Review package",show_page.bind("Review"))

func review():
 var v=game.preview()
 line(content,"Signature authorizes all listed terms and advances to April. This ends the playable quarter.",19,GOLD)
 for k in game.state.plan:
  var o=game.data.orders[k]
  var box=card(content)
  line(box,"%s   %s   /   %dM"%[k,o[0],o[1]])
  if k in Reign.OBJECTIONS:
   line(box,Reign.OBJECTIONS[k],17,GOLD)
   if not k in game.state.consent: btn(box,"Accept revised terms",consent.bind(k))
   else: line(box,"Revised terms accepted",16,GREEN)
  else: line(box,o[4],17,MUTED)
  btn(box,"Remove",remove_order.bind(k))
 if game.state.plan.is_empty(): line(content,"No new orders. Existing obligations still apply.")
 line(content,"Policy costs  %dM     /     Financing  %dM"%[v.expense,v.financing])
 if v.errors.is_empty(): btn(content,"Confirm and close Q1   →",commit,true)
 btn(content,"Return to proposals",show_page.bind("Orders"))

func remove_order(k):
 game.toggle(k)
 show_page("Review")

func commit():
 if game.resolve(): show_page("Briefing","Quarter closed. Save to keep this result.")
