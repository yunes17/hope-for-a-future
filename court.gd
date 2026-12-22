extends "res://main.gd"
const HEARINGS={"caucus":"A committee afternoon","shoal":"The eastern claim","crossing":"The buoy line","fleet":"The last supply run","bread":"The relief road","whip":"Four undecided deputies"}
const Crown=preload("res://sim/crown.gd")
const Map=preload("res://province.gd")
var realm:=Crown.new()
var ink:InkStory
var lex:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/lexicon.json"))
var cables:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/cables.json"))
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

func regalia(emblem:bool):
 var trim=preload("res://regalia.gd").new()
 trim.emblem=emblem
 trim.mouse_filter=Control.MOUSE_FILTER_IGNORE
 if emblem: place(trim,244,30,64,45)
 else: place(trim,0,0,1360,819)

func menu():
 board_open=false
 clear()
 art(555,805)
 regalia(true)
 var v=column(48,95,478,685)
 line(v,"V A R E N N A      /      2 0 5 0",17,GOLD)
 line(v,"Hope for a Future",52,WHITE,true)
 line(v,"T H E   S U C C E S S I O N",16,GOLD)
 line(v,"\nThe flags above the harbour are at half-mast. Before the day is over, the royal seal will be yours.\n",21)
 btn(v,"Begin a reign    →",start,true)
 if FileAccess.file_exists(save_path): btn(v,"Continue  •  2050",resume)
 if FileAccess.file_exists(save_path+".auto"): btn(v,"Resume monthly checkpoint",resume.bind(save_path+".auto"))
 for suffix in ["",".auto"]:
  var old_build="user://hope030.json"+suffix
  if FileAccess.file_exists(old_build): btn(v,"Continue 0.3.0 "+("checkpoint" if suffix else "reign"),resume.bind(old_build))
  var prior_build="user://hope029.json"+suffix
  if FileAccess.file_exists(prior_build): btn(v,"Continue 0.2.9 "+("checkpoint" if suffix else "reign"),resume.bind(prior_build))
  var last_reign="user://hope028.json"+suffix
  if FileAccess.file_exists(last_reign): btn(v,"Continue 0.2.8 "+("checkpoint" if suffix else "reign"),resume.bind(last_reign))
  var previous_slot="user://hope027.json"+suffix
  if FileAccess.file_exists(previous_slot): btn(v,"Continue 0.2.7 "+("checkpoint" if suffix else "reign"),resume.bind(previous_slot))
  var preceding="user://hope026.json"+suffix
  if FileAccess.file_exists(preceding): btn(v,"Continue 0.2.6 "+("checkpoint" if suffix else "reign"),resume.bind(preceding))
  var recent="user://hope025.json"+suffix
  if FileAccess.file_exists(recent): btn(v,"Continue 0.2.5 "+("checkpoint" if suffix else "reign"),resume.bind(recent))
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
 line(v,notice if notice else "0.3.1    /    F11 toggles full screen in a separate window",17,MUTED)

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

const EVENTS={"cabinet_law":"Cabinet   /   Who owns the grid?","summit":"Mera   /   The freight summit","inauguration":"Daran   /   Opening day","law_review":"Cabinet   /   Letters from the districts"}
const INVITES={"kitchen_table":"Elin   /   The paper fish","heat_network":"Housing office   /   The night bus","sunday_home":"Elin   /   Sunday messages"}

func begin(k:String):
 if k in EVENTS and k not in realm.occasions(): return
 if k in INVITES and k!=realm.invitation(): return
 var person:=private_name(k)
 if person!="" and person!=realm.private_visit(): return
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

func season_letters(parent_control):
 var entries:=PackedStringArray()
 for item in realm.s.news:
  if item.contains("   ·   2050     "): entries.append(item)
  if entries.size()==3: break
 if entries.is_empty(): return
 entries.reverse()
 var book=card(parent_control)
 line(book,"The royal calendar",27,GOLD,true)
 for item in entries:
  var pair=item.split("   ·   2050     ",true,1)
  line(book,pair[0].to_upper(),16,GOLD)
  line(book,pair[1],18)
  book.add_child(HSeparator.new())

