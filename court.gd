extends "res://ui/royal_view.gd"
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
 soundscape("harbour")
 art(555,805)
 regalia(true)
 var v=column(48,95,478,685)
 line(v,"V A R E N N A      ·      2 0 5 0",17,GOLD).horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 line(v,"Hope for a Future",52,WHITE,true).horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 line(v,"T H E   S U C C E S S I O N",16,GOLD).horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 line(v,"\nThe flags above the harbour are at half-mast. Before the day is over, the royal seal will be yours.\n",21)
 btn(v,"Begin a reign    →",turn_card.bind(0),true)
 if FileAccess.file_exists(save_path): btn(v,"Continue  •  2050",resume)
 if not checkpoints().is_empty(): btn(v,"Resume latest",recover)
 btn(v,"Turn sound on" if muted else "Mute sound",toggle_sound)
 btn(v,"Standard reading text" if reading_size>18 else "Larger reading text",func():
  reading_size=18 if reading_size>18 else 21
  menu())
 if not imports().is_empty() or checkpoints().size()>1: btn(v,"Other saves and older reigns",picker)
 btn(v,"Exit",get_tree().quit)
 line(v,notice if notice else "0.3.6    ·    F11 toggles full screen in a separate window",17,MUTED)


func checkpoints()->Array[String]:
 var paths:Array[String]=[]
 for suffix in [".auto",".auto.1",".auto.2"]:
  if FileAccess.file_exists(save_path+suffix): paths.append(save_path+suffix)
 return paths

func recover()->void:
 for path in checkpoints():
  if not realm.read_save(path).is_empty():
   resume(path)
   return
 notice="No readable checkpoint. Try a manual save."
 menu()

func imports()->Array[String]:
 var paths:Array[String]=[]
 for ver in range(35,29,-1):
  for suffix in ["",".auto"]:
   var path:String="user://hope0%d.json"%ver+suffix
   if FileAccess.file_exists(path): paths.append(path)
 return paths

func picker()->void:
 clear()
 var v=column(310,98,740,650)
 centered(v,"Saved reigns",true,GOLD)
 btn(v,"Back to menu",menu)
 for path in checkpoints()+imports():
  var data:=realm.read_save(path)
  if data.is_empty(): continue
  var source:String=path.get_file().replace("hope03","0.3.").replace(".json","")
  var label:String=source+"    ·    "+data.king+"    ·    "+realm.SEASONS[int(data.turn)-1]+" 2050"
  btn(v,label,import_note.bind(path,data))

func import_note(path:String,data:Dictionary)->void:
 clear()
 var v=column(310,130,740,550)
 var preview:=Crown.new()
 preview.s=data
 centered(v,preview.SEASONS[int(data.turn)-1]+" 2050    ·    "+data.king,true,GOLD)
 line(v,"Economic rules "+data.calibration+" stay in effect. Your original file is kept. Manual saves go to the current slot.")
 line(v,"Kes leases and licence appeals depend on the season and your meetings." if data.calibration=="032" else "Earlier rules keep their original choices. Start a new reign for the Kes contracts.")
 if preview.invitation()!="": line(v,"Invitation    ·    "+INVITES[preview.invitation()])
 btn(v,"Continue reign",resume.bind(path),true)
 btn(v,"Back",picker)

func opening_call()->void:
 last_values=[]
 realm=Crown.new()
 region="Venn"
 notice=""
 begin("phone")

func start():
 last_values=[]
 realm=Crown.new()
 region="Venn"
 notice=""
 begin("winter")

const EVENTS={"photograph":"Palace press office   ·   The hangar photograph","last_bus":"Leda   ·   The last bus home","last_bus_return":"Leda   ·   Six months later","cabinet_law":"Cabinet   /   Who owns the grid?","summit":"Mera   /   The freight summit","inauguration":"Daran   /   Opening day","law_review":"Cabinet   /   Letters from the districts"}
const INVITES={"kitchen_table":"Elin   /   The paper fish","heat_network":"Housing office   /   The night bus","sunday_home":"Elin   /   Sunday messages"}

func begin(k:String):
 if k=="tal_check" and (realm.s.turn>4 or realm.get_var("tal_q%d"%realm.s.turn)): return
 if k in EVENTS and k not in realm.occasions(): return
 if k in INVITES and k!=realm.invitation(): return
 var person:=private_name(k)
 if person!="" and person!=realm.private_visit(): return
 if k in HEARINGS and k not in realm.hearing_ids(): return
 if DisplayServer.get_name()!="headless" or save_path!=Crown.SLOT:
  realm.s.resume_scene=k
  if not realm.save_game(save_path+".auto"): notice="Could not write autosave."
  realm.s.erase("resume_scene")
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

func wrap_tip(definition:String)->String:
 var rows:=PackedStringArray()
 var row:=""
 for word in definition.split(" "):
  if row.length()+word.length()>43:
   rows.append(row)
   row=""
  row+=(" " if row!="" else "")+word
 rows.append(row)
 return "\n".join(rows)

var definition_card:PanelContainer

func hide_definition(_term:Variant=null)->void:
 if is_instance_valid(definition_card):
  definition_card.hide()
  definition_card.queue_free()
  definition_card=null

func show_definition(term:String)->void:
 hide_definition()
 if not lex.has(term): return
 definition_card=PanelContainer.new()
 var surface:StyleBoxFlat=style("071320",14)
 surface.border_color=Color(GOLD)
 definition_card.add_theme_stylebox_override("panel",surface)
 definition_card.mouse_filter=Control.MOUSE_FILTER_IGNORE
 var label:=Label.new()
 label.text=term+"\n"+wrap_tip(lex[term])
 label.add_theme_color_override("font_color",Color("fff8dc"))
 label.mouse_filter=Control.MOUSE_FILTER_IGNORE
 definition_card.add_child(label)
 add_child(definition_card)
 definition_card.reset_size()
 var pointer:=get_local_mouse_position()
 var bounds:=definition_card.size
 var y:=pointer.y+24 if pointer.y+24+bounds.y<815 else pointer.y-bounds.y-16
 definition_card.position=Vector2(clampf(pointer.x-36,8,1352-bounds.x),maxf(6,y))

var terms_rx:=RegEx.create_from_string("\\b("+"|".join(lex.keys())+")\\b")
var cases:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/debate.json"))
var owners:Dictionary={}
var scenes:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://content/scenes.json"))

func prose(v,body:String):
 if body.contains("\n"):
  for part in body.split("\n",false): prose(v,part)
  return
 body=clean(body)
 var l=RichTextLabel.new()
 l.add_theme_color_override("default_color",Color(WHITE))
 l.fit_content=true
 l.mouse_filter=Control.MOUSE_FILTER_STOP
 l.meta_underlined=true
 l.meta_hover_started.connect(show_definition)
 l.meta_hover_ended.connect(hide_definition)
 l.mouse_exited.connect(hide_definition)
 l.visibility_changed.connect(hide_definition)
 l.scroll_active=false
 l.add_theme_font_override("normal_font",BODY)
 l.add_theme_font_size_override("normal_font_size",reading_size)
 l.add_theme_constant_override("line_separation",5)
 v.add_child(l)
 var rx=terms_rx
 var pos=0
 for hit in rx.search_all(body):
  l.add_text(body.substr(pos,hit.get_start()-pos))
  var word=hit.get_string()
  l.push_color(Color("b3eee0"))
  l.push_meta(word)
  l.add_text(word)
  l.pop()
  l.pop()
  pos=hit.get_end()
 l.add_text(body.substr(pos))

func season_letters(parent_control):
 var entries:=realm.news_for_year(2050).slice(0,3)
 if entries.is_empty(): return
 entries.reverse()
 var book=card(parent_control)
 line(book,"The royal calendar",27,GOLD,true)
 for pair in entries:
  line(book,pair[0].to_upper(),16,GOLD)
  line(book,pair[1],18)
  book.add_child(HSeparator.new())

const FACES={"Elin":0,"Leda":1,"Tomas":2,"Iven Tal":3}
var CONTEXT:Dictionary:
 get: return scenes.contexts

func dialogue(v:Control,text:String)->void:
 var previous_speaker:=""
 var stack:Control=v
 for raw in text.split("\n",false):
  var pair:=raw.strip_edges().split("::",true,1)
  var who:String=pair[0] if pair.size()==2 else ""
  var words:String=pair[-1].strip_edges()
  if words.is_empty(): continue
  if who=="":
   stack=v
  elif who!=previous_speaker or stack.get_child_count()>=3:
   stack=speaker_card(v,who,FACES.get(who,-1))
  prose(stack,words)
  previous_speaker=who

