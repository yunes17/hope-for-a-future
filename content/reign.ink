EXTERNAL GetVar(key)
EXTERNAL SetFlag(key, value)
EXTERNAL TriggerDecree(key)
EXTERNAL Shift(key, amount)
-> winter

=== winter ===
The first ferry into Lyr is usually full of commuters. This morning its passengers are carrying flowers.
From an upstairs window you watch them join the queue outside the palace. The woman at the gate is taking the plastic sleeves off the bouquets so the wind won’t carry them into the harbour.
At six this morning your mother, Queen Mara of Varenna, died in her sleep. You became king before anyone had time to wake you.
+ [Stay by the window] -> phone

=== phone ===
Your phone vibrates against the sill. It’s Elin, your younger sister.
“I’m at the gate. They’ve sent the people from Venn round to the service entrance. Can you come down?”
Behind her, a man is reading out names. You recognise the voice of your uncle Tomas, who runs the royal household.
+ [Go down to the gate] -> gate

=== gate ===
Elin is holding one end of a wreath. At the other is a woman in blue hospital scrubs.
“Leda,” the woman says, freeing a hand. “Night nurse at Venn. We’ve been on the road since five.”
Tomas shows you the funeral plan. Only the clergy of the Lantern Church, the faith of the royal household, may enter by the front steps. The inland congregations of the River Fellowship have been assigned a side chapel.
“We’re all on the same ward,” Leda says. “Which door do the rest of us take?”
+ [“Come in together. I’ll take the other end.”]
    ~ SetFlag("shared_steps", true)
    ~ Shift("River", 2)
    ~ Shift("Elin", 2)
    ~ Shift("Tomas", -1)
    Elin slips you the wreath. By the time Tomas catches up, the whole night shift is inside.
    -> ward
+ [“Uncle, keep the procession as planned. I’ll receive the ward in the chapel.”]
    ~ Shift("Lantern", 2)
    ~ Shift("Tomas", 2)
    ~ Shift("Elin", -1)
    Tomas opens the chapel himself. Elin waits until the nurses have passed. “I wish you’d told me. I’d already promised them.”
    -> ward

=== ward ===
Leda stays behind to write in the book of condolences. Halfway down the page her phone rings.
“Red socket. The one under the sink.” She listens. “Yes, the fridge too.”
She hangs up. “Sorry. The west wing’s lost power again. Your mother came out last winter. She made them show her the backup circuit.”
+ [“I worked in a supply depot. Who signed for the replacement?”]
    ~ SetFlag("depot", true)
    “Nobody. It’s still sitting on the quay.” She takes a delivery slip out of her bag. “We were hoping to give her this.”
    -> slip
+ [“I grew up in Venn. Is the old kitchen still on the ward circuit?”]
    ~ SetFlag("venn_home", true)
    ~ Shift("Inland", 2)
    “You remember that kitchen? We moved the kettle in October. It kept tripping the breaker.” She shows you the delivery slip for the missing replacement.
    -> slip
+ [“Tell me what you need before tonight.”]
    “Fuel for the generator. And someone to find out why the replacement is still on the quay.” She gives you a folded delivery slip.
    -> slip

=== slip ===
The freight release bears the seal of the royal household. Below it someone has written HOLD FOR REVIEW.
Elin leans over your shoulder. “That’s Uncle Tomas’s handwriting.”
The palace clerk comes looking for you. The accession proclamation is ready for your signature. Behind him, Tomas is already heading upstairs.
+ [Take the slip and follow him] -> END

=== study ===
Tomas shuts the study door. “The carrier belongs to a trustee of our family foundation. I held the shipment when I found out. Your sister wants an inquiry before we bury your mother.”
Elin comes in without knocking. “I want the hold lifted. And I want a copy of that slip before it disappears.”
+ [Hand Elin the original. Keep a copy for the council.]
    ~ SetFlag("copy", true)
    ~ Shift("Elin", 2)
    ~ Shift("Tomas", -2)
    Tomas puts his keys on the desk. “I’d have given you the file if you’d asked.”
    -> council
+ [“Tomas, bring me the freight register tonight. Keep this in the family until then.”]
    ~ SetFlag("private", true)
    ~ Shift("Tomas", 2)
    ~ Shift("Elin", -2)
    Elin takes a photograph of the slip before you can fold it. “Just in case.”
    -> council

=== council ===
At the oath ceremony you see {GetVar("shared_steps") > 0:the nurses together in the front pew|Elin beside the nurses in the side chapel}. When you finish reading the Charter, the Speaker hands you the royal seal.
Your first visitor is Iven Tal, the prime minister. His government holds 112 of the Assembly’s 210 seats.
“The palace controls the ports and emergency stores. Your seal will get fuel to Venn today. A new substation needs money from my budget, and I have to get that through the Assembly.”
+ [“Open the emergency stores today.”  •  40M and 1 authority]
    ~ TriggerDecree("Fuel")
    Tal calls the duty officer. “Get a driver to the depot. I have the king’s order.”
    -> END
