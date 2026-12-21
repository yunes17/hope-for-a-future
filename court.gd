extends "res://main.gd"
const HEARINGS={"caucus":"A committee afternoon","shoal":"The eastern claim","crossing":"The buoy line","fleet":"The last supply run","bread":"The relief road","whip":"Four undecided deputies"}
const Crown=preload("res://sim/crown.gd")
const Map=preload("res://province.gd")
var realm:=Crown.new()
var ink:InkStory
var lex:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/lexicon.json"))
var chapter:String
var region:String="Venn"
var story_text:String=""
var save_path:String=Crown.SLOT
var board_open:=false

func fixed(x:int,y:int,w:int,h:int,text:String,action:Callable,primary:=false):
 var b=btn(self,text,action,primary)
 b.autowrap_mode=TextServer.AUTOWRAP_OFF
 b.position=Vector2(x,y)
 b.size=Vector2(w,h)
 b.alignment=HORIZONTAL_ALIGNMENT_CENTER
 b.add_theme_font_size_override("font_size",18)
 return b

func menu():
 board_open=false
 clear()
 art(555,805)
 var v=column(48,70,484,710)
 line(v,"V A R E N N A      /      2 0 5 0",17,GOLD)
 line(v,"Hope for a Future",52,WHITE,true)
 line(v,"THE SUCCESSION",18,GOLD)
 line(v,"\nThe flags above the harbour are at half-mast. Before the day is over, the royal seal will be yours.\n",21)
 btn(v,"Begin a reign    →",start,true)
 if FileAccess.file_exists(save_path): btn(v,"Continue  •  2050",resume)
 if FileAccess.file_exists(save_path+".auto"): btn(v,"Resume monthly checkpoint",resume.bind(save_path+".auto"))
 for suffix in ["",".auto"]:
  var last_slot="user://hope024.json"+suffix
  if FileAccess.file_exists(last_slot): btn(v,"Continue 0.2.4 "+("checkpoint" if suffix else "reign"),resume.bind(last_slot))
  var newer="user://hope023.json"+suffix
  if FileAccess.file_exists(newer): btn(v,"Continue 0.2.3 "+("checkpoint" if suffix else "reign"),resume.bind(newer))
  var path="user://hope022.json"+suffix
  if FileAccess.file_exists(path): btn(v,"Continue 0.2.2 "+("checkpoint" if suffix else "reign"),resume.bind(path))
 if FileAccess.file_exists("user://hope2050.json"): btn(v,"Import 0.2.1 campaign",resume.bind("user://hope2050.json"))
 if FileAccess.file_exists("user://hope2050.json.auto"): btn(v,"Import 0.2.1 checkpoint",resume.bind("user://hope2050.json.auto"))
 var prior=OS.get_data_dir().path_join("Godot/app_userdata/The Narrows")
 if FileAccess.file_exists(prior.path_join("crown2050.json")): btn(v,"Import previous 2050 reign",resume.bind(prior.path_join("crown2050.json")))
 if FileAccess.file_exists(prior.path_join("reign01.json")): slot=prior.path_join("reign01.json")
 if FileAccess.file_exists(slot): btn(v,"Open original 2027 save",legacy)
 btn(v,"Exit",get_tree().quit)
 line(v,notice if notice else "The succession crisis    /    0.2.4",17,MUTED)

func legacy():
 clear()
 var old=load("res://legacy.tscn").instantiate()
 add_child(old)
 old.slot=slot
 old.load_slot()

func start():
 realm=Crown.new()
 region="Venn"
 notice=""
 begin("winter")

func begin(k:String):
 if k in HEARINGS and k not in realm.hearing_ids(): return
 chapter=k
 board_open=false
 ink=InkStory.new(FileAccess.get_file_as_string("res://content/reign.json").trim_prefix("\ufeff"),get_node("/root/__InkRuntime"))
 for key in ["GetVar","SetFlag","TriggerDecree","Shift"]:
  ink.bind_external_function(key,realm,key.to_snake_case(),false)
 ink.choose_path_string(k)
 advance()

func advance():
 story_text=ink.continue_story_maximally().strip_edges()
 if story_text.is_empty() and ink.current_choices.is_empty(): finish_chapter()
 else: read_page()