func read_page():
 clear()
 art(890,470)
 if realm.charter() and chapter in ["spring","summer","autumn"]: season_letters(column(919,169,412,605))
 var v=column(54,42,790,678)
 line(v,({"quay":"CAVO","bedside":"VENN","inauguration":"DARAN","summit":"MERA"}.get(chapter,"LYR"))+"    /    "+date().to_upper(),17,GOLD)
 var person:=private_name(chapter)
 var titles:Dictionary={"safeguards":"Who holds the keys?","ministers":"The early crossing","return_visit":"Sixteen signatures","february":"The ward phone","august":"The last ferry","quay":"The freight office","bedside":"The night shift","winter":"Wednesday morning","study":"The royal seal","spring":"The hearing","summer":"The heat wave","autumn":"The family accounts"}
 var heading:String=titles.get(chapter,EVENTS.get(chapter,INVITES.get(chapter,HEARINGS.get(chapter,""))))
 if person!="": heading=realm.cabinet[person].title
 line(v,heading,44,WHITE,true)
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
 var person:=private_name(chapter)
 if person!="":
  cabinet_view(person)
  return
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
 regalia(false)
 var v=column(38,20,1290,67)
 v.get_parent().size.x=700
 line(v,title+"    /    "+date(),32,WHITE,true)
 var tabs=["Kingdom","Briefing","Treasury","Council","Gazette","Codex","Save","Menu"]
 for i in tabs.size():
  fixed(38+i*132,749,124,52,tabs[i],[board,briefing,treasury_view,council,gazette,glossary,save2050,confirm_leave][i])
 if realm.s.turn<=4: fixed(1100,749,219,52,"Review quarter   →",review2050,true)
 var top=column(754,28,567,58)
 line(top,"Crown %d/%d    •    Energy %d/8    •    Govt %d/106    •    %s"%[realm.get_var("Authority"),realm.authority_cap(),realm.get_var("Energy"),realm.votes(),money(realm.get_var("Cash"))],18,GREEN)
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
 line(foot,"Select a district to read its report.    ✓   Measure enacted",18,MUTED)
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
  if realm.personal_post()!="":
   line(v,"Private correspondence",24,GOLD,true)
   line(v,realm.personal_post(),19)
  line(v,"The 2050 scenario ends here. Your record remains available.",18,MUTED)
  if realm.charter(): season_letters(v)
  btn(v,"Read the year’s headlines",gazette)
  return
 line(v,["The hospital hold","The supply hearing","Summer rationing","The confidence vote"][realm.s.turn-1],33,GOLD,true)
 btn(v,"Read the national briefing",briefing)
 for k in realm.occasions(): btn(v,EVENTS[k],begin.bind(k))
 if realm.invitation()!="": btn(v,INVITES[realm.invitation()],begin.bind(realm.invitation()))
 if realm.crisis_note()!="": line(v,realm.crisis_note(),18,GOLD)
 var port="The hold is lifted." if realm.get_var("Port") else "Release the transformer at Cavo by June."
 var repair="The installation is funded." if realm.get_var("Grid") else "The substation still needs 106 votes by September."
 if not realm.get_var("Port"): repair="The engineers need the transformer before they can cost the work." if realm.s.turn<=2 else "The summer delivery window closed without a release."
 var fuel="The ward has fuel for winter." if realm.get_var("Fuel") else "The ward needs emergency fuel."
 var debt="The note has been refinanced." if realm.get_var("Bond") else "A 600M payment falls due in September."
 line(v,[fuel+" "+port,port+" "+repair,debt+" "+repair,"Tal faces a confidence vote in December. Deep divisions between districts or faith councils cost him support."][realm.s.turn-1],20)
 if realm.s.calibration=="022": line(v,"Continuing with the original 0.2.2 balance and proposals.",17,GOLD)
 if realm.s.turn==1: line(v,"Energy reserve    /    Winter draws one unit each month in January and February. Emergency fuel adds one monthly through March.",18,GREEN)
 if realm.get_var("depot") and realm.s.turn==1: line(v,"Your depot experience helps you trace the hold to Cavo’s royal freight yard.",18,GREEN)
 if realm.get_var("venn_home"): line(v,"Venn’s ward staff remember you from the old kitchen.",18,GREEN)
 line(v,"District in focus    /    "+region,24,GOLD,true)
 line(v,lex[region],18,MUTED)
 btn(v,"Explore "+region,district.bind(region))
 if not realm.hearing_ids().is_empty():
  var current_key=realm.hearing_ids()[0]
  line(v,hearing_context[current_key],19)
  btn(v,"Council   /   "+HEARINGS[current_key],council)
 if realm.s.news.size(): line(v,realm.s.news[0],18,GREEN)

const desks={"Ownership":"Public stakes and privatisation","Migration":"Professional mobility and resettlement","Security":"Civilian protection and emergency command","Liberties":"Warrants and public information","Diplomacy":"Shipping agreements and port inspections","Education":"Technical college and applied research","Finance":"Debt, revenue and living costs","Industry":"Production and apprenticeships","Energy":"Power and water infrastructure","Transport":"Harbour and ferry operations","Health":"Hospitals and emergency care","Relief":"Shelter and household support","Government":"Household records and oversight","Defence":"Military mandates and supplies"}
const hearing_context={"caucus":"Tal has one committee afternoon. The finance minister, labour minister and faith councils each need it.","shoal":"Karsin has boarded a fishing boat. The foreign minister wants to discuss mediation and the repair berth.","crossing":"Buoys now block the survey lane. Fishing crews need to know whether to return. Discussing the options does not authorise war.","whip":"Delegates are asking about the second relief delivery. Tal has opened talks.","fleet":"The fleet’s winter supplies are uncertain. Read the defence assessment before allocating reserves.","bread":"Armed volunteers are stopping food deliveries. Local governors and faith groups disagree about how to reopen the road."}

