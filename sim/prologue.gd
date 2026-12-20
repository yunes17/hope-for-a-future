extends RefCounted
## Authored scene graph, independent from Control nodes and the economic simulation.
## Answer indices retain their schema-1 meanings. Unvisited memories remain unspecified.
const Biography = preload("res://sim/biography.gd")
const FINISH = "@desk"
var graph: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://content/prologue.json"))
var node_id: String = graph.start
var king: String = "Sam"
var answers: Dictionary = {}
var trail: Array = []
var response: String = ""
var history: Array[Dictionary] = []

func _init() -> void:
 for key in Biography.SEQ:
  answers[key] = -1

func current() -> Dictionary:
 return graph.nodes.get(node_id, {})

func scene_body(node: Dictionary) -> String:
 var prefix: String = ""
 for variant in node.get("variants", []):
  var matched: bool = true
  for key in variant.when:
   if answers.get(key, -1) != int(variant.when[key]): matched=false
  if matched:
   prefix=variant.prefix
   break
 return (prefix+str(node.body)).replace("{king}", king)

func complete() -> bool:
 return node_id == FINISH

func choose(index: int, name_text: String = "") -> bool:
 if complete(): return false
 var node: Dictionary = current()
 if index < 0 or index >= node.choices.size(): return false
 var choice: Dictionary = node.choices[index]
 history.append({"node":node_id,"king":king,"answers":answers.duplicate(true),"trail":trail.duplicate(true),"response":response})
 if node.get("name", false):
  var clean: String = name_text.strip_edges().left(40)
  king = clean if not clean.is_empty() else "Sam"
 for key in choice.get("answer", {}):
  answers[key] = int(choice.answer[key])
 trail.append([node_id,index])
 response = choice.get("reply", "")
 node_id = choice.next
 return true

func back() -> bool:
 if history.is_empty() or complete(): return false
 var snapshot: Dictionary = history.pop_back()
 node_id = snapshot.node
 king = snapshot.king
 answers = snapshot.answers
 trail = snapshot.trail
 response = snapshot.response
 return true

func apply_to(state: Dictionary) -> bool:
 if not complete() or answers.address < 0: return false
 state.king = king
 state.answers = answers.duplicate(true)
 # Optional additive metadata. Legacy schema-1 saves omit it.
 state.prologue = {"version":1,"trail":trail.duplicate(true)}
 return true

## Replay the precise route when validating a save or displaying the journal.
static func replay(record: Variant) -> RefCounted:
 if not record is Dictionary or record.get("version") != 1 or not record.get("trail") is Array:
  return null
 var run = load("res://sim/prologue.gd").new()
 for entry in record.trail:
  if not entry is Array or entry.size() != 2 or entry[0] != run.node_id or not (entry[1] is int or entry[1] is float):
   return null
  if not is_finite(float(entry[1])) or float(entry[1]) != floor(float(entry[1])) or entry[1] < 0 or entry[1] > 100:
   return null
  if not run.choose(int(entry[1])): return null
 return run if run.complete() else null

func journal_entries() -> Array[String]:
 var result: Array[String] = []
 for entry in trail:
  var note: String = graph.nodes[entry[0]].choices[int(entry[1])].get("journal", "")
  if not note.is_empty(): result.append(note)
 return result