func prose(v,body:String):
 var l=RichTextLabel.new()
 l.fit_content=true
 l.scroll_active=false
 l.add_theme_font_override("normal_font",BODY)
 l.add_theme_font_size_override("normal_font_size",21)
 l.add_theme_constant_override("line_separation",5)
 v.add_child(l)
 var rx=RegEx.new()
 rx.compile("\\b("+"|".join(lex.keys())+")\\b")
 var pos=0
 for hit in rx.search_all(body):
  l.add_text(body.substr(pos,hit.get_start()-pos))
  var word=hit.get_string()
  l.push_color(Color(GOLD))
  l.push_hint(lex[word])
  l.add_text(word)
  l.pop()
  l.pop()
  pos=hit.get_end()
 l.add_text(body.substr(pos))

func read_page():
 clear()
 art(890,470)
 var v=column(54,42,790,678)
 line(v,({"quay":"CAVO","bedside":"VENN"}.get(chapter,"LYR"))+"    /    "+date().to_upper(),17,GOLD)
 line(v,HEARINGS[chapter] if chapter in HEARINGS else {"safeguards":"Who holds the keys?","ministers":"The early crossing","return_visit":"Sixteen signatures","february":"The ward phone","august":"The last ferry","quay":"The freight office","bedside":"The night shift","winter":"Wednesday morning","study":"The royal seal","spring":"The hearing","summer":"The heat wave","autumn":"The family accounts"}[chapter],44,WHITE,true)
 prose(v,story_text.replace("KINGNAME",realm.s.king).replace("\n","\n\n"))
 if ink.current_choices.is_empty():
  var caption={"february":"Close February and March  →  April hearing","august":"Close August and September  →  October council","spring":"Open the April session","summer":"Open the July session","autumn":"Open the October session"}.get(chapter,"Continue    →")
  btn(v,caption,finish_chapter,true)
 else:
  for i in ink.current_choices.size():
   btn(v,ink.current_choices[i].text,choose.bind(i),ink.current_choices.size()==1)
 footer()

func footer():
 fixed(54,746,185,54,"Return to menu",confirm_leave)
 fixed(256,746,150,54,"Codex",glossary)

func choose(i:int):
 ink.choose_choice_index(i)
 advance()

func finish_chapter():
 if chapter in HEARINGS:
  if chapter=="crossing" and realm.get_var("war_motion"): dossier("Passage")
  else: council()
  return
 if chapter in ["february","august"]:
  var t=realm.s.turn
  if realm.run_months(t,chapter): next_audience(t)
  return
 if chapter=="winter":
  clear()
  art(890,470)
  var v=column(54,95,775,600)
  line(v,"ACCESSION    /    JANUARY 2050",17,GOLD)
  line(v,"The proclamation",44,WHITE,true)
  prose(v,"The clerk has left one line blank. “Your mother kept her own name when she took the throne. Write yours here as you want it read before the Assembly.”")
  var field=LineEdit.new()
  field.max_length=40
  field.text=realm.s.king
  field.custom_minimum_size.y=56
  v.add_child(field)
  field.grab_focus()
  field.select_all()
  btn(v,"Sign and join Elin in the study",func():
   realm.s.king=field.text.strip_edges() if field.text.strip_edges() else "Sam"
   begin("study"),true)
  footer()
 else:
  board()

func date()->String:
 if realm.s.pending!="": return realm.s.pending.capitalize()+" 2050"
 return realm.SEASONS[realm.s.turn-1]+" 2050"

func glossary():
 var d=AcceptDialog.new()
 d.title="Royal almanac    /    Varenna, 2050"
 add_child(d)
 var sc=ScrollContainer.new()
 sc.horizontal_scroll_mode=ScrollContainer.SCROLL_MODE_DISABLED
 d.add_child(sc)
 var v=VBoxContainer.new()
 v.size_flags_horizontal=SIZE_EXPAND_FILL
 sc.add_child(v)
 for k in lex:
  line(v,k,24,GOLD,true)
  line(v,lex[k]+"\n",19)
 d.confirmed.connect(d.queue_free)
 d.popup_centered(Vector2i(750,620))

func shell(title:String):
 board_open=true
 clear()
 var v=column(38,20,1290,83)
 v.get_parent().size.x=730
 line(v,title+"    /    "+date(),32,WHITE,true)
 var tabs=["Kingdom","Treasury","Council","Gazette","Codex","Save","Menu"]
 for i in tabs.size():
  fixed(38+i*151,749,143,52,tabs[i],[board,treasury_view,council,gazette,glossary,save2050,confirm_leave][i])
 if realm.s.turn<=4: fixed(1100,749,219,52,"Review quarter   →",review2050,true)
 var top=column(790,28,528,62)
 line(top,"Crown %d/6    •    Energy %d/8    •    Votes %d/106    •    %s"%[realm.get_var("Authority"),realm.get_var("Energy"),realm.votes(),money(realm.get_var("Cash"))],18,GREEN)
 content=column(39,105,1280,613)