func briefing():
 shell("National briefing")
 var domestic=column(40,105,618,612)
 var external=column(685,105,632,612)
 var ended:bool=realm.s.turn==5
 var tally:=realm.votes()
 var gap:=realm.friction("Coast","Inland")
 var faith:=realm.friction("River","Lantern")
 if realm.modern():
  line(domestic,"Public satisfaction    %d / 100"%realm.satisfaction(),24,GOLD,true)
  line(domestic,"Inland %+d   •   Coast %+d   •   River %+d   •   Lantern %+d"%[realm.get_var("Inland"),realm.get_var("Coast"),realm.get_var("River"),realm.get_var("Lantern")],18)
  line(domestic,"Household confidence plus regional and religious support, less division penalties. Positive standing with both faiths helps recruit volunteers.",17,MUTED)
  if realm.s.turn<=3:
   line(domestic,"July cooling routes need %d satisfaction and both faiths above zero for a volunteer crew. "%realm.volunteer_threshold()+("You have that support today." if realm.get_var("volunteers") else "Shared halls can help recruit both faiths."),18,GREEN)
 line(domestic,"Parliament   /   Whip’s estimate",25,GOLD,true)
 line(domestic,"%d confidence votes   •   106 required"%tally,22,GREEN)
 line(domestic,"Opening 109    /    Chamber %+d    /    Regional −%d    /    Faith −%d"%[realm.get_var("Chamber"),gap,faith],18)
 line(domestic,"The opposition can bring down Tal on the current count." if tally<106 else "Tal has a margin of %d. Individual bills can attract other deputies."%(tally-106),19)
 if realm.s.calibration!="022" and not realm.s.get("old_final",false):
  line(domestic,"Two points of difference are tolerated. Each further pair or part of a pair costs one vote, up to three per dispute.",17,MUTED)
 if not ended:
  if realm.s.calibration!="022":
   var pending:=PackedStringArray()
   for key in realm.visible_orders():
    if key in realm.s.signed or realm.house(key)!="Assembly": continue
    var vote:=realm.division(key)
    if vote.total<106: pending.append(realm.rules[key][0]+" (−%d)"%(106-vote.total))
   line(domestic,"Opposition watch   /   Bills short of a majority",21,GOLD,true)
   line(domestic,"All open bills have a projected majority." if pending.is_empty() else "   •   ".join(pending),18)
   if realm.get_var("yard_pact") and realm.s.turn<=2 and not realm.get_var("Training"): line(domestic,"Three yard votes depend on apprenticeship funding by June.",18,GOLD)
  if realm.get_var("guard_mandate"): line(domestic,"Varo controls the chamber. Losing confidence risks a military coup.",19,GOLD)
  if (realm.s.calibration!="022" and not realm.get_var("hearing_q%d"%realm.s.turn)): line(domestic,"One public hearing available for a bill with 103–105 votes.",18,GREEN)
  if "whip" in realm.hearing_ids(): line(domestic,"The whip can reopen negotiations over summer deliveries.",18,GREEN)
  if "bread" in realm.hearing_ids(): line(domestic,"District roadblocks reported. Joint relief teams can reopen negotiations.",18,GOLD)
 line(domestic,"Public mood   /   Household accounts",24,GOLD,true)
 line(domestic,"Household confidence %d/100   •   Unemployment %.1f%%"%[realm.get_var("confidence"),realm.get_var("unemployment")*0.01],19)
 for key in ["Inland","Coast","River","Lantern"]:
  line(domestic,"%s   /   %s (%+d)"%[key,mood(realm.get_var(key)),realm.get_var(key)],18)
 line(external,"Foreign ministry   /   East Sound",25,GOLD,true)
 if realm.s.calibration=="022":
  line(external,"Earlier campaign. No East Sound intelligence is available.",19)
 elif ended:
  line(external,realm.outcome(),19)
 else:
  var dispatch:=realm.dispatch_id()
  if dispatch!="":
   var cable:Array=cables[dispatch]
   line(external,cable[0],18,GREEN)
   line(external,"“"+cable[1]+"”",19)
  else: line(external,"No new dispatch this session.",19,MUTED)
  if realm.modern():
   line(external,"Diplomatic standing   /   Mera %+d"%realm.reputation(),22,GOLD)
   line(external,realm.karsin_response(),18)
   line(external,"Direct crew talks, mediation, a survey accord, fishing guarantees and inspections each add one. Naval procurement costs one and war costs two.",17,MUTED)
   line(external,"Replacement drives   •   "+("In service" if realm.delivered("Drives") else ("On order" if realm.get_var("Drives") else "No contract")),18)
   line(external,"Mobile battery   •   "+("Dispatched" if realm.get_var("battery_used") else ("Available in August" if realm.s.turn<=3 and realm.get_var("Battery") else "No scheduled deployment")),18)
   line(external,"Fleet readiness   %d of 3   •   Two needed for victory. Refit and drives cover the same boats."%realm.readiness(),18,GREEN)
  line(external,"Defence staff   /   Assessment",24,GOLD,true)
  line(external,"Patrol refit   •   "+(("In the yard until July" if realm.modern() and realm.s.turn==2 else "Complete") if realm.get_var("refit") else "No refit recorded"),19)
  var outlook:=realm.reserve_outlook()
  line(external,"Expected quarter close   •   %d/8 units before discretionary draws."%outlook.stock,18,GREEN)
  if not outlook.cuts.is_empty(): line(external,"Supply gaps expected in "+", ".join(outlook.cuts)+". Rolling cuts reduce output and cost one vote per month.",18,GOLD)
  if realm.revealed("Stores") and not realm.get_var("Stores"): line(external,"The Crown depot can supply two units. See Royal decrees under Defence before meeting the fleet.",18,GOLD)
  line(external,"Emergency reserve   •   %d of 8 units. A harbour restart or a fleet lift each uses two."%realm.get_var("Energy"),18)
  if realm.s.turn==4 and realm.get_var("Passage"):
   line(external,"August convoy   •   "+("Delivered" if realm.get_var("lit_port") else "Missed"),18)
  if realm.crisis_note()!="": line(external,realm.crisis_note(),18,GOLD)
  var close:int=realm.forecast().close
  line(external,"Treasury   /   Current orders",24,GOLD,true)
  line(external,"Projected close "+money(close)+"   •   Reserve "+money(1500000),19)
  if close<1500000: line(external,"A breach puts three votes at risk."+(" Bills improving the shortfall can attract four recovery votes." if realm.s.calibration!="022" else ""),18,GOLD)
 if not ended: btn(external,"Open council chambers",council)
 btn(external,"Explore the districts",board)

func compact(n:int)->String:
 var unit:=1.0
 var suffix:=""
 if absi(n)>=1000000000:
  unit=1000000000.0
  suffix="B"
 elif absi(n)>=1000000:
  unit=1000000.0
  suffix="M"
 elif absi(n)>=1000:
  unit=1000.0
  suffix="K"
 return String.num(n/unit,2).trim_suffix(".0")+suffix