func read_page():
 clear()
 var kitchen:bool=chapter=="winter" and not (realm.get_var("listen") or realm.get_var("command") or realm.get_var("family_first"))
 var home:bool=kitchen or chapter in scenes.home
 var hearing:bool=chapter in scenes.hearing
 var harbour:bool=chapter in scenes.harbour
 var early:bool=kitchen and not (realm.get_var("engineer") or realm.get_var("depot") or realm.get_var("accounts"))
 var quiet:bool=early and (realm.get_var("kept_voice") or ink.current_choices.size()==2)
 soundscape("" if quiet else ("kettle" if home else ("assembly" if hearing else ("harbour" if harbour else ""))))
 if chapter=="kes_summer": scenery(preload("res://assets/music.png"))
 elif chapter in ["kes_winter","kes_autumn","kes_spring"]: scenery(preload("res://assets/kes.png"))
 elif home: scenery(KITCHEN)
 elif hearing or harbour:
  scenery(ART)
  for x in [-45,950]:
   var scene:=Panel.new()
   var skin:=StyleBoxTexture.new()
   skin.texture=portrait(5 if hearing else 4)
   scene.add_theme_stylebox_override("panel",skin)
   place(scene,x,0,455,820)
 else: scenery(ART)
 var seasonal:bool=realm.charter() and chapter in ["spring","summer","autumn"] and not realm.news_for_year(2050).is_empty()
 var sheet:=frame_at(223,165,914,637,"091524f5","94764a")
 var v=column(256,235,848,548)
 v.get_parent().bottom_replies=true
 var person:=private_name(chapter)
 var titles:Dictionary=scenes.titles
 var heading:String=titles.get(chapter,EVENTS.get(chapter,INVITES.get(chapter,HEARINGS.get(chapter,""))))
 if person!="": heading=realm.cabinet[person].title
 var cap=column(254,178,852,54)
 centered(cap,heading+"   ·   "+date(),true,GOLD)
 v.get_parent().fit_dialogue(sheet,cap.get_parent())
 var context:String=CONTEXT.get(chapter,"")
 if chapter=="winter" and not kitchen: context="Lyr Palace    ·    The memorial breakfast"
 if chapter=="study" and (realm.get_var("copy") or realm.get_var("private")): context="The prime minister’s first audience    ·    Winter fuel"
 if person!="": context=realm.cabinet[person].name+"   ·   "+realm.cabinet[person].office
 if context!="":
  centered(v,context,false,MUTED)
  v.add_child(HSeparator.new())
 dialogue(v,story_text.replace("ROYALTITLE",royal_title()).replace("ROYALTHEY",["he","she","they"][int(realm.s.get("identity",0))]).replace("KINGNAME",realm.s.king))
 if seasonal:
  var record=column(256,235,848,548)
  season_letters(record)
  var letters:Control=record.get_parent()
  move_child(letters,v.get_parent().get_index())
  letters.modulate.a=0
  letters.process_mode=Node.PROCESS_MODE_DISABLED
  var switcher=fixed(1140,746,212,54,"Quarter letters",func():
   v.get_parent().visible=not v.get_parent().visible
   if v.get_parent().visible: v.get_parent().resize_dialogue()
   else:
    sheet.position.y=165
    sheet.size.y=637
    cap.get_parent().position.y=178
   letters.modulate.a=0 if v.get_parent().visible else 1
   get_node("CalendarToggle").text="Quarter letters" if v.get_parent().visible else "Back to conversation"
   letters.process_mode=Node.PROCESS_MODE_DISABLED if v.get_parent().visible else Node.PROCESS_MODE_INHERIT)
  switcher.name="CalendarToggle"
 v.get_parent().name="Conversation"
 var replies:=VBoxContainer.new()
 replies.name="Replies"
 replies.size_flags_vertical=SIZE_EXPAND_FILL
 replies.alignment=BoxContainer.ALIGNMENT_END
 v.add_child(replies)
 replies.add_theme_constant_override("separation",6)
 replies.add_child(HSeparator.new())
 if ink.current_choices.is_empty():
  var caption={"february":"Close February and March  →  April hearing","august":"Close August and September  →  October council","spring":"Open the April session","summer":"Open the July session","autumn":"Open the October session"}.get(chapter,"Continue    →")
  if chapter in BRIDGES:
   btn(replies,BRIDGES[chapter][1],begin.bind(BRIDGES[chapter][0]),true)
  else: btn(replies,caption,finish_chapter,true)
 else:
  if chapter=="study" and ink.current_choices.size()==2 and (realm.get_var("private") or realm.get_var("copy")):
   var fuel:=realm.policy("Fuel")
   line(replies,"Royal order    ·    %dM delivery    ·    %d authority"%[fuel.cost,fuel.authority],18,GOLD)
  for i in ink.current_choices.size():
   var reply:Button=btn(replies,ink.current_choices[i].text,choose.bind(i))
   reply.alignment=HORIZONTAL_ALIGNMENT_LEFT
   var quiet_style:StyleBoxFlat=style("172a3d",10)
   quiet_style.set_border_width_all(0)
   quiet_style.border_width_left=2
   quiet_style.border_color=Color("537a77")
   reply.add_theme_stylebox_override("normal",quiet_style)
 footer()

func footer():
 fixed(18,746,197,54,"Return to menu",confirm_leave)
 fixed(18,682,197,54,"Codex",glossary)

func choose(i:int):
 ink.choose_choice_index(i)
 advance()

const BRIDGES={"study":["kes_winter","Return the call to Kes"],"spring":["kes_spring","Meet the two bidders"],"summer":["kes_summer","Go home for Sunday"],"autumn":["kes_autumn","Inspect the hangar at Kes"]}

func finish_chapter():
 if chapter=="december_call":
  if not realm.save_game(save_path+".auto"): notice="Could not save the closing audience."
  board()
  return
 if chapter=="phone":
  begin("winter")
  return
 var person:=private_name(chapter)
 if person!="":
  cabinet_view(person)
  return
 if chapter in ["last_bus","last_bus_return"]:
  council()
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
  soundscape("")
  scenery(ART)
  frame_at(221,80,918,603,"101e31")
  var v=column(285,132,790,515)
  line(v,"ACCESSION    /    JANUARY 2050",17,GOLD)
  line(v,"The proclamation",44,WHITE,true)
  prose(v,"The clerk has left one line blank. “Your mother kept her own name when she took the throne. Write yours here as you want it read before the Assembly.”")
  var field=LineEdit.new()
  field.accessibility_name="Your name on the proclamation"
  field.tooltip_text=field.accessibility_name
  field.max_length=40
  field.text=realm.s.king
  field.custom_minimum_size.y=56
  v.add_child(field)
  var title_choice=OptionButton.new()
  title_choice.accessibility_name="Royal title and pronouns"
  title_choice.tooltip_text=title_choice.accessibility_name
  for option in ["King   ·   he and him","Queen   ·   she and her","Sovereign   ·   they and them"]: title_choice.add_item(option)
  title_choice.custom_minimum_size.y=52
  v.add_child(title_choice)
  field.grab_focus()
  field.select_all()
  btn(v,"Sign and join Elin in the study",func():
   realm.s.identity=title_choice.selected
   realm.s.king=field.text.strip_edges() if field.text.strip_edges() else "Sam"
   begin("study"),true)
  footer()
 else:
  board()

func royal_title()->String:
 return ["King","Queen","Sovereign"][int(realm.s.get("identity",0))]

func date()->String:
 if realm.s.pending!="": return realm.s.pending.capitalize()+" 2050"
 return realm.SEASONS[realm.s.turn-1]+" 2050"

func glossary():
 var d=AcceptDialog.new()
 d.title="Royal almanac    ·    Varenna, 2050"
 add_child(d)
 var pages=preload("res://ui/folio.gd").new()
 d.add_child(pages)
 var v=pages.rows
 for k in lex:
  line(v,k,24,GOLD,true)
  var entry:String=lex[k]
  if k=="Authority" and not realm.charter(): entry="This earlier reign recovers %d authority per quarter up to six."%realm.recovery()
  line(v,entry+"\n",19)
 d.confirmed.connect(d.queue_free)
 d.popup_centered(Vector2i(750,620))

var last_values:Array=[]
var shifts:Array=[]

func shell(title:String):
 board_open=true
 clear()
 regalia(false)
 soundscape("harbour" if title=="Kingdom of Varenna" else "")
 var v=column(38,6,550,80)
 line(v,title+"    ·    "+date(),32,WHITE,true).horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 var tabs=["Kingdom","Council","Treasury","Briefing","Gazette"]
 for i in tabs.size():
  var tab:Button=fixed(38+i*190,749,177,52,tabs[i],[board,council,treasury_view,briefing,gazette][i])
  if i==1 and not pending_items().is_empty():
   tab.text="Council   !"
   tab.tooltip_text="\n".join(pending_items())
   tab.accessibility_name="Council. "+tab.tooltip_text
  if title.contains(tabs[i]) or (i==3 and title=="National briefing"):
   tab.add_theme_stylebox_override("normal",style("24524f",9))
 for i in 3:
  var icon:Button=fixed(1150+i*59,18,52,52,"",[glossary,save2050,confirm_leave][i])
  icon.tooltip_text=["Codex","Save","Menu"][i]
  icon.accessibility_name=icon.tooltip_text
  var glyph:=Mark.new(icon.tooltip_text)
  icon.add_child(glyph)
  glyph.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 if realm.s.turn<=4: fixed(1051,749,269,52,"Review quarter   →",review2050,true)
 var top=column(590,11,549,76)
 var values:Array=[realm.get_var("Authority"),realm.get_var("Energy"),realm.votes(),realm.get_var("Cash")]
 if values!=last_values:
  shifts=[]
  for i in 4:
   var delta:int=values[i]-last_values[i] if last_values.size()==4 else 0
   shifts.append("" if delta==0 else ("  (%+d)"%delta if i<3 else "  ("+("+" if delta>0 else "")+money(delta)+")"))
  last_values=values
 var supply:=centered(top,"Authority %d of %d     ·     Energy %d of 8"%[values[0],realm.authority_cap(),values[1]],false,MUTED)
 var cash:=centered(top,"%d votes, 106 to pass     ·     Treasury %s"%[values[2],money(values[3])],false,GREEN)
 supply.mouse_filter=Control.MOUSE_FILTER_STOP
 cash.mouse_filter=Control.MOUSE_FILTER_STOP
 supply.tooltip_text="Royal authority refills each quarter."+shifts[0]+"\nEnergy is emergency stock."+shifts[1]
 cash.tooltip_text="Confidence in the government"+shifts[2]+"\nAvailable cash, in millions"+shifts[3]
 content=column(39,105,1280,613)

