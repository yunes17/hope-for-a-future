extends SceneTree
const Crown=preload("res://sim/crown.gd")
var failed:=0
var paths:=0
var story:InkStory

func _initialize()->void:
 call_deferred("run")

func check(ok:bool,reason:String)->void:
 if not ok:
  print("FAIL route ",paths," ",reason)
  failed+=1

func enter(knot:String)->String:
 story.choose_path_string(knot)
 return story.continue_story_maximally()

func pick(index:int)->String:
 story.choose_choice_index(index)
 return story.continue_story_maximally()

func run()->void:
 var source:=FileAccess.get_file_as_string("res://content/reign.json").trim_prefix("\ufeff")
 for family in 2:
  for fuel in 2:
   for crew in 2:
    for hearing in 3:
     paths+=1
     var g:=Crown.new()
     # Highest trust from the kitchen makes testimony possible even after a private note.
     g.shift("Elin",5)
     story=InkStory.new(source,root.get_node("__InkRuntime"))
     for key in ["GetVar","SetFlag","TriggerDecree","Shift"]:
      story.bind_external_function(key,g,key.to_snake_case(),false)
     enter("study")
     pick(0)
     var tal:=pick(family)
     check(tal.contains("106") and not tal.contains("Forty million") and story.current_choices.size()==1,"majority first")
     var ward:=pick(0)
     check(ward.contains("Leda::") and ward.contains("Forty million"),"ward second")
     pick(fuel)
     check(g.run_months(1),"January")
     enter("february")
     pick(crew)
     check(g.run_months(1,"february"),"March")
     var april:=enter("spring")
     check(april.contains("off standby")==(fuel==0) and april.contains("put the spare boat on")==(fuel==1),"Isel")
     check(april.contains("without moving a patient")==(fuel==0) and april.contains("coldest night")==(fuel==1),"Venn")
     check(april.contains("rebookings")==(crew==1),"February crew")
     check(story.current_choices.size()==3,"trust")
     var answer:=pick(hearing)
     check(answer.contains("breaks the seal")==(hearing==1),"hearing")
     check(g.close_turn(2),"June")
     enter("summer")
     pick(paths%2)
     check(g.run_months(3),"July")
     enter("august")
     pick(story.current_choices.size()-1)
     check(g.run_months(3,"august"),"September")
     var oct:=enter("autumn")
     check(oct.contains("sealed register")==(family==1 and hearing!=1),"seal")
     check(oct.contains("committee’s copy")==(family==1 and hearing==1),"release")
     check(oct.contains("original delivery slip")==(family==0),"original")
     check(oct.contains("her testimony")==(hearing==0),"testimony")
     check(oct.contains("committee clerk")==(hearing==1),"clerk")
     pick(paths%2)
     check(g.close_turn(4) and g.outcome().contains("Mira Senn"),"December")
 print("Continuity paths ",paths," failures ",failed)
 quit(failed)