func district(town:String,section:String="Overview"):
 region=town
 shell(town+"   /   District report")
 var d:=realm.profile(town)
 var nav=column(40,108,305,605)
 var body=column(385,108,930,605)
 line(nav,"DISTRICT ATLAS",16,GOLD)
 line(nav,town,37,WHITE,true)
 line(nav,"   ·   ".join(d.areas.keys()),18,MUTED)
 for label in ["Overview","Residents","Industry","Laws & orders"]:
  btn(nav,label,district.bind(town,label),false,section==label)
 btn(nav,"←   Kingdom",board)
 line(body,section,32,GOLD,true)
 if section=="Overview":
  var summary=HBoxContainer.new()
  summary.add_theme_constant_override("separation",14)
  body.add_child(summary)
  for item in [["Residents",int(d.population)*1000],["Jobs",d.jobs],["Quarterly output",d.output*1000]]:
   var tile=card(summary)
   tile.get_parent().size_flags_horizontal=SIZE_EXPAND_FILL
   line(tile,item[0],17,MUTED)
   var figure=line(tile,compact(item[1]),34,GOLD,true)
   figure.tooltip_text=digits(item[1])+(" crowns" if item[0]=="Quarterly output" else "")
  line(body,"Opening estimates   •   Output in crowns" if realm.s.econ.reports.is_empty() else "Q%d accounts   •   Output in crowns"%realm.s.econ.reports.back().q,17,MUTED)
  var dispatch=card(body)
  line(dispatch,"From "+town,24,GOLD,true)
  line(dispatch,d.after if realm.get_var(d.issue) else d.voice,21)
  if realm.s.turn==1:
   if town=="Cavo" and not realm.get_var("manifest"): btn(dispatch,"Listen to the quay foreman",begin.bind("quay"))
   if town=="Venn" and not realm.get_var("ward_call"): btn(dispatch,"Listen to Leda at the hospital",begin.bind("bedside"))
  line(body,d.stance,20)
  line(body,"%s sentiment    %s  (%+d)"%[d.bloc,mood(d.standing),d.standing],19,GREEN)
  if d.standing<0: line(body,"Residents want relief. "+("Check ferry capacity and harbour power." if d.bloc=="Coast" else "Review water access, housing and clinics."),18,GOLD)
 elif section=="Residents":
  var people=card(body)
  line(people,"2050 census   •   "+compact(int(d.population)*1000)+" residents",24,GOLD,true)
  for area in d.areas: line(people,area+"     "+compact(int(d.areas[area])*1000),19)
  bar(people,"%d%% urban     •     %d%% rural"%[d.urban,100-d.urban],d.urban,100,GREEN,true)
  line(people,"Under 18    %d%%     /     18–64    %d%%     /     65+    %d%%"%[d.young,100-d.young-d.older,d.older],19)
  bar(people,"River Fellowship    %d%%    •    Lantern Church    %d%%"%[d.river,100-d.river],d.river,100,GOLD,true)
  var seats=card(body)
  line(seats,"Assembly delegation",25,GOLD,true)
  bar(seats,"%d coalition   /   %d opposition"%[d.coalition,d.seats-d.coalition],d.coalition,d.seats,GREEN,true)
  line(seats,d.stance,19)
  line(seats,"Regional sentiment is shared across the bloc. Seats reflect the last election.",17,MUTED)
 elif section=="Industry":
  line(body,"Output in crowns   •   K thousand   /   M million   /   B billion",17,MUTED)
  var table=card(body)
  for row in [["Industry","Output","Jobs"]]+d.lines+[["Total",d.output,d.jobs]]:
   var h=HBoxContainer.new()
   table.add_child(h)
   for i in 3:
    var value=row[i]
    var cell=line(h,str(value) if value is String else compact(int(value)*(1000 if i==1 else 1)),20,GOLD if row[0] in ["Industry","Total"] else WHITE)
    cell.size_flags_horizontal=SIZE_EXPAND_FILL
    if i>0:
     cell.horizontal_alignment=HORIZONTAL_ALIGNMENT_RIGHT
     if not value is String: cell.tooltip_text=digits(int(value)*(1000 if i==1 else 1))
   table.add_child(HSeparator.new())
  line(body,"Activity is assigned to the operating district. Projects here may also benefit other districts.",18,MUTED)
 else:
  if realm.charter(): btn(body,"National law register    →",statutes)
  for institution in ["Royal decrees","Assembly"]:
   var subjects:=topics(institution,town)
   if subjects.is_empty(): continue
   var files=card(body)
   line(files,institution,24,GOLD,true)
   for topic in subjects:
    btn(files,topic+"     ·     "+str(realm.docket(institution,topic,town).size())+" files",council.bind(institution,topic,town))

func statutes():
 shell("Laws of the realm")
 line(content,"The Crown sponsors a bill. The Assembly needs 106 votes. A new law replaces its predecessor, and each bill may pass once.",19)
 for topic in ["Ownership","Education","Migration","Security","Liberties"]:
  var section=card(content)
  var key:=realm.statute(topic)
  line(section,topic,26,GOLD,true)
  line(section,realm.rules[key][0] if key!="" else {"Ownership":"Charging network under equal public and private ownership","Education":"Existing college fees","Migration":"Existing recognition and residency procedures","Security":"Protection assigned by the Speaker","Liberties":"Existing access and privacy rules"}[topic],20,GREEN)
  if key!="": line(section,realm.rules[key][3],18)
  if realm.s.turn<=4:
   for k in realm.current.laws:
    if realm.briefs[k][0]==topic and k not in realm.s.signed: btn(section,"Read proposal   /   "+realm.rules[k][0],dossier.bind(k))