func board():
 shell("Kingdom of Varenna")
 var m=Map.new()
 place(m,40,92,832,520)
 m.focused=region
 m.chosen.connect(district)
 m.configure(realm)
 var foot=column(40,632,833,94)

 line(foot,notice if notice else royal_title()+" "+realm.s.king+"    /    "+("Year in review" if realm.s.turn==5 else "Quarter "+str(realm.s.turn)+"   ·   Choose a district  "),18,GOLD)
 centered(foot,"Venn   ·   "+m.hospital+"      Cavo   ·   "+("Released" if m.released else "Held")+"      East Sound   ·   "+m.sound,false,MUTED)
 notice=""
 var v=column(895,113,425,600)
 if realm.s.turn==5:
  line(v,"December   /   After the final division",18,MUTED)
  line(v,"The year in review",32,GOLD,true)
  btn(v,"Looking ahead to 2051",horizon)
  for paragraph in realm.outcome().split("\n\n",false): line(v,paragraph,21)
  line(v,"What people remember",25,GOLD,true)
  line(v,"Nela kept the cancelled sailing on the ferry timetable in pencil. That was the night Venn borrowed her generator." if realm.get_var("generator") else ("Leda remembers the night the reserve came on. The ferry still ran." if realm.get_var("called") else "The workshop at Kes still keeps a copy of Mara’s last order."))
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
 var local:=realm.profile(region)
 var selector:=HBoxContainer.new()
 v.add_child(selector)
 var previous=btn(selector,"←",focus_district.bind(-1))
 previous.custom_minimum_size.x=66
 var heading:=centered(selector,region,true,GOLD)
 heading.size_flags_horizontal=SIZE_EXPAND_FILL
 heading.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
 var forward=btn(selector,"→",focus_district.bind(1))
 forward.custom_minimum_size.x=66
 var summary=card(v)
 centered(summary,compact(int(local.population)*1000)+" residents",true,GREEN)
 centered(summary,"   ·   ".join(local.areas.keys()),false,MUTED)
 summary.add_child(HSeparator.new())
 centered(summary,compact(local.jobs)+" jobs    ·    "+compact(local.output*1000)+" output")
 centered(summary,"Economic activity in crowns",false,MUTED)
 var voice=card(v)
 centered(voice,"Local report",true,GOLD)
 line(voice,local.after if realm.get_var(local.issue) else local.voice)
 btn(v,"District profile",district.bind(region))
 if realm.s.calibration=="022": centered(v,"Original 0.2.2 rules",false,MUTED)

func horizon()->void:
 shell("Prospects for 2051")
 var panel=card(column(215,132,930,565))
 centered(panel,"At the turn of the year",true,GOLD)
 for item in realm.next_year().split("\n\n",false): line(panel,item)
 if realm.s.calibration=="032" and realm.s.turn==5:
  var outlook:=realm.forecast()
  centered(panel,"January to March    ·    Illustrative only",true,GOLD)
  line(panel,"Cash "+money(outlook.close)+" assuming unchanged receipts and rates, existing payments and no new orders.")
  line(panel,"Emergency stock %d after two winter draws and any grid supply. Household confidence held at %d."%[clampi(realm.get_var("Energy")-2+3*realm.get_var("Grid"),0,8),realm.s.econ.confidence])
 centered(panel,"End of the playable year    ·    No new orders have been posted.",false,MUTED)
 btn(panel,"Return to December",board)

func focus_district(delta:int)->void:
 var places:Array=realm.districts.keys()
 region=places[posmod(places.find(region)+delta,places.size())]
 board()

const desks={"Ownership":"Who owns the charging network","Migration":"Work permits and returning residents","Security":"Civilian protection and emergency command","Liberties":"Warrants and public information","Diplomacy":"Shipping agreements and port inspections","Education":"Technical college and applied research","Finance":"Debt, revenue and living costs","Industry":"Production and apprenticeships","Energy":"Power and water infrastructure","Transport":"Harbour and ferry operations","Health":"Hospitals and emergency care","Relief":"Shelter and household support","Government":"Household records and oversight","Defence":"Military mandates and supplies"}
const hearing_context={"caucus":"Tal has one committee afternoon. The finance minister, labour minister and faith councils each need it.","shoal":"Karsin has boarded a fishing boat. The foreign minister wants to discuss mediation and the repair berth.","crossing":"Buoys now block the survey lane. Fishing crews need to know whether to return. Discussing the options does not authorise war.","whip":"Delegates are asking about the second relief delivery. Tal has opened talks.","fleet":"The fleet’s winter supplies are uncertain. Read the defence assessment before allocating reserves.","bread":"Armed volunteers are stopping food deliveries. Local governors and faith groups disagree about how to reopen the road."}

const SUBJECTS=["Parliament","Households","Power","Foreign affairs","Defence","Treasury"]

func briefing(index:int=-99)->void:
 shell("National briefing")
 if index==-99:
  index=0
  if realm.get_var("truce") or realm.get_var("Passage"): index=3
  elif realm.s.turn<=4 and realm.forecast().close<1500000: index=5
 index=posmod(index,SUBJECTS.size())
 for i in SUBJECTS.size():
  fixed(65+206*i,116,195,52,SUBJECTS[i],briefing.bind(i),index==i)
 var ended:bool=realm.s.turn==5
 var result:Dictionary=realm.s.econ
 var summary:=""
 var explanation:=""
 var note:=""
 var stats:Array=[]
 match index:
  0:
   var tally:=realm.votes()
   var gap:=realm.friction("Coast","Inland")
   var faith:=realm.friction("River","Lantern")
   summary="Tal has a majority" if tally>=106 else "Tal needs %d more votes"%(106-tally)
   stats=[["Starting support","109"],["Assembly change","%+d"%realm.get_var("Chamber")],["Regional divide",str(-gap)],["Faith divide",str(-faith)]]
   explanation="Prime Minister Tal has %d votes. He needs 106 in December to stay in office. Individual bills can attract extra support."%tally
   note="The two regions and the two faith communities each have a say. A large gap in support costs Tal votes."
   if realm.get_var("guard_mandate"): note="General Varo controls access to the Assembly. If Tal loses, Varo could seize power."
   elif realm.s.calibration=="032" and realm.s.turn<=3: note="On a close bill, a hearing can bring three votes. A travel agreement can bring four at a cost next quarter. Neither changes Tal’s own majority."
   if ended: note=realm.constitutional_result()
  1:
   summary="What households can afford"
   stats=[["Public satisfaction",str(realm.satisfaction())],["Confidence",str(result.confidence)],["Inflation","%.1f%%"%(result.inflation*0.01)],["Unemployment","%.1f%%"%(result.unemployment*0.01)]]
   explanation="Confidence tracks living costs and employment. Satisfaction also includes regional and religious support."
   note="Inland  %+d      Coast  %+d      River Fellowship  %+d      Lantern Church  %+d"%[realm.get_var("Inland"),realm.get_var("Coast"),realm.get_var("River"),realm.get_var("Lantern")]
   if realm.modern() and realm.s.turn<=3: note+="\nVolunteer crews need both faiths above zero and satisfaction of %d."%realm.volunteer_threshold()
  2:
   var level:=realm.get_var("Energy")
   var plan:Dictionary={"stock":level,"cuts":[]} if ended else realm.reserve_outlook()
   stats=[["In storage",str(level)],["Capacity","8"],["At quarter end",str(plan.stock)],["Shortage months",str(plan.cuts.size())]]
   summary="Power supply" if plan.cuts.is_empty() else "Expected power cuts"
   explanation="Stored energy covers gaps between generation and demand. Every month with a shortage costs one vote and reduces production."
   note="Supply covers expected demand." if plan.cuts.is_empty() else "Shortages expected in "+", ".join(plan.cuts)+"."
   if not ended: note+=" Emergency calls can draw on the same reserve."
   else: note="December storage is final."
  3:
   var dispatch:="" if ended else realm.dispatch_id()
   summary="East Sound"
   stats=[["Mera standing","%+d"%realm.reputation()],["Survey", "Joint" if realm.get_var("accord") else ("Paused" if realm.get_var("standstill") else "Disputed")],["Fleet mandate","Approved" if realm.get_var("Passage") else "None"]]
   explanation="Varenna and Karsin both claim survey rights in East Sound. Mera can bring the crews and governments together."
   note=realm.foreign_result() if ended else realm.karsin_response()
   if realm.s.calibration=="022": note="No foreign reports in this earlier campaign."
   if dispatch!="":
    summary=cables[dispatch][0]
    note="“"+cables[dispatch][1]+"”"
  4:
   summary="Defence and logistics"
   stats=[["Sea supply","%d of 3"%realm.readiness()],["Air route","Ready" if realm.get_var("air_ready") else "Unavailable"],["Army engineers","Ready" if realm.get_var("engineers_ready") else "Unavailable"]]
   explanation="Two of three secure the lane. Working patrols, one August shipment by sea or air, and the winter convoy. Radar and a repaired runway together open the air route."
   note="Army engineers can evacuate passengers. A mobile battery can move freight. Both protect emergency stocks."
   if realm.s.turn>=4: note="August cargo moved by air." if realm.get_var("air_drop") else ("August cargo went by sea." if realm.get_var("lit_port") else "No August delivery.")
  5:
   var cash:=realm.get_var("Cash")
   var finish:int=cash if ended else realm.forecast().close
   stats=[["Cash",money(cash)],["Quarter end",money(finish)],["Reserve","1,500M"]]
   summary="Cash above reserve" if finish>=1500000 else "Reserve at risk"
   explanation="Closing below the reserve costs Tal three votes. Measures that improve cash remain possible even when the reserve is low."
   note="The September loan was refinanced." if realm.get_var("Bond") else ("The September loan was repaid." if realm.s.turn>3 else "A 600M loan comes due in September.")
 frame_at(149,200,1062,469,"101e31")
 centered(column(185,224,990,52),summary,true,GOLD)
 var width:=floori(974.0/stats.size())
 for i in stats.size(): stat_tile(199+i*width,294,width-12,stats[i][0],stats[i][1])
 var info=column(214,427,932,205)
 centered(info,explanation)
 info.add_child(HSeparator.new())
 centered(info,note,false,MUTED)
 fixed(53,394,70,66,"←",briefing.bind(index-1))
 fixed(1236,394,70,66,"→",briefing.bind(index+1))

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
  if not realm.s.econ.reports.is_empty():
   var record:Dictionary=realm.s.econ.reports.back().regional
   var actual:=0
   var initial:=0
   for location in record:
    if realm.districts[location].bloc==d.bloc:
     actual+=record[location][0]
     initial+=record[location][1]
   if initial>0 and realm.s.calibration=="032":
    line(body,"%s output   ·   %+.1f%% since January. A gain or loss of at least 3%% moves regional support by one point each quarter. Both regions moving together also changes Tal’s vote count."%[d.bloc,100.0*(actual-initial)/initial],18,GREEN)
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

