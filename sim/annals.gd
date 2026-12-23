extends RefCounted

## Called once from monthly posting. The Gazette preserves the contemporary account.
static func entry(g:RefCounted,m:int,cut:bool)->String:
 var note:=""
 match m:
  1: note="Leda sends a picture of three empty transfer forms. The generator has fuel." if g.get_var("Fuel") else "A father at Venn asks the transfer desk if there’s a seat in the ambulance for him."
  2: note="A nurse opens a window in the ward for the first time in weeks. Someone has set the heat too high." if g.get_var("ward_answered") else "The hospital sends its winter maintenance log to the palace."
  3: note="A depot clerk takes the red hold label off his screen. Now the installers can have the transformer." if g.get_var("Port") else "The Cavo warehouse adds another month of storage to the disputed invoice."
  4: note="The college refund queue stretches into the courtyard. A student uses her deposit to buy a second-hand laptop." if g.statute("Education")=="Tuition" else "A college tutor sends the cabinet a timetable with the last bus home highlighted."
  5: note="The first overseas licensing exam takes place in Venn. A retired engineer comes back to mark papers." if g.statute("Migration")=="Visas" else "A Daran school asks how many desks to keep free for families coming back from Mera."
  6: note="At Cavo, apprentices sign their first payslips. One of them asks Rima to sign the back as well." if g.get_var("Training") else "The yard takes down its summer training rota. Two tutors apply for ferry work."
  7: note="A refrigerated container clears the shared inspection lane. Forty-seven replacement compressors are on their way." if g.get_var("Corridor") else "The evening forecast adds a new line below the temperature. It lists the nearest place to sleep in the cool."
  8: note="The supply ship radios from outside the harbour. Its refrigerated lockers held through the night." if g.get_var("lit_port") else "The harbour cafés serve breakfast at four to passengers who spent the night in the terminal."
  9: note="The debt office confirms the rollover. Elena leaves the principal on next year’s board." if g.get_var("Bond") else "The Treasury confirms payment of the September note. Elena crosses 600 million off the debt schedule."
  10: note="The Speaker’s new protection officers walk the route to the chamber in plain clothes." if g.statute("Security")=="Civil" else "The Speaker sends a map of safe routes to the chamber to every deputy."
  11: note="A district reporter finds the contract for her own street in the public register. She rings the contractor about a missing ramp." if g.statute("Liberties")=="Open" else "A local paper prints the names of the volunteers who kept the heat shelters open."
  12: note="At midnight the staff put a second chair at the kitchen table. Elin brings down the good cups."
 if m==8 and g.get_var("air_drop"): note="A cargo crew at Kes unloads the first empty pallets. The ferry terminal stays open overnight."
 if m==8 and g.get_var("evac"): note="Engineers wave the last foot passengers aboard. The cargo ramp stays shut."
 if cut: note+=" Rolling power cuts interrupt the evening shift."
 return note
