extends RefCounted

## Immutable biography rules. Opening answer indexes are part of schema 1.
const SEQ = ["chair","1","2","4","5","3","family","6","7","8","9","10","11","12","address"]
const TRAITS = [
 [[0,2,1,0],[2,1,0,0],[0,-1,0,1],[0,1,0,0]],
 [[1,0,1,0],[0,0,-1,0],[0,1,0,1]],
 [[0,2,0,0],[1,0,0,2],[0,0,0,-2]],
 [[0,0,1,0],[1,0,0,0],[0,1,0,0]],
 [[2,0,0,0],[-2,0,0,0],[1,0,0,1],[-1,0,0,0]],
 [[0,0,1,0],[0,0,2,0],[0,0,1,0]],
 [[-1,0,0,-2],[1,0,0,1],[0,0,-1,2]],
 [[1,2,0,0],[0,-2,1,0],[0,-1,-2,0]]]

static func answer(state: Dictionary, key: String) -> int:
 return int(state.answers.get(key,-1))

static func line(state: Dictionary, data: Dictionary, key: String) -> String:
 return data.q[key][1][answer(state, key)] if answer(state, key)>=0 else "Kept private"

static func profile(state: Dictionary) -> String:
 var axes = [0,0,0,0]
 for i in range(8):
  var a = answer(state, str(i+5))
  if a>=0:
   for j in range(4):
    axes[j]+=TRAITS[i][a][j]
 var words=[]
 for j in range(4):
  if abs(axes[j])>=2:
   words.append(["consultative","candid","warm","reforming"][j] if axes[j]>0 else ["independent","discreet","reserved","traditional"][j])
 return "Still taking shape" if words.is_empty() else ", ".join(words).capitalize()