func board():
 shell("Kingdom of Varenna")
 var m=Map.new()
 place(m,40,114,705,500)
 var names=["Daran","Venn","Cavo","Lyr"]
 var loc=[[122,146],[446,152],[144,335],[440,327]]
 for i in 4:
  var town=names[i]
  var done=false
  for k in realm.s.signed:
   if realm.rules[k][1]==town: done=true
  var b=fixed(40+loc[i][0],114+loc[i][1],151,56,("✓  " if done else "•  ")+town,district.bind(town),town==region)
  b.tooltip_text=lex[town]
 var foot=column(40,630,705,95)
 line(foot,"Select a district to hear its petition.    ✓   Measure enacted",18,MUTED)
 line(foot,notice if notice else "King "+realm.s.king+"    /    "+("Year in review" if realm.s.turn==5 else "Quarter "+str(realm.s.turn)),18,GOLD)
 notice=""
 var v=column(785,104,531,613)
 if realm.s.turn==5:
  line(v,"December   /   After the final division",18,MUTED)
  line(v,"The year in review",32,GOLD,true)
  line(v,realm.outcome(),21)
  line(v,"A message from Elin",25,GOLD,true)
  if realm.coup():
   line(v,"“I’m with Uncle Tomas. We’ve got the record of the vote. If you can hear this, please just ring once.”",20)
  elif realm.national_result().begins_with("Civil") or realm.national_result().begins_with("Economic crash"):
   line(v,"“I’ve got Leda on the other line. We can get thirty beds into the old ballroom if you help me move the piano. Come downstairs.”",20)
  elif realm.get_var("Passage"):
   line(v,"“Uncle Tomas is driving to the quay to meet the families. I’ve put your coat in the car. We’ll wait for you.”",20)
  elif realm.get_var("Elin")>0:
   line(v,"“Come round on Wednesday. Bring oranges. I’ve got something for you.” Attached is a twelve-second recording. This time, just before the sneeze, you can hear your mother laughing.",20)
  else:
   line(v,"“I found another one of Mum’s messages. I thought you might want it.” The little typing dots appear twice, then disappear.",20)
  line(v,"The 2050 scenario ends here. Your record remains available.",18,MUTED)
  btn(v,"Read the year’s headlines",gazette)
  return
 line(v,["The hospital hold","The supply hearing","Summer rationing","The confidence vote"][realm.s.turn-1],33,GOLD,true)
 if not realm.hearing_ids().is_empty(): btn(v,"Council   /   "+HEARINGS[realm.hearing_ids()[0]],begin.bind(realm.hearing_ids()[0]),true)
 if realm.crisis_note()!="": line(v,realm.crisis_note(),18,GOLD)
 var port="The hold is lifted." if realm.get_var("Port") else "Release the transformer at Cavo by June."
 var repair="The installation is funded." if realm.get_var("Grid") else "The substation still needs 106 votes by September."
 if not realm.get_var("Port"): repair="The engineers need the transformer before they can cost the work." if realm.s.turn<=2 else "The summer delivery window closed without a release."
 var fuel="The ward has fuel for winter." if realm.get_var("Fuel") else "The ward needs emergency fuel."
 var debt="The note has been refinanced." if realm.get_var("Bond") else "A 600M payment falls due in September."
 line(v,[fuel+" "+port,port+" "+repair,debt+" "+repair,"Tal faces a confidence vote in December. A gap between districts or faith councils costs him support."][realm.s.turn-1],20)
 if realm.s.calibration=="022": line(v,"Continuing with the original 0.2.2 balance and proposals.",17,GOLD)
 if realm.s.turn==1: line(v,"Energy reserve    /    Winter draws one unit each month in January and February. Emergency fuel adds one monthly through March.",18,GREEN)
 if realm.get_var("depot") and realm.s.turn==1: line(v,"Your depot experience helps you trace the hold to Cavo’s royal freight yard.",18,GREEN)
 if realm.get_var("venn_home"): line(v,"Venn’s ward staff remember you from the old kitchen.",18,GREEN)
 if not realm.s.econ.reports.is_empty():
  var pair=realm.s.econ.reports.back().regional[region]
  line(v,"Local industries    %+.1f%% against opening output"%[100.0*pair[0]/pair[1]-100],18,GOLD)
 line(v,region+"   /   Local petition",27,WHITE,true)
 line(v,lex[region],18,MUTED)
 if realm.s.turn==1:
  if region=="Cavo" and not realm.get_var("manifest"): btn(v,"Call the quay foreman",begin.bind("quay"),true)
  if region=="Venn" and not realm.get_var("ward_call"): btn(v,"Call Leda at the hospital",begin.bind("bedside"),true)
 for k in realm.visible_orders():
  if realm.rules[k][1]==region:
   btn(v,realm.rules[k][0]+("   ✓" if k in realm.s.signed else "   →"),dossier.bind(k))
 if realm.s.news.size(): line(v,realm.s.news[0],18,GREEN)