func statutes(tab:String="Proposals")->void:
 shell("Laws of the realm")
 var nav=column(40,110,310,605)
 var list=column(385,110,925,605)
 for name_of_tab in ["Proposals","Passed bills","In force","Replaced"]:
  btn(nav,name_of_tab,statutes.bind(name_of_tab),false,name_of_tab==tab)
 btn(nav,"Return to council",council)
 line(list,tab,28,GOLD,true)
 line(list,{"Passed bills":"All Assembly votes won, including spending bills and past laws. In force lists the current law on each subject.","Proposals":"You sponsor a bill. It needs 106 votes. A new law on the same subject ends the old one.","In force":"These laws govern Varenna today. Select one to read its effects.","Replaced":"These laws no longer apply. Past payments stay on the books."}[tab])
 var count:=0
 for k in realm.rules:
  if realm.house(k)!="Assembly": continue
  if tab=="Passed bills":
   if k in realm.s.signed:
    count+=1
    btn(list,"Q%d    ·    "%realm.s.signed[k]+realm.policy(k).title,dossier.bind(k))
   continue
  if k not in realm.current.laws: continue
  var subject:String=realm.briefs[k][0]
  var status:="Proposals"
  if k in realm.s.signed: status="In force" if realm.statute(subject)==k else "Replaced"
  elif not realm.revealed(k): continue
  if tab!=status: continue
  count+=1
  var stamp:String="   ·   Q"+str(realm.s.signed[k]) if k in realm.s.signed else ""
  btn(list,subject+"   ·   "+realm.policy(k).title+stamp,dossier.bind(k))
 if count==0: line(list,"No laws in this section yet.",18,MUTED)

func digits(amount:int)->String:
 var txt:=str(absi(amount))
 var i:=txt.length()-3
 while i>0:
  txt=txt.insert(i,",")
  i-=3
 return ("-" if amount<0 else "")+txt

func mood(score:int)->String:
 if score<0: return "dissatisfied"
 if score>0: return "supportive"
 return "uncommitted"

func topics(body:String,town:String)->Array[String]:
 var result:Array[String]=[]
 for category in scenes.category:
  if not realm.docket(body,category,town).is_empty(): result.append(category)
 return result

func private_name(k:String)->String:
 if owners.is_empty():
  for person in realm.cabinet:
   var key:String=realm.cabinet[person].scene
   if key!="": owners[key]=person
 return owners.get(k,"")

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

func pending_items()->PackedStringArray:
 var items:=PackedStringArray()
 if realm.s.turn>4: return items
 if fuel_pending(): items.append("Health    ·    Before January closes")
 if realm.s.calibration=="032" and not realm.get_var("tal_q%d"%realm.s.turn): items.append("Prime minister")
 if realm.invitation()!="": items.append(INVITES[realm.invitation()])
 if "photograph" in realm.occasions(): items.append("The hangar photograph")
 for id in realm.hearing_ids(): items.append(HEARINGS[id])
 if realm.revealed("Trust") and not realm.get_var("Trust") and not realm.get_var("Rent"): items.append("Kes lease")
 if realm.s.turn==4 and not realm.get_var("security_set"): items.append("Protection of deputies")
 return items

func fuel_pending()->bool:
 return realm.s.turn==1 and not realm.get_var("Fuel") and realm.s.pending==""

func council(body:String="Council",topic:String="",town:String=""):
 shell("Council chambers")
 var nav=column(40,105,314,612)
 var agenda=column(388,105,928,612)
 line(nav,"BUSINESS OF STATE",16,GOLD)
 for tab in ["Council","Royal decrees","Assembly"]:
  btn(nav,tab+("   !" if tab=="Royal decrees" and fuel_pending() else ""),council.bind(tab,"",town if tab!="Council" else ""),false,body==tab)
 if realm.s.calibration!="022": btn(nav,"Cabinet profiles",cabinet_view)
 if body=="Council":
  line(nav,"Reports",22,GOLD,true)
  if realm.charter(): btn(nav,"Laws of the realm",statutes)
  btn(nav,"National briefing",briefing)
  if realm.s.calibration in ["029","030","031","032"]: btn(nav,"National development",works_view)
  btn(nav,"Decision record",gazette)
  line(agenda,"The cabinet table",30,GOLD,true)
  if fuel_pending(): btn(agenda,"!   Health    ·    Before January closes",council.bind("Royal decrees","Health"))
  if realm.revealed("Trust") and not realm.get_var("Trust") and not realm.get_var("Rent"): btn(agenda,"Kes    ·    Compare the two leases",council.bind("Royal decrees","Government"))
  centered(agenda,"Royal decrees use your authority. Assembly bills require 106 votes.",false,MUTED)
  if realm.s.turn>4:
   line(agenda,realm.outcome(),20)
   return
  if realm.s.calibration=="032" and not realm.get_var("tal_q%d"%realm.s.turn): btn(agenda,"Speak with Prime Minister Tal",begin.bind("tal_check"))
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
 line(nav,"SUBJECTS",16,GOLD)
 if body=="Royal decrees" and fuel_pending() and "Health" in available:
  available.erase("Health")
  available.push_front("Health")
 for name_of_topic in available:
  btn(nav,("!  Health · January" if name_of_topic=="Health" and fuel_pending() and body=="Royal decrees" else name_of_topic)+"    ·    "+str(realm.docket(body,name_of_topic,town).size()),council.bind(body,name_of_topic,town),false,name_of_topic==topic)
 if body=="Assembly": soundscape("assembly")
 var banner:=HBoxContainer.new()
 agenda.add_child(banner)
 if body!="Assembly":
  var crest:=Mark.new("crest")
  crest.custom_minimum_size=Vector2(56,45)
  banner.add_child(crest)
 var heading:Label=line(banner,("National Assembly    ·    Bills" if body=="Assembly" else body)+("    ·    "+town if town!="" else ""),30,GREEN if body=="Assembly" else GOLD,true)
 heading.size_flags_horizontal=SIZE_EXPAND_FILL
 agenda.add_child(HSeparator.new())
 if body=="Assembly":
  btn(agenda,"View enacted laws",statutes.bind("Passed bills"))
  line(agenda,"Tal has %d confidence votes. "%realm.votes()+("A bill can win independent support even when his government falls short of 106." if realm.s.calibration!="022" else "The original campaign uses this tally for every bill."),19)
  if realm.s.calibration!="022": line(agenda,"Each quarter, one close bill can receive a public hearing. Three independent deputies will back that bill alone.",18,GREEN)
 else:
  line(agenda,"You can sign these orders yourself. The Treasury checks whether the reserve can cover the cost.",19)
 if topic not in available:
  line(agenda,"Select a subject on the left",26,WHITE,true)
  if body=="Royal decrees" and fuel_pending(): line(agenda,"Before January closes, decide whether to use the coastal fuel allocation at Venn. Open Health to read both claims.",18,GOLD)
  if body=="Royal decrees" and realm.s.turn==1: line(agenda,"The army needs a January start at Kes to have a runway by August. Air controllers need a separate radar order by June.",18,MUTED)
  if available.is_empty(): line(agenda,"No proposals available here.",19,MUTED)
  return
 line(agenda,topic,24,WHITE,true)
 for k in realm.docket(body,topic,town):
  var r:=realm.policy(k)
  var tile=card(agenda)
  line(tile,r.district+("    /    Enacted Q"+str(realm.s.signed[k]) if k in realm.s.signed else "    /    Through Q"+str(int(r.deadline))),17,GREEN)
  line(tile,r.problem,19)
  btn(tile,r.title+"    →    Read background",dossier.bind(k,false,town))

