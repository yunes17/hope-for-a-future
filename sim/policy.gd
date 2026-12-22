extends RefCounted
## Compatibility boundary for the historical accounting and authoring tables.
var title:String
var district:String
var problem:String
var advice:String
var cost:int
var authority:int
var quarters:int
var deadline:int
var effects:Dictionary
var news:String
var requires:String
var votes:int

func _init(row:Array)->void:
 title=row[0]
 district=row[1]
 problem=row[2]
 advice=row[3]
 cost=int(row[4])
 authority=int(row[5])
 quarters=int(row[6])
 deadline=int(row[7])
 effects=row[8]
 news=row[9]
 requires=row[10] if row.size()>10 else ""
 votes=int(row[11]) if row.size()>11 else 0

static func pack(r:Dictionary)->Array:
 var packed:Array=[r.title,r.district,r.problem,r.advice,r.cost,r.authority,r.quarters,r.deadline,r.effects,r.news]
 if r.has("requires") or r.has("votes"): packed.append(r.get("requires",""))
 if r.has("votes"): packed.append(r.votes)
 return packed