func digits(amount:int)->String:
 var txt:=str(amount)
 var i:=txt.length()-3
 while i>0:
  txt=txt.insert(i,",")
  i-=3
 return txt

func mood(score:int)->String:
 if score<0: return "dissatisfied"
 if score>0: return "supportive"
 return "uncommitted"

func topics(body:String,town:String)->Array[String]:
 var result:Array[String]=[]
 for category in ["Ownership","Migration","Security","Liberties","Finance","Industry","Education","Energy","Transport","Health","Relief","Government","Diplomacy","Defence"]:
  if not realm.docket(body,category,town).is_empty(): result.append(category)
 return result

func private_name(k:String)->String:
 for person in realm.cabinet:
  if realm.cabinet[person].scene==k: return person
 return ""

func private_invitation(parent_control):
 var person:=realm.private_visit()
 if person=="": return
 var bio:Dictionary=realm.cabinet[person]
 var panel=card(parent_control)
 line(panel,"Private audience   /   "+bio.name,23,GOLD,true)
 line(panel,bio.invitation,19)
 if person=="Tarin": line(panel,"Available before the buoy line discussion.",17,GREEN)
 btn(panel,bio.title+"   →",begin.bind(bio.scene))

func cabinet_view(person:String=""):
 shell("Cabinet   /   Private papers")
 var available:=realm.private_visit()
 if person=="": person=available if available!="" else "Tal"
 var index_panel=column(40,108,360,605)
 var notes_panel=column(435,108,880,605)
 line(index_panel,"THE KING’S COPY",17,GOLD)
 for id in realm.cabinet:
  var entry:Dictionary=realm.cabinet[id]
  btn(index_panel,entry.name+("   •   Waiting" if id==available else ""),cabinet_view.bind(id),false,id==person)
 line(index_panel,"The dot marks a private invitation. These meetings are optional and do not advance the calendar.",17,MUTED)
 btn(index_panel,"←   Council chambers",council)
 var bio:Dictionary=realm.cabinet[person]
 line(notes_panel,bio.name+"    /    "+bio.office,27,GOLD,true)
 line(notes_panel,bio.aim,20)
 if available==person: private_invitation(notes_panel)
 var score:=realm.rapport(person)
 var tone:="Guarded" if score<0 else ("Candid" if score>=2 else "Professional")
 line(notes_panel,"Working relationship   •   "+tone,22,GREEN)
 if realm.sponsor("Notes")==person: line(notes_panel,"Elena can bring one independent to votes on borrowing and refinancing.",18)
 if realm.sponsor("Training")==person: line(notes_panel,"Rima can bring one independent to votes on apprenticeships and night clinics.",18)
 if person=="Tarin" and realm.get_var("crew_terms") and "crossing" in realm.hearing_ids(): line(notes_panel,"The crews’ return clause is available at the survey hearing.",18)
 var notes:=realm.recollections(person)
 if notes.is_empty(): line(notes_panel,"No decisions recorded together yet.",18,MUTED)
 for item in notes:
  line(notes_panel,("Concern    /    " if item[1]<0 else "Remembered    /    ")+item[2],18,MUTED if item[1]<0 else WHITE)

func council(body:String="Council",topic:String="",town:String=""):
 shell("Council chambers")
 var nav=column(40,105,314,612)
 var agenda=column(388,105,928,612)
 line(nav,"BUSINESS OF STATE",16,GOLD)
 for tab in ["Council","Royal decrees","Assembly"]:
  btn(nav,tab,council.bind(tab,"",town if tab!="Council" else ""),false,body==tab)
 if realm.s.calibration!="022": btn(nav,"Cabinet profiles",cabinet_view)
 if body=="Council":
  line(nav,"Reports",22,GOLD,true)
  if realm.charter(): btn(nav,"Laws of the realm",statutes)
  btn(nav,"National briefing",briefing)
  if realm.s.calibration in ["029","030","031"]: btn(nav,"National development",works_view)
  btn(nav,"Decision record",gazette)
  line(agenda,"The cabinet table",30,GOLD,true)
  line(agenda,"Hear ministers here. Royal decrees use the King’s authority. Assembly bills need 106 votes. Opening a file makes no commitment.",20)
  if realm.s.turn>4:
   line(agenda,realm.outcome(),20)
   return
  if realm.modern():
   for event_id in realm.occasions(): btn(agenda,EVENTS[event_id],begin.bind(event_id))
   line(agenda,"Authority refills to %d each quarter. National laws need royal sponsorship and an Assembly vote."%realm.authority_cap() if realm.charter() else "Authority recovers %d at quarter close, up to 6."%realm.recovery(),18,GREEN)
   if realm.invitation()!="": btn(agenda,INVITES[realm.invitation()],begin.bind(realm.invitation()))
  private_invitation(agenda)
  for key in realm.hearing_ids():
   var v=card(agenda)
   line(v,HEARINGS[key],24,GOLD,true)
   line(v,hearing_context[key],19)
   btn(v,"Hear the discussion",begin.bind(key))
  if not realm.get_var("briefed") and realm.s.turn<=2: btn(agenda,"The early ferry   /   Meet the finance and labour ministers",begin.bind("ministers"))
  elif realm.get_var("briefed") and not realm.get_var("followed") and realm.s.turn>=3: btn(agenda,"Apprentices   /   Receive Rima’s report from Cavo",begin.bind("return_visit"))
  if realm.s.turn==4 and not realm.get_var("security_set"): btn(agenda,"Threats to deputies   /   Hear the Speaker’s request",begin.bind("safeguards"))
  return
 var available:=topics(body,town)
 if town!="":
  btn(nav,"←   "+town+" report",district.bind(town))
  btn(nav,"All districts",council.bind(body))
 line(nav,"PORTFOLIOS",16,GOLD)
 for name_of_topic in available:
  btn(nav,name_of_topic+"    ·    "+str(realm.docket(body,name_of_topic,town).size()),council.bind(body,name_of_topic,town),false,name_of_topic==topic)
 line(agenda,body+("    /    "+town if town!="" else ""),30,GOLD,true)
 if body=="Assembly":
  line(agenda,"Tal has %d confidence votes. "%realm.votes()+("A bill can win independent support even when his government falls short of 106." if realm.s.calibration!="022" else "The original campaign uses this tally for every bill."),19)
  if realm.s.calibration!="022": line(agenda,"Each quarter, one close bill can receive a public hearing. Three independent deputies will back that bill alone.",18,GREEN)
 else:
  line(agenda,"The royal seal needs no parliamentary vote. The Treasury still checks available funds and existing appropriations.",19)
 if topic not in available:
  line(agenda,"Choose a portfolio",26,WHITE,true)
  for item in available:
   btn(agenda,item+"    /    "+desks[item],council.bind(body,item,town))
  if available.is_empty(): line(agenda,"No files in this jurisdiction for the current selection.",19,MUTED)
  return
 line(agenda,topic,24,WHITE,true)
 for k in realm.docket(body,topic,town):
  var r=realm.rules[k]
  var tile=card(agenda)
  line(tile,r[1]+("    /    Enacted Q"+str(realm.s.signed[k]) if k in realm.s.signed else "    /    Through Q"+str(int(r[7]))),17,GREEN)
  line(tile,r[2],19)
  btn(tile,r[0]+"    →    Read background",dossier.bind(k,false,town))