func arguments(v:Control,k:String)->void:
 var opinion:Dictionary=realm.estate.get(k,{})
 var voices:Array=cases.get(k,[opinion.get("case_for",""),opinion.get("case_against","")])
 if voices[0]!="":
  line(v,"In favour",18,GREEN)
  line(v,voices[0])
  line(v,"Objections",18,GOLD)
  line(v,voices[1])

func dossier(k:String,terms:bool=false,town:String=""):
 if not realm.revealed(k):
  council()
  return
 var r:=realm.policy(k)
 var brief=realm.briefs[k]
 var body:=realm.house(k)
 shell(r.title)
 var royal:=body!="Assembly"
 if not royal: soundscape("assembly")
 frame_at(42,108,721,606,"1d2633" if royal else "102338",GOLD if royal else GREEN)
 var v=column(70,128,665,563)
 centered(v,("ROYAL DECREE" if royal else "ASSEMBLY BILL")+"    ·    "+k.to_upper(),false,GOLD if royal else GREEN)
 centered(v,brief[0]+"   ·   "+r.district,false,MUTED)
 v.add_child(HSeparator.new())
 if terms and k not in realm.s.signed:
  btn(v,"Compare jobs, prices, cash and votes",compare.bind(k,town))
  line(v,"What changes",28,WHITE,true)
  line(v,r.advice)

 else: line(v,"How this reached your desk",29,WHITE,true)
 if not terms:
  line(v,brief[1],21)
  if brief[1]!=r.problem: line(v,r.problem,19,MUTED)
  arguments(v,k)
 if k in realm.current.laws:
  var active_id:=realm.statute(brief[0])
  line(v,"Royal sponsorship   •   %d authority   /   106 votes"%int(r.authority),19,GOLD)
  if k in realm.s.signed: line(v,"In force" if active_id==k else "Replaced by "+realm.policy(active_id).title,19,GREEN)
  elif active_id!="": line(v,"Replaces "+realm.policy(active_id).title+". The old operating effect ends immediately.",18,GOLD)
  btn(v,"View laws of the realm",statutes)
 if k in realm.current.projects:
  line(v,realm.works_note(k),19,GREEN)

 if k in ["Drives","Battery"]:
  line(v,"Delivery   •   "+realm.SEASONS[int(realm.s.signed.get(k,realm.s.turn))]+" 2050",18,GREEN)
 if k in realm.current.projects:
  if k in realm.s.signed and realm.opens(k)<=realm.s.turn: line(v,realm.current.projects[k].opening,19)

 if k not in realm.s.signed:
  line(v,"If you wait",24,GOLD,true)
  line(v,brief[2],19)
  line(v,"Before January closes" if k=="Fuel" else "Last opportunity    /    Q%d 2050"%int(r.deadline),18,MUTED)
 btn(v,"←   "+body+"    /    "+brief[0],council.bind(body,brief[0],town))
 btn(v,"Read the "+r.district+" district report",district.bind(r.district))
 var panel=card(column(798,110,515,600))
 if k in realm.s.signed:
  if body=="Assembly": btn(panel,"All passed bills",statutes.bind("Passed bills"))
  line(panel,"Enacted in Q%d"%realm.s.signed[k],24,GOLD,true)
  line(panel,r.news,20)
  line(panel,r.advice,19)
  return
 if not terms:
  line(panel,"Council advice",25,GOLD,true)
  line(panel,r.advice,20)
  var voice:=realm.minister_advice(k)
  if voice!="": line(panel,voice,18,GREEN)
  if k=="Port" and realm.get_var("depot"): line(panel,"Your depot records confirm the serial number.",18,GREEN)
  btn(panel,"Read cost and terms   →",dossier.bind(k,true,town))
  return
 var forecast:=realm.forecast(k)
 var change:int=forecast.close-realm.forecast().close
 line(panel,"Change in cash this quarter   "+("+" if change>0 else "")+money(change),22,GOLD)
 line(panel,"Cash at quarter end    "+money(forecast.close),19)
 if forecast.close<1500000: line(panel,"Below the 1,500M target. If this holds at quarter close, Tal loses three votes.",18,GOLD)
 if k in realm.current.laws:
  line(panel,"Royal sponsorship   •   %d authority"%int(r.authority),18,GOLD)
  if k in ["Buy","Sell"]: line(panel,"Asset transfer   "+money(forecast.assets)+"   /   legal fee 10M",18)
 if r.cost>0 and k not in ["Buy","Sell","Sun","Heat","Strip"]:
  line(panel,("%dM implementation cost, paid once"%int(r.cost)) if k in realm.current.laws else "%dM per quarter   /   "%int(r.cost)+("Through December" if r.quarters==0 else "%d quarter(s)"%int(r.quarters)),18)
 if k in ["Sun","Heat","Strip"]: line(panel,"Two payments of "+money(r.cost*1000)+". Total commitment "+money(2*r.cost*1000)+".",18,GOLD)
 if k=="Notes": line(panel,"Next coupon   "+money(roundi(1200000*(realm.s.econ.rate+realm.s.econ.spread)/40000.0))+" per quarter",18,GOLD)
 if body=="Assembly":
  var poll:=realm.division(k)
  line(panel,"%d votes   /   106 required"%poll.total,23,GOLD,true)
  line(panel,vote_detail(),18,MUTED)
  line(panel,"Tal’s votes %d    •    %s +%d"%[poll.base,brief[4],poll.bloc],18)
  if poll.sponsor!="": line(panel,poll.sponsor+"   /   Independent support   +1",18,GREEN)
  if poll.rescue: line(panel,"Emergency funding support   +4",18,GREEN)
  if poll.hearing: line(panel,"Public hearing   +3",18,GREEN)
  if realm.can_offer(k): btn(panel,"Discuss a deal for four votes",offer.bind(k,town))
  if realm.can_hear(k):
   line(panel,"Three independents will support this bill if its terms are heard in public. This uses the quarter’s only hearing. You can still defer the vote.",18)
   btn(panel,"Hold public hearing   /   +3",hold_hearing.bind(k,town))
  elif poll.total<106: btn(panel,"See parliamentary outlook",briefing)
 else:
  line(panel,"Requires %d royal authority. No Assembly vote."%int(r.authority),19)
 var why:=realm.blocked(k)
 if why=="" and (k in realm.current.projects or k in realm.estate or r.quarters!=1):
  var plan:=realm.winter_plan(k)
  line(v,"December estimate with this project   •   "+money(plan.cash),18,GOLD)
  line(v,"Includes later payments. Assumes no more orders or emergency draws.",17,MUTED)
  if plan.cash<1500000: line(v,"Below reserve. Review financing in the Assembly.",18,GOLD)
 if why: line(panel,why,19,GOLD)
 elif royal: btn(panel,"Review for signature",signing.bind(k,town),true)
 else: btn(panel,"Put to a vote",enact.bind(k),true)
 btn(panel,"←   Council advice",dossier.bind(k,false,town))

func signing(k:String,town:String="")->void:
 if not realm.revealed(k) or realm.house(k)=="Assembly" or realm.blocked(k)!="":
  dossier(k,true,town)
  return
 var order:=realm.policy(k)
 clear()
 board_open=false
 soundscape("")
 scenery(ART)
 frame_at(251,29,858,760,"f4e8ca","a37b3c")
 frame_at(266,44,828,730,"f4e8ca","cbb787")
 var parchment=column(315,68,730,556)
 var ink_color:="222e3b"
 centered(parchment,"C R O W N    O F    V A R E N N A",false,"715128")
 centered(parchment,"Royal decree    ·    "+date(),true,ink_color)
 parchment.add_child(HSeparator.new())
 if not realm.s.signed.keys().any(func(id):return realm.house(id)=="Royal decrees"):
  centered(parchment,"The clerk sets out Mara’s seal. There is still wax in the hinge.",false,"59421f")
 centered(parchment,order.title,true,ink_color)
 line(parchment,order.problem,18,ink_color)
 line(parchment,order.advice,18,ink_color)
 var balance:int=realm.forecast(k).close
 centered(parchment,"Royal authority required    %d"%order.authority,false,"18504e")
 var periods:int=order.quarters if order.quarters else 5-realm.s.turn
 var price:String="Cost "+money(order.cost*1000)
 if periods>1: price+=" × %d quarters    ·    %s total"%[periods,money(order.cost*periods*1000)]
 if k=="Rent": price="Advance rent received    120M"
 centered(parchment,price,true,ink_color)
 centered(parchment,"Quarter-end cash",false,"18504e")
 centered(parchment,"Without this order    "+money(realm.forecast().close)+"     ·     After this order    "+money(balance),false,ink_color)
 parchment.add_child(HSeparator.new())
 centered(parchment,royal_title()+" "+realm.s.king,true,"59421f")
 var cancel:Button=fixed(327,666,303,57,"Return without signing",dossier.bind(k,true,town))
 var approve:Button=fixed(730,666,303,57,"Affix the royal seal",func(): stamp(k,cancel),true)
 approve.name="SignOrder"

