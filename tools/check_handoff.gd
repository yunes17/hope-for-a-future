extends SceneTree
## Checks the working copy, never an exported game. Updating the manual is explicit.
const Crown=preload("res://sim/crown.gd")
const MANUAL="res://GAME_RULES_AND_ENGINE.md"
const START="<!-- BEGIN LIVE TABLES -->"
const END="<!-- END LIVE TABLES -->"
var game:=Crown.new()
var failures:=0

func verify(ok:bool,reason:String)->void:
 if ok: return
 failures+=1
 print("FAIL handoff ",reason)

func signed_changes(changes:Dictionary)->String:
 var parts:=PackedStringArray()
 for key in changes: parts.append("%s %+d"%[key,changes[key]])
 return ", ".join(parts) if parts.size()>0 else "—"

func tables()->String:
 var rows:=PackedStringArray()
 for body in ["Royal decrees","Assembly"]:
  rows.append("### "+body+"\n")
  rows.append("| ID and file | Portfolio · district | Fee M × quarters | Authority | Last Q | Immediate counters | Independent votes |")
  rows.append("|---|---|---|---|---|---|---|")
  for key in game.rules:
   if game.house(key)!=body: continue
   var r:Array=game.rules[key]
   var brief:Array=game.briefs[key]
   var extras:Dictionary=r[8].duplicate()
   if key=="Stores": extras.Energy=2
   if key=="Extension": extras.Energy=1
   var units:="%d"%r[6] if r[6] else "through Q4"
   var bonus:="+%d"%brief[3] if r.size()>11 else "—"
   rows.append("| `%s` %s | %s · %s | %d × %s | %d | %d | %s | %s |"%[key,r[0],brief[0],r[1],r[4],units,r[5],r[7],signed_changes(extras),bonus])
  rows.append("")
 rows.append("### District travel grant\n")
 rows.append("Next quarter, ordinary claims cost %dM and high claims cost %dM.\n"%[game.grant({"calibration":"032","deals":{"Tools":1},"risk":2},2)*0.001,game.grant({"calibration":"032","deals":{"Tools":1},"risk":1},2)*0.001])
 rows.append("### Cabinet memory weights\n")
 for id in game.cabinet:
  var bio:Dictionary=game.cabinet[id]
  var scores:Dictionary={}
  for entry in bio.memories: scores[entry[0]]=entry[1]
  rows.append("- **"+bio.name+"** — "+signed_changes(scores)+".")
 rows.append("\n### Opening industries by operating district\n")
 rows.append("| Sector | District | Quarterly M | Jobs | Import / power / export % | Industry shares % |")
 rows.append("|---|---|---|---|---|---|")
 for sector in game.current.sectors:
  var r:Array=game.current.sectors[sector]
  var children:=PackedStringArray()
  for child in game.current.industries[sector]: children.append("%s %d"%[child,game.current.industries[sector][child]])
  rows.append("| %s | %s | %d | %d | %d / %d / %d | %s |"%[sector,r[5],game.s.econ.capacity[sector]*0.001,game.s.econ.jobs[sector],r[2],r[3],r[4],", ".join(children)])
 return "\n".join(rows)

func _initialize()->void:
 var version:String=ProjectSettings.get_setting("application/config/version")
 var manual:=FileAccess.get_file_as_string(MANUAL)
 var start_at:=manual.find(START)
 var end_at:=manual.find(END)
 if start_at<0 or end_at<start_at or manual.count(START)!=1 or manual.count(END)!=1:
  print("FAIL handoff table markers")
  quit(1)
  return
 var expected:=manual.left(start_at+START.length())+"\n\n"+tables()+"\n\n"+manual.substr(end_at)
 if OS.get_cmdline_user_args().has("--write") and expected!=manual:
  var f:=FileAccess.open(MANUAL,FileAccess.WRITE)
  if f==null:
   quit(1)
   return
  f.store_string(expected)
  f.close()
  manual=FileAccess.get_file_as_string(MANUAL)
 verify(expected==manual,"rules table changed. Review balance, then run with -- --write")
 for path in ["README.md","docs/development/CURRENT_STATE.md","GAME_RULES_AND_ENGINE.md"]:
  verify(FileAccess.get_file_as_string("res://"+path).contains(version),path+" version")
 verify(manual.contains(game.SLOT),"manual save slot")
 verify(ProjectSettings.get_setting("application/run/main_scene")=="res://main.tscn","entry point")
 var link:=RegEx.new()
 link.compile("\\]\\(([^)]+)\\)")
 for path in ["AGENTS.md","README.md","GAME_RULES_AND_ENGINE.md","docs/development/CURRENT_STATE.md","docs/development/HANDOFF.md","docs/development/BACKLOG.md","docs/development/TEST_PLAN.md","docs/development/KNOWN_ISSUES.md"]:
  var source:String="res://"+path
  verify(FileAccess.file_exists(source),path)
  for match_link in link.search_all(FileAccess.get_file_as_string(source)):
   var target:=match_link.get_string(1).get_slice("#",0)
   if target.is_empty() or target.contains("://"): continue
   verify(FileAccess.file_exists(source.get_base_dir().path_join(target).simplify_path()),path+" → "+target)
 for id in game.briefs:
  verify(id in game.rules and tables().count("| `"+id+"` ")==1,"brief coverage "+id)
 for k in game.unlocks:
  verify(game.rules.has(k),"unknown gate "+k)
 for k in game.rules:
  var row:Array=game.rules[k]
  verify(game.districts.has(row[1]) and (row.size()<=10 or row[10]=="" or game.rules.has(row[10])),"district or prerequisite "+k)
  if row.size()>11: verify(row[11]==106,"majority changed for "+k)
 var clock=Crown.new()
 verify(clock.run_months(1) and clock.get_var("Cash")==2663266 and clock.forecast().close==2389800,"January checkpoint example")
 verify(clock.run_months(1,"february") and clock.close_turn(2) and clock.forecast().close==1059943,"September example")
 var works=Crown.new()
 verify(works.trigger_decree("Port") and works.trigger_decree("Grid") and works.forecast().close==2184800,"hospital example")
 verify(works.close_turn(1) and not works.revealed("Extension") and works.close_turn(2) and works.revealed("Extension"),"completion example")
 var sh:=FileAccess.get_file_as_string("res://tools/test.sh")
 var ps:=FileAccess.get_file_as_string("res://tools/test.ps1")
 for script in DirAccess.get_files_at("res://tests"):
  if script.ends_with(".gd") and script!="capture_baseline.gd":
   verify(sh.contains("tests/"+script) and ps.contains("tests/"+script),"runner coverage "+script)
 print("Handoff ",version," • ",game.rules.size()," policies • failures ",failures)
 quit(failures)