func district(town:String):
 region=town
 board()

func council(filter_by:String="All"):
 shell("Royal council")
 if realm.s.turn<=4:
  for k in realm.hearing_ids(): btn(content,"Convene   /   "+HEARINGS[k],begin.bind(k),true)
  if realm.crisis_note()!="": line(content,realm.crisis_note(),19,GOLD)
  line(content,"Whip’s count   •   %d votes, 106 needed    /    Regional gap %d    /    Faith gap %d"%[realm.votes(),absi(realm.get_var("Coast")-realm.get_var("Inland")),absi(realm.get_var("River")-realm.get_var("Lantern"))],19)
  if not realm.get_var("briefed") and realm.s.turn<=2: btn(content,"Meet the finance and labour ministers",begin.bind("ministers"),true)
  elif realm.get_var("briefed") and not realm.get_var("followed") and realm.s.turn>=3: btn(content,"Receive Rima’s report from Cavo",begin.bind("return_visit"),true)
  if realm.s.turn==4 and not realm.get_var("security_set"): btn(content,"Hear the Speaker’s request for protection",begin.bind("safeguards"),true)
  var gap=maxi(0,1500000-realm.forecast().close)
  if gap: line(content,"Reserve shortfall   "+money(gap)+"    •    Measures that improve cash remain eligible for a vote.",19,GOLD)
 line(content,"The Crown directs the ports, emergency stores, household and royal engineers. Tal must win a majority for borrowing and new appropriations.",20)
 var filters=HBoxContainer.new()
 content.add_child(filters)
 for category in ["All","Decrees","Assembly","Enacted"]:
  var choice=btn(filters,category,council.bind(category),false,category==filter_by)
  choice.custom_minimum_size.x=180
 var count:=0
 for k in realm.visible_orders():
  var r=realm.rules[k]
  if filter_by=="Enacted" and k not in realm.s.signed: continue
  if filter_by=="Decrees" and r.size()>11: continue
  if filter_by=="Assembly" and r.size()<=11: continue
  count+=1
  var v=card(content)
  line(v,r[1]+"    /    "+("Assembly vote" if r.size()>11 else "Royal decree"),17,GOLD)
  line(v,r[2],19)
  btn(v,r[0]+"    →    "+(realm.blocked(k) if realm.blocked(k) else "Review terms"),dossier.bind(k))

 if count==0: line(content,"No measures match this filter.",19,MUTED)