func stamp(k:String,cancel:Button)->void:
 var button:Button=get_node("SignOrder")
 if button.disabled: return
 button.disabled=true
 cancel.disabled=true
 var changes:=realm.reaction(k) if realm.modern() else ""
 if not realm.trigger_decree(k):
  dossier(k,true)
  return
 region=realm.policy(k).district
 notice="Approved   •   "+(changes if changes!="" else realm.policy(k).title)
 button.hide()
 cancel.hide()
 var wax:=Mark.new("seal")
 place(wax,630,626,100,100)
 wax.pivot_offset=Vector2(50,50)
 wax.scale=Vector2(1.9,1.9)
 wax.modulate.a=0
 var press:=wax.create_tween()
 press.tween_property(wax,"modulate:a",1.0,0.16)
 press.parallel().tween_property(wax,"scale",Vector2(0.94,0.94),0.16).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
 if not muted and DisplayServer.get_name()!="headless":
  var sound:=AudioStreamPlayer.new()
  sound.stream=preload("res://assets/seal.wav")
  wax.add_child(sound)
  press.tween_callback(sound.play)
 press.tween_property(wax,"scale",Vector2.ONE,0.08)
 press.tween_interval(0.66)
 press.tween_callback(board)

func vote_detail()->String:
 return "Starting votes 109   ·   Assembly %+d   ·   Regional divide %d   ·   Faith divide %d"%[realm.get_var("Chamber"),-realm.friction("Coast","Inland"),-realm.friction("River","Lantern")]

func compare(k:String,town:String)->void:
 shell("Quarter forecast")
 var base:=realm.projection()
 var plan:=realm.projection(k)
 line(content,realm.policy(k).title,27,GOLD,true)
 if plan.is_empty() or base.is_empty():
  line(content,"This imported quarter has no economic report yet.")
 else:
  line(content,"Both estimates leave future calls unanswered. No other orders are assumed.")
  for metric in [["Quarter end","Without","With proposal"],["Cash",money(base.cash),money(plan.cash)],["Jobs",digits(base.jobs),digits(plan.jobs)],["Annual inflation","%.2f%%"%(base.prices*0.01),"%.2f%%"%(plan.prices*0.01)],["Household confidence",base.confidence,plan.confidence],["Votes for Tal",base.votes,plan.votes],["Energy left",base.energy,plan.energy]]:
   var row:=HBoxContainer.new()
   content.add_child(row)
   for value in metric:
    var cell=line(row,str(value),18,GREEN if metric[0]=="Quarter end" else WHITE)
    cell.size_flags_horizontal=SIZE_EXPAND_FILL
    cell.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
  line(content,"Tal needs 106 votes to stay in office. Support for a single bill can differ.",18,MUTED)
  if realm.blocked(k): line(content,"If passed. "+realm.blocked(k),18,GOLD)
 btn(content,"Back to terms",dossier.bind(k,true,town))

func offer(k:String,town:String)->void:
 shell("A district agreement")
 line(content,"Four votes for "+realm.policy(k).title,28,GOLD,true)
 line(content,"Tal lays out the claim forms. “If a patient has to change buses twice to reach the hospital, we only pay for the last ticket. Four deputies want the full trip covered.”")
 line(content,"They will back this bill alone. Next quarter the Treasury pays 20M, or 45M if claims run high (one chance in three). Only one deal per quarter. This can take cash below the reserve.",18,GOLD)
 var trial=Crown.new()
 trial.s=realm.s.duplicate(true)
 trial.s.deals[k]=trial.s.turn
 var why:String=trial.blocked(k)
 if why: line(content,why)
 else: btn(content,"Agree and pass the bill with %d votes"%(realm.division(k).total+4),accept_offer.bind(k,town),true)
 btn(content,"Keep the original terms",dossier.bind(k,true,town))

func accept_offer(k:String,town:String)->void:
 if realm.negotiate(k): dossier(k)
 else: dossier(k,true,town)

func hold_hearing(k:String,town:String):
 realm.hear(k)
 dossier(k,true,town)

func enact(k:String):
 var changes:=realm.reaction(k) if realm.modern() else ""
 if realm.trigger_decree(k):
  if realm.house(k)=="Assembly":
   dossier(k)
   return
  region=realm.policy(k).district
  notice="Approved   •   "+(changes if changes!="" else realm.policy(k).title)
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

func treasury_view(history:bool=false):
 shell("Treasury")
 var done:bool=realm.s.turn==5
 var f:Dictionary=realm.s.econ.reports.back() if done and not realm.s.econ.reports.is_empty() else realm.forecast()
 var cash:=realm.get_var("Cash")
 var finish:int=cash if done else f.close
 var opening:int=realm.s.ledger.back()[0] if done else cash
 stat_tile(49,109,402,"Opening cash" if done else "Cash today",money(opening))
 stat_tile(478,109,402,"December close" if done else "Expected closing cash",money(finish),GOLD)
 stat_tile(907,109,402,"Above reserve" if finish>=1500000 else "Reserve shortfall",money(absi(finish-1500000)),GREEN if finish>=1500000 else "ffc09d")
 frame_at(49,240,795,461,"102336",GREEN)
 frame_at(868,240,441,461,"112135","86a9c3")
 var ledger=column(81,263,729,411)
 centered(ledger,"Monthly balances" if history else ("December accounts" if done else "Quarterly cash flow"),true,GREEN)
 if history:
  if realm.s.months.is_empty(): centered(ledger,"The first statement arrives in March.",false,MUTED)
  for row in realm.s.months:
   if row[0]%3==1: ledger.add_child(HSeparator.new())
   statement(ledger,realm.MONTHS[row[0]-1],money(row[2]),"Energy    %d of 8"%row[6])
 else:
  var fees:int=realm.s.ledger.back()[1] if done else f.fees
  var due:int=realm.s.ledger.back()[2] if done else f.due
  for pair in [["Tax and other income",f.revenue],["Public services and operations",-f.operations],["Interest",-f.interest],["Approved measures",-fees],["New borrowing",f.issue],["Loan repayments",-due],["Asset transfers and rent",f.get("assets",0)]]:
   if pair[1]!=0: statement(ledger,pair[0],("+" if pair[1]>0 else "")+money(pair[1]),"")
  ledger.add_child(HSeparator.new())
  statement(ledger,"Change in cash",money(finish-opening),"")
 var nav=column(893,264,391,414)
 centered(nav,"Financial reports",true,GOLD)
 btn(nav,"Quarterly cash flow" if history else "Monthly balances",treasury_view.bind(not history))
 btn(nav,"National economy",economy_view)
 btn(nav,"Spending and debt",accounts_view)
 if realm.s.calibration in ["029","030","031","032"]: btn(nav,"National development",works_view)
 btn(nav,"Committed payments",commitments)
 centered(nav,"M means million crowns. The reserve is part of cash, not a second expense.",false,MUTED)

func commitments()->void:
 shell("Committed payments")
 var schedule=column(60,116,580,593)
 var ledger=column(680,116,615,593)
 btn(schedule,"←   Treasury",treasury_view)
 centered(schedule,"Signed commitments",true,GOLD)
 line(schedule,"Only payments still due in 2050 appear here. Previously paid instalments are already in the monthly balances.")
 if realm.s.turn==5:
  line(schedule,"The December accounts are final. No payments remain in this year.")
  return
 var outlook:=realm.winter_plan()
 var margin:int=outlook.cash-1500000
 var summary=card(schedule)
 centered(summary,"December if you sign nothing else",false,GOLD)
 centered(summary,money(outlook.cash),true)
 line(summary,money(absi(margin))+(" above the protected reserve." if margin>=0 else " short of the protected reserve."))
 line(summary,"Includes ordinary income, services, interest and signed contracts. Assumes no further emergency calls.",18,MUTED)
 for q in range(realm.s.turn,5):
  var box=card(ledger)
  line(box,["March","June","September","December"][q-1],24,GOLD,true)
  var bills:=realm.obligations(q)
  if bills.is_empty(): line(box,"No extra payments due.",18,MUTED)
  for label in bills: statement(box,label,money(bills[label]),"")

func statement(parent:Control,label:String,value:String,extra:String)->void:
 var row:=HBoxContainer.new()
 parent.add_child(row)
 for entry in [label,value,extra]:
  if entry=="": continue
  var item=line(row,entry,18,WHITE if entry==label else GREEN)
  item.size_flags_horizontal=SIZE_EXPAND_FILL
  if entry!=label: item.horizontal_alignment=HORIZONTAL_ALIGNMENT_RIGHT