func dossier(k:String,terms:bool=false,town:String=""):
 if not realm.revealed(k):
  council()
  return
 var r=realm.rules[k]
 var brief=realm.briefs[k]
 var body:=realm.house(k)
 shell(r[0])
 var v=column(42,110,710,600)
 line(v,body+"   /   "+brief[0]+"   /   "+r[1],19,GOLD)
 line(v,"How this reached your desk",29,WHITE,true)
 line(v,brief[1],21)
 line(v,r[2],19,MUTED)
 if k in realm.current.laws:
  var active_id:=realm.statute(brief[0])
  line(v,"Royal sponsorship   •   %d authority   /   106 votes"%int(r[5]),19,GOLD)
  if k in realm.s.signed: line(v,"In force" if active_id==k else "Replaced by "+realm.rules[active_id][0],19,GREEN)
  elif active_id!="": line(v,"Replaces "+realm.rules[active_id][0]+". The old operating effect ends immediately.",18,GOLD)
  btn(v,"View laws of the realm",statutes)
 if k in realm.current.projects:
  line(v,realm.works_note(k),19,GREEN)
 if realm.modern() and k not in realm.s.signed and realm.reaction(k)!="":
  line(v,"On approval   •   "+realm.reaction(k),18,GREEN)
 if k in ["Drives","Battery"]:
  line(v,"Delivery   •   "+realm.SEASONS[int(realm.s.signed.get(k,realm.s.turn))]+" 2050",18,GREEN)
 if k in realm.current.projects:
  if k in realm.s.signed and realm.opens(k)<=realm.s.turn: line(v,realm.current.projects[k].opening,19)

 if k not in realm.s.signed:
  line(v,"If you wait",24,GOLD,true)
  line(v,brief[2],19)
  line(v,"Last opportunity    /    Q%d 2050"%int(r[7]),18,MUTED)
 btn(v,"←   "+body+"    /    "+brief[0],council.bind(body,brief[0],town))
 btn(v,"Read the "+r[1]+" district report",district.bind(r[1]))
 var panel=card(column(798,110,515,600))
 if k in realm.s.signed:
  line(panel,"Enacted in Q%d"%realm.s.signed[k],24,GOLD,true)
  line(panel,r[9],20)
  line(panel,r[3],19)
  return
 if not terms:
  line(panel,"Council advice",25,GOLD,true)
  line(panel,r[3],20)
  var voice:=realm.minister_advice(k)
  if voice!="": line(panel,voice,18,GREEN)
  if k=="Port" and realm.get_var("depot"): line(panel,"Your depot records confirm the serial number.",18,GREEN)
  btn(panel,"Read cost and terms   →",dossier.bind(k,true,town))
  return
 var forecast:=realm.forecast(k)
 var change:int=forecast.close-realm.forecast().close
 line(panel,"Cash this quarter   "+("+" if change>0 else "")+money(change),22,GOLD)
 line(panel,"Projected close    "+money(forecast.close),19)
 if k in realm.current.laws:
  line(panel,"Royal sponsorship   •   %d authority"%int(r[5]),18,GOLD)
  if k in ["Buy","Sell"]: line(panel,"Asset transfer   "+money(forecast.assets)+"   /   legal fee 10M",18)
 if r[4]>0 and k not in ["Buy","Sell"]:
  line(panel,("%dM implementation cost, paid once"%int(r[4])) if k in realm.current.laws else "%dM per quarter   /   "%int(r[4])+("Through December" if r[6]==0 else "%d quarter(s)"%int(r[6])),18)
 if k=="Notes": line(panel,"Next coupon   "+money(roundi(1200000*(realm.s.econ.rate+realm.s.econ.spread)/40000.0))+" per quarter",18,GOLD)
 if body=="Assembly":
  var poll:=realm.division(k)
  line(panel,"%d votes   /   106 required"%poll.total,23,GOLD,true)
  line(panel,"Government base %d    •    %s +%d"%[poll.base,brief[4],poll.bloc],18)
  if poll.sponsor!="": line(panel,poll.sponsor+"   /   Independent endorsement   +1",18,GREEN)
  if poll.rescue: line(panel,"Reserve recovery agreement   +4",18,GREEN)
  if poll.hearing: line(panel,"Public hearing   +3",18,GREEN)
  if realm.can_hear(k):
   line(panel,"Three independents will support this bill if its terms are heard in public. This uses the quarter’s only hearing. You can still defer the vote.",18)
   btn(panel,"Hold public hearing   /   +3",hold_hearing.bind(k,town))
  elif poll.total<106: btn(panel,"See parliamentary outlook",briefing)
 else:
  line(panel,"Requires %d royal authority. No Assembly vote."%int(r[5]),19)
 var why:=realm.blocked(k)
 if why=="" and k in realm.current.projects:
  var plan:=realm.winter_plan(k)
  line(v,"December estimate with this project   •   "+money(plan.cash),18,GOLD)
  line(v,"Includes later payments. Assumes no more orders or emergency draws.",17,MUTED)
  if plan.cash<1500000: line(v,"Below reserve. Review financing in the Assembly.",18,GOLD)
 if why: line(panel,why,19,GOLD)
 else: btn(panel,"Put to a vote" if body=="Assembly" else "Affix the royal seal",enact.bind(k),true)
 btn(panel,"←   Council advice",dossier.bind(k,false,town))