func dossier(k:String):
 if not realm.revealed(k):
  council()
  return
 var r=realm.rules[k]
 shell(r[0])
 var v=column(42,110,710,600)
 line(v,r[1]+"    /    "+("Assembly appropriation" if r.size()>11 else "Direct royal decree"),21,GOLD)
 line(v,r[2],22)
 line(v,"Advice from the council",29,GOLD,true)
 line(v,r[3],21)
 if realm.minister_advice(k)!="": line(v,realm.minister_advice(k),19,GREEN)
 if k=="Bond": line(v,"The principal stays on the books after 2050.",18,MUTED)
 if k=="Port" and realm.get_var("depot"): line(v,"Your depot records confirm the serial number. The cargo can leave under your seal.",18,GREEN)
 if r.size()>11: line(v,"The whip expects %d votes. A majority needs 106."%realm.votes(),19,GREEN)
 line(v,"Last opportunity    /    Q%d 2050"%int(r[7]),18,MUTED)
 btn(v,"←  Back to council",council)
 btn(v,"Return to the kingdom",board)
 var panel=card(column(798,110,515,600))
 var forecast:Dictionary=realm.forecast(k)
 var change:int=forecast.close-realm.forecast().close
 line(panel,"Cash impact this quarter   "+("+" if change>0 else "")+money(change),21,GOLD)
 line(panel,"Authority needed    "+str(int(r[5])),18)
 if k=="Notes": line(panel,"Next coupon   "+money(roundi(1200000*(realm.s.econ.rate+realm.s.econ.spread)/40000.0))+" per quarter",18,GOLD)
 line(panel,("Through December" if r[6]==0 else "%d quarter(s)"%r[6]),19)
 if realm.s.turn<=4 and k not in realm.s.signed: line(panel,"Forecast balance    "+money(forecast.close),21)
 else: line(panel,"Recorded in Q"+str(realm.s.signed[k]) if k in realm.s.signed else "Session closed",19)
 if realm.s.turn<=4 and forecast.close<1500000: line(panel,"Remaining reserve shortfall    "+money(1500000-forecast.close),18,GOLD)
 line(panel,"Approval is immediate. The quarter closes separately.",18,MUTED)
 var why=realm.blocked(k)
 if why: line(panel,why,19,GOLD)
 else: btn(panel,"Put to a vote" if r.size()>11 else "Affix the royal seal",enact.bind(k),true)

func enact(k:String):
 if realm.trigger_decree(k):
  region=realm.rules[k][1]
  notice="Enacted    /    "+realm.rules[k][0]
 board()

func bar(v,label:String,value:int,total:int,color:String,index_only:bool=false):
 line(v,label if index_only else label+"     "+money(value),19)
 var p=ProgressBar.new()
 p.show_percentage=false
 p.max_value=maxi(1,total)
 p.value=maxi(value,0)
 p.custom_minimum_size.y=15
 p.add_theme_stylebox_override("background",style("243c4b",0))
 p.add_theme_stylebox_override("fill",style(color,0))
 v.add_child(p)

func treasury_view():
 shell("Treasury")
 var f=realm.forecast()
 var done=realm.s.turn==5
 var cash=realm.get_var("Cash")
 var close=cash if done else f.close
 var v=column(42,110,592,595)
 btn(v,"National economy    →",economy_view,true)
 btn(v,"Revenue, spending and debt    →",accounts_view)
 if realm.s.calibration=="023":
  line(v,"Peacetime target   /   December",21,GOLD)
  line(v,"Keep 106 votes and 1,500M in reserve without going to war. Reach 20,850M real output, 5,080M exports and 7,750,000 jobs.",18)
  if not realm.s.econ.reports.is_empty():
   var report:Dictionary=realm.s.econ.reports.back()
   line(v,"Latest quarter   •   "+money(report.real)+" output   /   "+money(report.exports)+" exports   /   "+str(report.jobs)+" jobs",18,GREEN)
 line(v,"Year-end cash" if done else "Projected closing cash",22,GOLD)
 line(v,money(close),44,WHITE,true)
 line(v,("Below the protected reserve by " if close<1500000 else "Available above the reserve    ")+money(abs(close-1500000)),20,GREEN if close>=1500000 else GOLD)
 bar(v,"Cash on hand",cash,3200000,GREEN)
 bar(v,"Protected reserve",1500000,3200000,GOLD)
 bar(v,"Closing cash",close,3200000,"82aee3")
 if not done:
  line(v,"Fiscal balance   "+money(f.net-f.fees)+"     •     Borrowing   "+money(f.issue),19)
  line(v,"September’s 600M note "+("was refinanced." if realm.get_var("Bond") else ("has been paid." if realm.s.turn>3 else "still falls due.")),19,GOLD)
 var w=column(701,110,608,600)
 if not done:
  line(w,"Where the money goes",30,GOLD,true)
  for row in [["Operations",f.operations],["Interest",f.interest],["Enacted measures",f.fees],["Debt redemption",f.due]]:
   bar(w,row[0],row[1],5000000,"7ca9b4")
 line(w,"Monthly statements",27,WHITE,true)
 line(w,"Cash after payments   •   Energy supply, demand and closing reserve",17,MUTED)
 for row in realm.s.months:
  line(w,"%s   %s    •    +%d  −%d   →   %d / 8"%[realm.MONTHS[row[0]-1],money(row[2]),row[4],row[5],row[6]],18)
 line(w,"Quarterly record",27,WHITE,true)
 if realm.s.ledger.is_empty(): line(w,"The first statement will arrive at the end of March.",18,MUTED)
 for i in realm.s.ledger.size():
  var row=realm.s.ledger[i]
  line(w,"Q%d    %s → %s    •    Measures %s"%[i+1,money(row[0]),money(row[3]),money(row[1])],18)