func gazette():
 shell("The Lyr Gazette")
 line(content,royal_title()+" "+realm.s.king+"   /   Year of accession",25,GOLD,true)
 var paper=card(content)
 line(paper,["Rain at Lyr. The upper quay closes at dusk.","Light winds. Ferry repairs at Isel on Sunday.","Heat warning. Night buses stop at the cooling halls.","Gale warning. Small craft remain in port.","Frost overnight. The winter timetable starts on Monday."][realm.s.turn-1],18,MUTED)
 line(paper,"Anet Vos    ·    Palace correspondent",18,GOLD)
 if realm.get_var("clip_public"): line(paper,"Correction    ·    The estate photograph shows an emergency access survey. No cargo lease was approved that day.")
 elif realm.get_var("clip_private"): line(paper,"The Speaker confirms receipt of the original survey image. The faces of workers will stay out of the record.")
 if realm.get_var("trustee_named"):
  line(paper,"The contractor who sent crews to Kes also billed Venn twice. Opposition leader Lio Dane wants every estate tender heard in committee.")
 elif realm.get_var("register"):
  line(paper,"The clip of the hearing ends before the register is handed over. The full recording shows the clerk accepting it.")
 elif realm.get_var("stay_work") or realm.get_var("split_work"):
  line(paper,"The palace confirms that rescue crews still have access to the south hangar. No long lease has been signed there this morning.")
 else: line(paper,"Estate workers have asked the new sovereign to retain Mara’s monthly open morning.")
 if realm.s.turn>=3: line(paper,"Letters    ·    Ona at the River chapel offers its basement as a cooling room. Vik at Lantern Hall asks who will pay the night staff.")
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
 var bills:=PackedStringArray()
 for id in realm.visible_orders():
  if realm.house(id)=="Assembly" and id not in realm.s.signed and realm.policy(id).deadline==realm.s.turn: bills.append(realm.policy(id).title)
 var summary=card(content)
 line(summary,"%d unspent authority    ·    Unused points will expire"%realm.get_var("Authority"),20,GOLD)
 if not pending_items().is_empty(): line(summary,"Still open    ·    "+", ".join(pending_items()))
 if not bills.is_empty(): line(summary,"Bills expiring this quarter    ·    "+", ".join(bills))
 btn(summary,"Return to council",council)
 for k in realm.occasions(): btn(content,EVENTS[k],begin.bind(k))
 if realm.private_visit()!="":
  var invitation:Dictionary=realm.cabinet[realm.private_visit()]
  btn(content,"Optional audience   /   "+invitation.name+"   •   "+invitation.title,cabinet_view.bind(realm.private_visit()))
 if realm.crisis_note()!="": line(content,realm.crisis_note(),19,GOLD)
 for k in realm.hearing_ids():
  line(content,hearing_context[k],18,MUTED)
  btn(content,"Still available   /   "+HEARINGS[k],begin.bind(k))
 if realm.s.calibration in ["029","030","031","032"]:
  var estimate:=realm.winter_plan()
  line(content,"December estimate   •   "+money(estimate.cash)+" if you issue no further orders and make no emergency draws.",19,GOLD)
  if estimate.cuts.size(): line(content,"Power cuts expected in "+", ".join(estimate.cuts)+". Check Energy in the Council.",19)
  btn(content,"Check December targets",works_view)
 var f=realm.forecast()
 line(content,"This quarter closes at "+money(f.close)+".",26,GOLD,true)
 line(content,"Receipts "+money(f.revenue)+"     •     Operations "+money(f.operations)+"     •     Interest "+money(f.interest)+"     •     Borrowing "+money(f.issue),19)
 if f.assets: line(content,"Asset transfers and rent   "+money(f.assets),19,GOLD)
 line(content,"Measures due   "+money(f.fees)+"     /     Debt payment   "+money(f.due),20)
 for k in realm.s.signed:
  var r:=realm.policy(k)
  if r.cost>0 and (r.quarters==0 or realm.s.turn-realm.s.signed[k]<r.quarters): line(content,r.title+"    •    "+str(int(r.cost))+"M",19)
 if realm.grant(realm.s,realm.s.turn)>0: line(content,"Included in costs   ·   District travel fund   "+money(realm.grant(realm.s,realm.s.turn)),18,GOLD)
 if f.close<1500000: line(content,"Reserve breach. Three deputies will withdraw support.",20,GOLD)
 if realm.s.turn==1 and not realm.get_var("Fuel"): line(content,"Without fuel the hospital will transfer patients. Inland support will fall.",19,GOLD)
 if realm.get_var("guard_mandate"): line(content,"Varo controls the chamber doors. Tomas warns that a confidence defeat could cost you the throne.",19,GOLD)
 line(content,["January posts first. A February call pauses the calendar. March accounts close before the April hearing.","April through June will post before the July relief meeting.","July posts first. An August call interrupts the quarter. September accounts close before the October council.","October through December will post before the confidence vote."][realm.s.turn-1],18,MUTED)
 btn(content,"Close Q%d and continue"%realm.s.turn,close2050.bind(realm.s.turn),true)
 btn(content,"Keep deliberating",board)

func close2050(t:int):
 if not realm.run_months(t): return
 if realm.s.pending!="":
  begin(realm.s.pending)
 else: next_audience(t)

func next_audience(t:int):
 if t==4:
  if not realm.save_game(save_path+".auto"): notice="Could not write autosave."
 else: begin(["","spring","summer","autumn"][t])
 turn_card(t)

func turn_card(t:int)->void:
 clear()
 board_open=false
 soundscape("")
 var image:Texture2D=[KITCHEN,portrait(5),portrait(4),ART,portrait(4)][t]
 var scene:=TextureRect.new()
 scene.texture=image
 scene.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
 scene.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_COVERED
 place(scene,0,0,650,820)
 var note=column(720,155,560,540)
 centered(note,["THE ACCESSION","THE HEARING","THE HEAT WAVE","THE ACCOUNTS","THE YEAR IN REVIEW"][t],false,GOLD)
 centered(note,["January","April","July","October","December"][t]+" 2050",true)
 note.add_child(HSeparator.new())
 if t==0:
  line(note,"At noon you will take your mother’s place as monarch of Varenna. The prime minister keeps his cabinet. Parliament controls the budget. The Crown still owns the ports, the emergency depots and an airfield that two very different employers want to run.\n\nFor now, you have six hours before the oath. The switchboard is trying to reach you.")
  btn(note,"Answer the switchboard",opening_call,true)
  return
 var sender:String
 var body:String
 match t:
  1:
   sender="31 March    ·    Leda, Venn Hospital"
   body="I’ve attached the fuel log. You can stop sending paper copies of the transfer forms. We’ve still got the first three, blank, in the drawer." if realm.get_var("Fuel") else "The other ward sent us back a bag of clothes from January. We’ve found the owners of everything except a grey cardigan. Could your office ask the ambulance crew?"
  2:
   sender="30 June    ·    Cavo freight office"
   body="Please take the transformer off the list of goods in storage. We sent it to Venn. The yard is still getting a reminder every Monday." if realm.get_var("Port") else "We’ve moved the transformer under cover. The driver still has the keys. Please give us a morning’s notice before you send him back."
  3:
   sender="30 September    ·    Nela Vos, Isel ferry desk"
   body="The medicine went out on time. Could we borrow that battery again for the winter drill?" if realm.get_var("battery_used") else ("I’ve enclosed the August restart times. The ramp worked as soon as the lights came on. The ticket machines took another twenty minutes." if realm.get_var("lit_port") else "I’ve enclosed the overnight expenses from August. The café stayed open until the first boat. The owner only wants the cost of the food.")
  4:
   sender="December    ·    Elin, Lyr Palace"
   body="The auditor asked for the original invoices. I sent them over this morning. I’ve kept a copy for Uncle Tomas." if realm.get_var("auditor") else "Uncle Tomas asked me to go through the accounts with him on Friday. If you want to come, we’ll be in the small dining room."
 if t==3 and realm.get_var("evac"): body="We got everyone across by dawn. The lost property desk has twelve folding bikes and one shoe. Please thank the engineers."
 if t==4:
  if realm.coup(): body="I have the signed copy of the division. I’m with Tomas. Call me when it’s safe."
  elif realm.get_var("duet"): body="I found the other half of the score. You were right about the last chord. I owe you dinner."
  elif realm.get_var("back_row"): body="They’ve moved the concert to January. I’ve saved you a seat. You can leave your speech at home."
 centered(note,sender,false,GOLD)
 line(note,"“"+body+"”",18,WHITE)
 if t==4 and not realm.coup() and not realm.national_result().begins_with("Civil") and not realm.national_result().begins_with("Economic crash"):
  btn(note,"Hear the result with Tal",begin.bind("december_call"),true)
 else: btn(note,"Read the year in review" if t==4 else "Continue   →",board if t==4 else read_page,true)

func save2050():
 notice="Saved locally." if realm.save_game(save_path) else "Save failed."
 board()

func resume(path:String=""):
 var saved=realm.read_save(path if path else save_path)
 if saved.is_empty():
  notice="Cannot read the 2050 save."
  menu()
  return
 last_values=[]
 realm.s=saved
 var scene:String=realm.s.get("resume_scene","") if realm.s.get("resume_scene","") is String else ""
 realm.s.erase("resume_scene")
 if realm.s.pending!="": begin(realm.s.pending)
 elif scene!="" and scene in ink_paths(): begin(scene)
 else: board()

func ink_paths()->Array:
 return ["december_call","phone","kes_winter","kes_spring","kes_summer","kes_autumn","winter","study","spring","summer","autumn","quay","bedside","ministers","return_visit","safeguards","tal_check"]+EVENTS.keys()+INVITES.keys()+HEARINGS.keys()+realm.cabinet.values().map(func(entry):return entry.scene).filter(func(k):return k!="")

func _unhandled_key_input(event):
 if not event is InputEventKey or not event.pressed or event.echo: return
 if get_viewport().gui_get_focus_owner() is LineEdit: return
 var sheet=get_node_or_null("Conversation")
 if event.keycode==KEY_ESCAPE and (board_open or sheet):
  get_viewport().set_input_as_handled()
  confirm_leave()
  return
 if event.keycode==KEY_G and (board_open or sheet):
  get_viewport().set_input_as_handled()
  glossary()
  return
 if sheet and sheet.visible and sheet.settled:
  var enter:bool=event.keycode in [KEY_ENTER,KEY_KP_ENTER]
  if event.keycode==KEY_LEFT and sheet.index>0:
   sheet.show_sheet(sheet.index-1)
  elif (enter or event.keycode==KEY_RIGHT) and sheet.index+1<sheet.sheets.size():
   sheet.show_sheet(sheet.index+1)
  else:
   var replies=sheet.rows.get_node("Replies")
   if not replies.is_visible_in_tree(): return
   var buttons=replies.find_children("*","Button",true,false)
   var pick:int=0 if enter and buttons.size()==1 else int(event.keycode)-KEY_1
   if pick<0 or pick>=buttons.size(): return
   buttons[pick].pressed.emit()
  get_viewport().set_input_as_handled()
  return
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
 for flag in realm.s.flags: line(content,flag+"   ·   "+str(realm.s.flags[flag]),18)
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