+ [“Bring the other claims on those stores to my desk first.”]
    “I’ll send the district reports up with the ledger. The nurses will need an answer before we close the quarter.”
    -> END

=== spring ===
{GetVar("Fuel") > 0:Leda sends a photograph of the generator log. The ward got through winter without moving a patient.|Leda sends the transfer list. Three patients spent the coldest night in the corridor of another hospital.}
At the spring budget hearing, the Speaker asks who held up the transformer.
{GetVar("Elin") >= 2:Elin slides a signed statement under your hand. “You can use my name.”|Elin takes her seat in the public gallery. She has brought her own lawyer.}
+ {GetVar("Elin") >= 2} [Call Elin as a witness.]
    ~ SetFlag("witness", true)
    ~ Shift("Chamber", 3)
    ~ Shift("Tomas", -2)
    The Speaker enters her evidence in the record. Two undecided members ask to see the contract.
    -> END
+ [Release the freight register to the committee.]
    ~ SetFlag("register", true)
    ~ Shift("Chamber", 1)
    The clerk breaks the seal in front of the committee. Tomas leaves before the reading.
    -> END
+ [Invoke household privilege and withhold the names.]
    ~ Shift("Tomas", 2)
    ~ Shift("Chamber", -3)
    The Speaker records your refusal. The government whip quietly revises his count.
    -> END

=== summer ===
A heat wave brings the coastal pumps and inland clinics close to their limit. At the palace, the two faith councils bring rival plans for using their halls as cooling centres.
{GetVar("River") < GetVar("Lantern"):The River delegates have brought a petition about the funeral seating.|The Lantern delegation asks for guarantees that coastal families will still have places.}
+ [Give the first delivery to the inland congregations.]
    ~ Shift("River", 2)
    ~ Shift("Inland", 2)
    ~ Shift("Coast", -1)
    The first truck turns inland. The harbour district asks when the next one is coming.
    -> END
+ [Use the port network to reach the coastal halls first.]
    ~ Shift("Lantern", 2)
    ~ Shift("Coast", 2)
    ~ Shift("Inland", -1)
    The port opens its warehouses. Inland mayors request a separate hearing.
    -> END

=== autumn ===
The annual council meets in the dining room. This time you sit in your mother’s chair.
{GetVar("copy") > 0:Elin places the original delivery slip on the table.|Elin lays a print of her photograph beside the sealed register.}
Tomas asks to keep control of the household accounts. “Someone has to tell these contractors no.”
+ [Place the accounts under an independent auditor.]
    ~ Shift("Chamber", 2)
    ~ Shift("Elin", 1)
    ~ Shift("Tomas", -2)
    ~ SetFlag("auditor", true)
    Tomas surrenders the keys. He asks the clerk to forward his personal letters.
    -> END
+ [Retain Tomas and require him to report directly to you.]
    ~ Shift("Tomas", 2)
    ~ Shift("Chamber", -2)
    Elin leaves her copy with the Speaker. Tomas takes the keys back.
    -> END

=== quay ===
The foreman at Cavo turns his camera towards a warehouse. On the screen you can see the transformer, still strapped to a flatbed.
{GetVar("depot") > 0:“You’ve worked dispatch. Look at the seal number on the left.” The last two digits differ from Leda’s copy.|“There are two different seals on the paperwork,” he says. “I need to know whose manifest to use.”}
+ [Send the duplicate to the Assembly clerk.]
    ~ Shift("Chamber", 1)
    ~ Shift("Tomas", -1)
    ~ SetFlag("manifest",true)
    “I’ll keep the original here. Your uncle’s office will know who sent it.”
    -> END
+ [Have the household check both numbers privately.]
    ~ Shift("Tomas", 1)
    ~ Shift("Coast", 1)
    ~ SetFlag("manifest",true)
    The foreman calls back before lunch. The coast guard has cleared the warehouse. The royal hold still needs your seal.
    -> END

=== bedside ===
Leda answers from the ward. Someone in the background is trying to find a missing pair of slippers.
{GetVar("Fuel") > 0:“We have fuel. The people from the coast heard what it cost them. They’d like to speak to you.”|“You can hear the alarm from here. We’re making a list of patients we can move.”}
+ [Invite the coastal delegation to the next council.]
    ~ Shift("Coast",1)
    ~ SetFlag("ward_call",true)
    “Give them the afternoon slot. The first ferry doesn’t get in until eleven.”
    -> END
+ [Ask Leda to send the ward’s account to the Speaker.]
    ~ Shift("Inland",1)
    ~ SetFlag("ward_call",true)
    “I’ll get the porter to sign it too. He’s the one who moved the beds.”
    -> END