func gazette():
 shell("The Lyr Gazette")
 line(content,"King "+realm.s.king+"   /   Year of accession",25,GOLD,true)
 for item in realm.s.news: line(card(content),item,20)
 line(content,"January    /    "+realm.headlines.funeral,20)
 if realm.get_var("manifest"): line(content,"Cavo    /    Two seals found on the freight paperwork.",19)
 var e:Dictionary=realm.s.econ
 if not e.reports.is_empty():
  line(content,"The household page",27,GOLD,true)
  line(content,"At the Venn grocer’s, a nurse asks for half a loaf on credit." if e.food<5400 else "Venn’s grocer says families are keeping up with their weekly tabs.",20)
  line(content,"Food affordability %.1f / 100    •    Real pay %.1f    •    Confidence %d / 100"%[e.food*0.01,e.real_pay*0.01,e.confidence],18,GREEN)
 line(content,"Private diary",27,GOLD,true)
 if realm.get_var("engineer") or realm.get_var("depot") or realm.get_var("accounts"): line(content,"The alarm went off at seven. I gave Elin the recording. I should have done that years ago.",19)
 for pair in [["engineer","Grid engineer. Two extra reserve units at accession."],["depot","Depot dispatcher. One extra point of opening authority."],["accounts","Cooperative bookkeeper. One more deputy backed the opening package."],["key","Elin still has my key."],["estranged","Three years without calling. We started again over breakfast."],["carers","Elin and I took turns looking after Dad."],["listen","I gave Leda my number."],["command","I meant to lift the hold myself."],["family_first","Wednesdays belong to Elin."],["called","I switched Venn to the national reserve."],["generator","I sent Venn the port generator. The ferry crew had to cancel a sailing."],["lunch","Elin and I made up our Wednesday breakfast at lunch."],["breakfast","We kept our breakfast date."]]:
  if realm.get_var(pair[0]): line(content,pair[1],19)
 line(content,"Council dispatches",27,GOLD,true)
 for pair in [["River","Lantern"],["Inland","Coast"]]:
  var gap=realm.get_var(pair[0])-realm.get_var(pair[1])
  var who=pair[1] if gap>0 else pair[0]
  line(content,("%s and %s delegates are aligned."%pair if gap==0 else "%s delegates say they have been overlooked. Tal has lost %d votes over the dispute."%[who,abs(gap)]),19)
 line(content,"Court correspondence",27,GOLD,true)
 line(content,"Elin has offered to testify." if realm.get_var("witness") else ("Elin holds the original freight slip." if realm.get_var("copy") else "Elin kept a photograph of the slip."),19)
 line(content,"Tomas disagrees with some decisions. He still brings the household reports himself." if realm.get_var("Tomas")<0 else "Tomas has offered to go through the household accounts with you.",19)

func review2050():
 shell("Quarterly review")
 if realm.crisis_note()!="": line(content,realm.crisis_note(),19,GOLD)
 for k in realm.hearing_ids(): btn(content,"Still available   /   "+HEARINGS[k],begin.bind(k))
 var f=realm.forecast()
 line(content,"This quarter closes at "+money(f.close)+".",26,GOLD,true)
 line(content,"Receipts "+money(f.revenue)+"     •     Operations "+money(f.operations)+"     •     Interest "+money(f.interest)+"     •     Borrowing "+money(f.issue),19)
 line(content,"Measures due   "+money(f.fees)+"     /     Debt payment   "+money(f.due),20)
 for k in realm.s.signed:
  var r=realm.rules[k]
  if r[4]>0 and (r[6]==0 or realm.s.turn-realm.s.signed[k]<r[6]): line(content,r[0]+"    •    "+str(int(r[4]))+"M",19)
 if f.close<1500000: line(content,"Reserve breach. Three deputies will withdraw support.",20,GOLD)
 if realm.s.turn==1 and not realm.get_var("Fuel"): line(content,"Without fuel the hospital will transfer patients. Inland support will fall.",19,GOLD)
 if realm.get_var("guard_mandate"): line(content,"Varo controls the chamber doors. Tomas warns that a confidence defeat could cost you the throne.",19,GOLD)
 line(content,["January posts first. A February call pauses the calendar. March accounts close before the April hearing.","April through June will post before the July relief meeting.","July posts first. An August call interrupts the quarter. September accounts close before the October council.","October through December will post before the confidence vote."][realm.s.turn-1],18,MUTED)
 btn(content,"Close Q%d and continue"%realm.s.turn,close2050.bind(realm.s.turn),true)
 btn(content,"Keep deliberating",board)