func economy_view(tab:int=0):
 shell("National economy")
 var e:Dictionary=realm.s.econ
 var last:Dictionary={} if e.reports.is_empty() else e.reports.back()
 var a=column(52,200,609,505)
 var b=column(698,200,609,505)
 for i in 4:
  var control:Button=fixed(52+i*317,113,298,51,["Living costs","Production","Trade and power","←   Treasury"][i],treasury_view if i==3 else economy_view.bind(i))
  if i==tab: control.add_theme_stylebox_override("normal",style("24524f",9))
 var first=card(a)
 var second=card(b)
 if tab==0:
  centered(first,"What a household can afford",true,GOLD)
  line(first,"A higher score means a weekly wage goes further. Food and housing each have a maximum of 100.")
  bar(first,"Food    %.1f"%(e.food*0.01),e.food,10000,GREEN,true)
  bar(first,"Housing    %.1f"%(e.housing*0.01),e.housing,10000,"8caedf",true)
  statement(first,"Real pay","%.1f"%(e.real_pay*0.01),"")
  line(first,"Real pay starts at 100. Below 100, wages buy less than in January.",18,MUTED)
  centered(second,"Prices since January",true,GOLD)
  for i in 5: statement(second,["Food","Rent","Power","Travel","Other"][i],"%+.1f%%"%((e.prices[i]-10000)*0.01),"")
  second.add_child(HSeparator.new())
  statement(second,"Annual inflation","%.1f%%"%(e.inflation*0.01),"")
  line(second,"Annual inflation compares prices with a year ago. The items above use the opening prices of 2050.",18,MUTED)
 elif tab==1:
  centered(first,"Size of the economy",true,GOLD)
  centered(first,compact(int(e.annual)*1000)+" crowns",true)
  line(first,"Annual output at current prices. Real growth removes the effect of price changes.",18,MUTED)
  statement(first,"Real growth","%+.1f%%"%(e.growth*0.01),"")
  statement(first,"Unemployment","%.1f%%"%(e.unemployment*0.01),"")
  statement(first,"Policy rate","%.1f%%"%(e.rate*0.01),"")
  btn(first,"Explore 19 industries",industry_view)
  centered(second,"Quarterly production",true,GOLD)
  statement(second,"Sector","Output","Jobs")
  for key in realm.model.sectors:
   var value:int=e.capacity[key] if last.is_empty() else last.output[key]
   statement(second,key,compact(value*1000),compact(e.jobs[key]))
  line(second,"K is thousand, M is million and B is billion.",18,MUTED)
 else:
  var exports:int=last.get("exports",5000000)
  var imports:int=last.get("imports",5400000)
  centered(first,"Trade with other countries",true,GOLD)
  statement(first,"Exports",money(exports),"")
  statement(first,"Imports",money(imports),"")
  statement(first,"Difference",money(exports-imports),"")
  first.add_child(HSeparator.new())
  centered(first,"%.1f months of imports"%(3.0*e.reserves/imports),true,GREEN)
  line(first,"The central bank holds "+money(e.reserves)+" in foreign currency. The Crown cannot spend this on projects.")
  centered(second,"Electricity supply",true,GOLD)
  var grid:Dictionary={"imported_power":60,"domestic_power":40,"power_bill":600000} if e.history.is_empty() else e.history.back()
  statement(second,"Domestic",str(grid.domestic_power)+" units","")
  statement(second,"Imported",str(grid.imported_power)+" units","")
  statement(second,"Import bill",money(grid.power_bill),"")
  line(second,"The latest power mix is priced for one quarter. Each imported unit costs 10M. The grid connection replaces ten units and solar roofs replace eight once built.")
  line(second,"This bill belongs to national trade. Emergency batteries cover blackouts separately.",18,MUTED)

func accounts_view(expenses:bool=false):
 shell("Public accounts")
 var e:Dictionary=realm.s.econ
 var v=column(48,115,605,580)
 var w=column(693,115,605,580)
 btn(v,"←   Treasury",treasury_view)
 var f:Dictionary=realm.forecast() if realm.s.turn<=4 else (e.reports.back() if e.reports.size() else {})
 if not f.is_empty():
  var part=card(v)
  centered(part,"Operating costs" if expenses else "Revenue",true,GOLD)
  var labels:=["Payroll","Benefits","Health and education","Defence","Energy support","Other"] if expenses else ["Income tax","Consumption tax","Business tax","Customs","Public dividends"]
  for i in labels.size(): statement(part,labels[i],money(f.ops[i] if expenses else f.tax[i]),"")
  part.add_child(HSeparator.new())
  statement(part,"Total",money(f.operations if expenses else f.revenue),"")
  btn(v,"Show revenue" if expenses else "Show operating costs",accounts_view.bind(not expenses))
 var debt=card(w)
 centered(debt,"National debt",true,GOLD)
 statement(debt,"Domestic",money(e.domestic),"")
 statement(debt,"Foreign",money(e.foreign),"")
 statement(debt,"Share of annual output","%.1f%%"%(100.0*(e.domestic+e.foreign)/e.annual),"")
 if not f.is_empty(): statement(debt,"Interest this quarter",money(f.interest),"")
 line(debt,"Borrowing raises cash and debt together. Interest is an expense. Repaying the principal reduces the amount owed.",18,MUTED)
 btn(w,"Committed payments",commitments)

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

func works_view(tab:String="Goals"):
 shell("National development")
 var projects=column(42,105,628,608)
 var winter=column(698,105,619,608)
 line(projects,"Build a stronger economy",26,GOLD,true)
 line(projects,"Reach two growth targets by December. Keep the peace, protect the reserve and keep Tal in office.")
 for section in ["Goals","New projects","Under construction","Completed"]:
  btn(projects,section,works_view.bind(section),false,tab==section)
 if tab!="Goals":
  line(winter,tab,26,GOLD,true)
  var found:=false
  for k in realm.current.projects:
   if not realm.revealed(k): continue
   var state:="New projects"
   if k in realm.s.signed: state="Completed" if realm.opens(k)<=realm.s.turn else "Under construction"
   if state!=tab: continue
   found=true
   var block=card(winter)
   var project_rule:=realm.policy(k)
   line(block,project_rule.title,26,GOLD,true)
   line(block,project_rule.problem if state!="Completed" else realm.current.projects[k].opening)
   line(block,realm.works_note(k),18,GREEN)
   if state=="Under construction": line(block,"%dM still due including this quarter"%[(realm.opens(k)-realm.s.turn)*project_rule.cost])
   btn(block,"Read details",dossier.bind(k))
  if not found: line(winter,"No projects here yet. Check the other stages.")
  return
 line(projects,"Gains from open sites",26,GOLD,true)
 var levels:=realm.development()
 for key in levels:
  var link:Array=realm.Development.CHANNELS[key]
  line(projects,"%s   +%d     •     %s orders and capacity +%d%%"%[key,levels[key],link[0],levels[key]*link[1]],18,GREEN)
 line(projects,"Support changes when you sign. Production changes when a site opens.",18,MUTED)
 var ended:bool=realm.s.turn==5
 line(winter,"December results" if ended else "December forecast",26,GOLD,true)
 var plan:=realm.winter_plan()
 var report:Dictionary=realm.s.econ.reports.back() if ended else plan.report
 var cash:int=realm.get_var("Cash") if ended else plan.cash
 if not ended:
  line(winter,"The estimate includes debt service and signed commitments. Calls, negotiations and emergency draws can change it.",18,MUTED)
  if plan.cuts.size(): line(winter,"Expected shortages   •   "+", ".join(plan.cuts),19,GOLD)
 line(winter,"Growth targets met   ·   %d of 3"%realm.growth_count(report),21,GOLD)
 for row in [["Real output",report.real,20850000],["Exports",report.exports,5080000],["Jobs",report.jobs,7750000]]:
  var jobs:bool=row[0]=="Jobs"
  line(winter,row[0]+"   "+(digits(row[1]) if jobs else money(row[1]))+"   /   "+(digits(row[2]) if jobs else money(row[2])),19,GREEN if row[1]>=row[2] else WHITE)
 line(winter,"Conditions to protect",21,GOLD)
 line(winter,"Closing cash   "+money(cash)+"   /   1,500M",19,GREEN if cash>=1500000 else GOLD)
 line(winter,"December votes   %d   ·   Need 106"%(realm.votes() if ended else plan.votes),19)
 if not ended and plan.votes<106: line(winter,"Tal may lose the vote. Check the regional gaps in Briefing.",18,GOLD)
 line(winter,"War mandate signed. Prosperity ending closed." if realm.get_var("Passage") else "Keep the peace through December.",18)
 if not ended:
  if cash<1500000: line(winter,"Check Assembly → Finance. Notes raise cash and add interest. Refinancing keeps the September debt outstanding.",18,GOLD)
  btn(winter,"Return to council",council)
  btn(winter,"Review quarter",review2050)
 btn(winter,"Treasury",treasury_view)
