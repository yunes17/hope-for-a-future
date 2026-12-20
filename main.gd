extends Control
const Reign=preload("res://sim/reign.gd")
const BODY=preload("res://assets/body.ttf")
const TITLE=preload("res://assets/title.ttf")
const ART=preload("res://assets/palace.png")
const BG="0c1925"
const PANEL="152a3a"
const GOLD="eac487"
const WHITE="f8f3e7"
const MUTED="abc1cf"
const GREEN="92d7bf"
var game=Reign.new()
var step=0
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
 s.set_corner_radius_all(5)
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
 if serif: n.add_theme_font_override("font",TITLE)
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
 line(v,"The Narrows",74,WHITE,true)
 line(v,"C R O W N   &   K I N G D O M",18,GOLD)
 line(v,"\nThe Queen is dead. Tomorrow you take the oath. Tonight, her chair is still at the head of the table.\n",24,MUTED)
 btn(v,"Begin a reign      →",start,true)
 if FileAccess.file_exists(slot): btn(v,"Continue from save",load_slot)
 btn(v,"Exit",get_tree().quit)
 line(v,notice if notice else ("The first quarter     /     v"+str(ProjectSettings.get_setting("application/config/version"))),15,MUTED)

func start():
 game=Reign.new()
 step=0
 detail="I01"
 notice=""
 clear()
 art(720,640)
 var v=column(75,141,570,620)
 line(v,"THE PALACE     /     1 JANUARY 2027",16,GOLD)
 line(v,"Your Majesty",62,WHITE,true)
 line(v,"The chamberlain holds out the unfinished proclamation.\n\n“Which name shall I write beneath the seal?”",23)
 var input=LineEdit.new()
 input.max_length=40
 input.placeholder_text="Regnal name"
 input.text="Sam"
 input.custom_minimum_size.y=58
 v.add_child(input)
 input.grab_focus()
 input.select_all()
 var go=func(short):
  game.state.king=input.text.strip_edges() if input.text.strip_edges() else "Sam"
  for k in Reign.SEQ: game.state.answers[k]=-1
  step=14 if short else 0
  story()
 btn(v,"Enter the palace kitchen",go.bind(false),true)
 btn(v,"Skip memories and prepare the address",go.bind(true))
 btn(v,"Back",menu)
 line(v,"One manual save slot. A new reign replaces it only when saved.",16,MUTED)

func pick(i):
 game.state.answers[Reign.SEQ[step]]=i
 step+=1
 story()

func previous():
 step-=1
 story()

func story():
 clear()
 art(835,525)
 var v=column(50,40,740,690)
 if step==15:
  line(v,"BEFORE THE OATH",16,GOLD)
  line(v,"King "+game.state.king,48,WHITE,true)
  line(v,"Ren takes the larger piece of cake. “Your mother always said I did that.” For a while the only sound is the refrigerator starting up.",22)
  line(v,"Your private journal   /   "+game.profile(),19,GREEN)
  line(v,"Your address",26,GOLD,true)
  line(v,game.line("address"))
  btn(v,"Take the oath and meet the government",show_page.bind("Briefing"),true)
  for k in Reign.SEQ.slice(0,14): line(v,game.line(k),16,MUTED)
 else:
  var k=Reign.SEQ[step]
  var q=game.data.q[k]
  line(v,"THE NIGHT BEFORE THE OATH      /      %02d  OF  15"%(step+1),15,GOLD)
  line(v,["The empty chair","A place called home","After hours","The heir","The signature","The bank holiday","The guest list","Old friends","The foundation","A private promise","The council","Before dawn","The letters","A disagreement","Your first address"][step],48,WHITE,true)
  var intro=["Your mother, Queen Mara, died yesterday. In the palace kitchen, your cousin Ren is trying to free a cake knife from a paper tablecloth.","Ren reads from the official biography. “Apparently you spent your entire childhood preparing for public service.”","Your old tutor kept every notebook.","You remember the first time someone depended on your work.","Ren sets the knife down.","Outside the bank the queue went around the block.","Your sister Elin pulls a pencil from her hair.","Elin leaves. Ren watches the door close.","A folder of old minutes lies beneath the speech.","Ren lowers his voice.","Tomorrow’s meeting will be your first as king.","The lights in the courtyard go out.","On the writing desk lies a stack tied in blue ribbon.","Ren hesitates.","Morning. The prime minister has arrived."][step]
  if k=="1" and game.answer("chair")==2: intro="Elin texts back. “Leave it with me.” "+intro
  if k=="address" and game.answer("chair")==1: intro+=" Through the library door you can see your mother’s chair."
  if k=="11" and game.answer("6")==1: intro="Ren has a train to catch. "+intro
  line(v,intro,19,MUTED)
  var prompt=q[0].replace("[object]",["pay sheet","shift roster","permit","translation","dispatch note","court filing","proof copy","document"][game.answer("4")])
  if k=="12" and game.answer("6")!=0: prompt=prompt.replace("the council","the family")
  line(v,prompt,24)
  for i in range(q[1].size()): btn(v,q[1][i],pick.bind(i),false,game.answer(k)==i)
 var foot=column(50,744,225,68)
 btn(foot,"←  Back",previous if step>0 else menu)
 if step<14: btn(column(500,744,290,68),"Keep this private",pick.bind(-1))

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
 return "%.1fM"%(float(n)/1000.0)

func desk():
 clear()
 var s=game.state
 var v=game.preview()
 left=column(28,37,222,760)
 line(left,"T H E   N A R R O W S",15,GOLD)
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
   for key in Reign.SEQ:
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