func close2050(t:int):
 if not realm.run_months(t): return
 if realm.s.pending!="":
  if not realm.save_game(save_path+".auto"): notice="Checkpoint failed."
  begin(realm.s.pending)
 else: next_audience(t)

func next_audience(t:int):
 if t==4: board()
 else: begin(["","spring","summer","autumn"][t])

func save2050():
 notice="Saved locally." if realm.save_game(save_path) else "Save failed."
 board()

func resume(path:String=""):
 var saved=realm.read_save(path if path else save_path)
 if saved.is_empty():
  notice="Cannot read the 2050 save."
  menu()
  return
 realm.s=saved
 if realm.s.pending!="": begin(realm.s.pending)
 else: board()

func _unhandled_key_input(event):
 if OS.is_debug_build() and board_open and event.is_action_pressed("ui_cancel"): board()
 if OS.is_debug_build() and board_open and event.pressed and not event.echo and event.keycode==KEY_F8: inspect_state()

func inspect_state():
 shell("Debug inspector")
 line(content,"F8   /   Debug saves are marked. Changes apply immediately.",18,GOLD)
 for r in realm.s.econ.reports:
  line(content,"Q%d    •    Cash reconciliation   %s    •    Sector total %s"%[r.q,money(r.cash_change-r.balance-r.issue+r.principal),money(r.output.values().reduce(Crown.Economy.add,0))],18,GREEN)
 line(content,JSON.stringify(realm.s.flags),18)
 for key in ["Authority"]+realm.s.opinions.keys():
  btn(content,"%s     %d     /    +1"%[key,realm.get_var(key)],adjust.bind(key,1))
  btn(content,key+"    −1",adjust.bind(key,-1))
 btn(content,"Toggle Elin’s original document",adjust.bind("copy",1))
 for q in range(realm.s.turn+1,5):
  btn(content,"Simulate empty quarters to Q%d audience"%q,skip_debug.bind(q))

func skip_debug(q:int):
 realm.s.debug=true
 while realm.s.turn<q:
  if not realm.close_turn(realm.s.turn): return
 begin(["","","spring","summer","autumn"][q])

func adjust(key:String,n:int):
 realm.s.debug=true
 if key=="Authority": realm.s.pools.Authority=clampi(realm.get_var(key)+n,0,6)
 elif key=="copy": realm.set_flag(key,not realm.get_var(key))
 else: realm.shift(key,n)
 inspect_state()