func hold_hearing(k:String,town:String):
 realm.hear(k)
 dossier(k,true,town)

func enact(k:String):
 var changes:=realm.reaction(k) if realm.modern() else ""
 if realm.trigger_decree(k):
  region=realm.rules[k][1]
  notice="Approved   •   "+(changes if changes!="" else realm.rules[k][0])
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
 if realm.s.calibration in ["029","030","031"]: btn(v,"National development and winter outlook",works_view)
 btn(v,"Revenue, spending and debt    →",accounts_view)
 if realm.s.calibration!="022":
  line(v,"Peacetime target   /   December",21,GOLD)
  line(v,"Keep 106 votes and 1,500M in reserve without going to war. "+("Meet any two targets" if realm.growth_goal()==2 else "Meet all three targets")+" — 20,850M real output, 5,080M exports and 7,750,000 jobs.",18)
  if not realm.s.econ.reports.is_empty():
   var report:Dictionary=realm.s.econ.reports.back()
   line(v,"Latest quarter   •   "+money(report.real)+" output   /   "+money(report.exports)+" exports   /   "+digits(report.jobs)+" jobs",18,GREEN)
 line(v,"Year-end cash" if done else "Projected closing cash",22,GOLD)
 line(v,money(close),44,WHITE,true)
 line(v,("Below the protected reserve by " if close<1500000 else "Available above the reserve    ")+money(abs(close-1500000)),20,GREEN if close>=1500000 else GOLD)
 bar(v,"Cash on hand",cash,3200000,GREEN)
 bar(v,"Protected reserve",1500000,3200000,GOLD)
 bar(v,"Closing cash",close,3200000,"82aee3")
 if not done:
  if f.assets: line(v,"Ownership transfer   "+money(f.assets),18,GOLD)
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
 for pair in [["engineer","Grid engineer. Two extra reserve units at accession."],["depot","Depot dispatcher. One extra point of authority."],["accounts","Cooperative bookkeeper. One more deputy backed the opening package."],["key","Elin still has my key."],["estranged","Three years without calling. We started again over breakfast."],["carers","Elin and I took turns looking after Dad."],["listen","I gave Leda my number."],["command","I meant to lift the hold myself."],["family_first","Wednesdays belong to Elin."],["called","I switched Venn to the national reserve."],["generator","I sent Venn the port generator. The ferry crew had to cancel a sailing."],["lunch","Elin and I made up our Wednesday breakfast at lunch."],["breakfast","We kept our breakfast date."]]:
  if realm.get_var(pair[0]): line(content,pair[1],19)
 line(content,"Council dispatches",27,GOLD,true)
 for pair in [["River","Lantern"],["Inland","Coast"]]:
  var gap=realm.get_var(pair[0])-realm.get_var(pair[1])
  var who=pair[1] if gap>0 else pair[0]
  line(content,("%s and %s delegates are aligned."%pair if gap==0 else "%s delegates say they have been overlooked. The dispute costs %d votes."%[who,realm.friction(pair[0],pair[1])]),19)
 line(content,"Court correspondence",27,GOLD,true)
 line(content,"Elin has offered to testify." if realm.get_var("witness") else ("Elin holds the original freight slip." if realm.get_var("copy") else "Elin kept a photograph of the slip."),19)
 line(content,"Tomas disagrees with some decisions. He still brings the household reports himself." if realm.get_var("Tomas")<0 else "Tomas has offered to go through the household accounts with you.",19)