func economy_view():
 shell("National economy")
 var e:Dictionary=realm.s.econ
 var v=column(42,107,590,610)
 var w=column(684,107,625,610)
 btn(v,"←   Treasury",treasury_view)
 line(v,"Annual nominal GDP   "+money(e.annual),26,GOLD,true)
 line(v,"Real growth %+.2f%%     •     Unemployment %.2f%%"%[e.growth*0.01,e.unemployment*0.01],19)
 line(v,"Inflation %.2f%%    •    Policy rate %.2f%%"%[e.inflation*0.01,e.rate*0.01],19)
 line(v,"Household purchasing power",27,GOLD,true)
 bar(v,"Food   %.1f / 100"%(e.food*0.01),e.food,10000,GREEN,true)
 bar(v,"Housing   %.1f / 100"%(e.housing*0.01),e.housing,10000,"8caedf",true)
 line(v,"Real pay index   %.2f     •     Confidence   %d / 100"%[e.real_pay*0.01,e.confidence],19)
 line(v,"Basket    /    Opening prices = 100",19,GOLD)
 for i in 5:
  line(v,["Food","Rent","Energy","Transport","Other"][i]+"     %.2f"%(e.prices[i]*0.01),18)
 if realm.s.calibration=="023": btn(w,"Explore 19 industries",industry_view)
 line(w,"Production and jobs",28,GOLD,true)
 var report:Dictionary={} if e.reports.is_empty() else e.reports.back()
 line(w,"Opening benchmark" if report.is_empty() else "Q%d    /    Real value added and jobs"%report.q,18,MUTED)
 for k in realm.model.sectors:
  var base:int=roundi(realm.model.sectors[k][0]*0.25)
  var y:int=base if report.is_empty() else report.output[k]
  line(w,"%s    %s    %+.1f%%    %.1fk jobs"%[k,money(y),100.0*y/base-100,e.jobs[k]*0.001],18)
 if not report.is_empty():
  line(v,"Low-income buying power   %.2f     /     Base 100"%(report.low_income*0.01),18,GREEN)
  line(w,"GDP deflator   %.2f   •   Real GDP "%(report.deflator*0.01)+money(report.real),18,GREEN)
  var grid= e.history.back()
  line(w,"Commercial power   %d domestic  /  %d imported"%[grid.domestic_power,grid.imported_power],18)
  line(w,"Import bill for power   "+money(grid.power_bill)+" per quarter at current mix",18,MUTED)
 line(w,"Trade and reserves",27,GOLD,true)
 var ex:int=report.get("exports",5000000)
 var im:int=report.get("imports",5400000)
 line(w,"Exports "+money(ex)+"   •   Imports "+money(im)+"   •   Net "+money(ex-im),18)
 line(w,"FX reserve "+money(e.reserves)+"   •   %.1f months of imports"%(3.0*e.reserves/im),18,GREEN)
 line(w,"Power interruptions reduce factory output and exports. Costlier imports feed into prices, then wages and tax receipts.",18,MUTED)

func accounts_view():
 shell("Public accounts")
 var e:Dictionary=realm.s.econ
 var v=column(40,109,592,602)
 var w=column(688,109,619,602)
 btn(v,"←   Treasury",treasury_view)
 var f:Dictionary=realm.forecast() if realm.s.turn<=4 else (e.reports.back() if e.reports.size() else {})
 if not f.is_empty():
  line(v,"Q%d   /   "%mini(4,realm.s.turn)+("Forecast" if realm.s.turn<=4 else "Posted"),24,GOLD,true)
  line(v,"Revenue   "+money(f.revenue),21,GREEN)
  for i in 5: line(v,["Income tax","Consumption tax","Business tax","Customs","Public dividends"][i]+"    "+money(f.tax[i]),18)
  line(v,"Operations   "+money(f.operations),21,GOLD)
  for i in 6: line(v,["Payroll","Benefits","Health and education","Defence","Energy support","Other"][i]+"    "+money(f.ops[i]),18)
  line(v,"Debt interest    "+money(f.interest),19)
 line(w,"Sovereign debt",30,GOLD,true)
 line(w,"Domestic   "+money(e.domestic)+"   •   External   "+money(e.foreign),20)
 line(w,"Debt / GDP   %.2f%%      •      Spread   %d bp"%[100.0*(e.domestic+e.foreign)/e.annual,e.spread],19)
 line(w,"Domestic notes coupon   "+money(e.coupon)+" per quarter",18)
 line(w,"Borrowing raises cash and debt. Repaying principal reduces both. Interest counts toward the deficit.",19,MUTED)
 for r in e.reports:
  var box=card(w)
  line(box,"Q%d    /    Fiscal balance   "%r.q+money(r.balance),19,GOLD)
  line(box,"Borrowing "+money(r.issue)+"    •    Redemption "+money(r.principal)+"    •    Cash change "+money(r.cash_change),18)
 if realm.s.turn<=4: btn(w,"Review fiscal proposals",council)

func industry_view():
 shell("Industry register")
 btn(content,"←   National economy",economy_view)
 var e:Dictionary=realm.s.econ
 var report:Dictionary={} if e.reports.is_empty() else e.reports.back()
 line(content,"Opening quarter estimates" if report.is_empty() else "Q%d   /   Real value added and employment"%report.q,20,GOLD)
 for k in realm.current.industries:
  var mix:Dictionary=realm.current.industries[k]
  var panel=card(content)
  line(panel,k+"    /    "+realm.current.sectors[k][5],25,GOLD,true)
  var output:Dictionary=report.get("detail",Crown.Economy.split_units(e.capacity[k],mix))
  var people:Dictionary=report.get("employment",Crown.Economy.split_units(e.jobs[k],mix))
  for child in mix:
   line(panel,"%s      %s      %d jobs"%[child,money(output[child]),people[child]],19)