func review2050():
 shell("Quarterly review")
 for k in realm.occasions(): btn(content,EVENTS[k],begin.bind(k))
 if realm.private_visit()!="":
  var invitation:Dictionary=realm.cabinet[realm.private_visit()]
  btn(content,"Optional audience   /   "+invitation.name+"   •   "+invitation.title,cabinet_view.bind(realm.private_visit()))
 if realm.crisis_note()!="": line(content,realm.crisis_note(),19,GOLD)
 for k in realm.hearing_ids():
  line(content,hearing_context[k],18,MUTED)
  btn(content,"Still available   /   "+HEARINGS[k],begin.bind(k))
 if realm.s.calibration in ["029","030","031"]:
  var estimate:=realm.winter_plan()
  line(content,"December estimate   •   "+money(estimate.cash)+" if you issue no further orders and make no emergency draws.",19,GOLD)
  if estimate.cuts.size(): line(content,"Power cuts expected in "+", ".join(estimate.cuts)+". Check the energy portfolio.",19)
  btn(content,"Review development and winter targets",works_view)
 var f=realm.forecast()
 line(content,"This quarter closes at "+money(f.close)+".",26,GOLD,true)
 line(content,"Receipts "+money(f.revenue)+"     •     Operations "+money(f.operations)+"     •     Interest "+money(f.interest)+"     •     Borrowing "+money(f.issue),19)
 if f.assets: line(content,"Ownership transfer   "+money(f.assets),19,GOLD)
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
 if event.pressed and not event.echo and event.keycode==KEY_F11:
  if get_window().mode==Window.MODE_FULLSCREEN: get_window().mode=Window.MODE_WINDOWED
  else: get_window().mode=Window.MODE_FULLSCREEN
  get_viewport().set_input_as_handled()
  return
 if OS.is_debug_build() and board_open and event.is_action_pressed("ui_cancel"): board()
 if OS.is_debug_build() and board_open and event.pressed and not event.echo and event.keycode==KEY_F8: inspect_state()

func inspect_state():
 shell("Debug inspector")
 line(content,"F8   /   Debug saves are marked. Changes apply immediately.",18,GOLD)
 for r in realm.s.econ.reports:
  line(content,"Q%d    •    Cash reconciliation   %s    •    Sector total %s"%[r.q,money(r.cash_change-r.balance-r.issue+r.principal),money(r.output.values().reduce(Crown.Economy.add,0))],18,GREEN)
 if realm.s.calibration!="022":
  for person in realm.cabinet:
   line(content,"%s    /    rapport %+d    /    private meeting %s"%[person,realm.rapport(person),str(realm.met(person))],18)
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
 if key=="Authority": realm.s.pools.Authority=clampi(realm.get_var(key)+n,0,realm.authority_cap())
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
 if realm.s.calibration!="022": btn(w,"Explore 19 industries",industry_view)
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
  if r.get("assets",0): line(box,"Ownership transfer   "+money(r.assets),18,GOLD)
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
   line(panel,"%s      %s      %s jobs"%[child,money(output[child]),compact(people[child])],19)

func works_view():
 shell("National development")
 var projects=column(42,105,628,608)
 var winter=column(698,105,619,608)
 line(projects,"Lasting gains since January",26,GOLD,true)
 var levels:=realm.development()
 for key in levels:
  var link:Array=realm.Development.CHANNELS[key]
  line(projects,"%s   +%d     •     %s orders and capacity +%d%%"%[key,levels[key],link[0],levels[key]*link[1]],18,GREEN)
 line(projects,"The gains begin when sites open. Power cuts and blocked routes can still limit production.",18,MUTED)
 var ended:bool=realm.s.turn==5
 for k in realm.current.projects:
  if not realm.revealed(k): continue
  var box=card(projects)
  var row:Array=realm.rules[k]
  line(box,realm.house(k)+"   /   "+row[1],17,GOLD)
  line(box,row[0],23,WHITE,true)
  line(box,realm.works_note(k),18,GREEN)
  if k in realm.s.signed:
   if realm.opens(k)<=realm.s.turn: line(box,realm.current.projects[k].opening,19)
   else: line(box,"Under construction   •   %dM still due including this quarter"%[(realm.opens(k)-realm.s.turn)*row[4]],18)
  else:
   line(box,row[2],18)
   btn(box,"Read background and costs",dossier.bind(k))
 line(winter,"December results" if ended else "If you make no further orders",26,GOLD,true)
 var plan:=realm.winter_plan()
 var report:Dictionary=realm.s.econ.reports.back() if ended else plan.report
 var cash:int=realm.get_var("Cash") if ended else plan.cash
 if not ended:
  line(winter,"The estimate includes debt service and signed commitments. Calls, negotiations and emergency draws can change it.",18,MUTED)
  if plan.cuts.size(): line(winter,"Expected shortages   •   "+", ".join(plan.cuts),19,GOLD)
 line(winter,"Powerhouse   /   %d of 3 targets, need 2"%realm.growth_count(report),21,GOLD)
 for row in [["Real output",report.real,20850000],["Exports",report.exports,5080000],["Jobs",report.jobs,7750000]]:
  var jobs:bool=row[0]=="Jobs"
  line(winter,row[0]+"   "+(digits(row[1]) if jobs else money(row[1]))+"   /   "+(digits(row[2]) if jobs else money(row[2])),19,GREEN if row[1]>=row[2] else WHITE)
 line(winter,"Also required",21,GOLD)
 line(winter,"Closing cash   "+money(cash)+"   /   1,500M",19,GREEN if cash>=1500000 else GOLD)
 line(winter,"Current votes   %d   /   106 at year end"%realm.votes(),19)
 line(winter,"War mandate signed. Prosperity ending closed." if realm.get_var("Passage") else "Keep the peace through December.",18)
 if not ended:
  if cash<1500000: line(winter,"Check Assembly → Finance. Notes raise cash and add interest. Refinancing keeps the September debt outstanding.",18,GOLD)
  if realm.votes()<106: line(winter,"Check Briefing for regional disputes. Bill endorsements cannot save a confidence vote.",18,GOLD)
  btn(winter,"Return to council",council)
  btn(winter,"Review quarter",review2050)
 btn(winter,"Treasury",treasury_view)
