EXTERNAL GetVar(key)
EXTERNAL SetFlag(key, value)
EXTERNAL TriggerDecree(key)
EXTERNAL Shift(key, amount)
-> winter

=== winter ===
Your mother has been dead for eleven days. At seven on the morning after her funeral, she rings to remind you to put the bins out.
“Wednesday, love. Both of them this week.”
There’s a little scrape, then the recording starts again. You’re standing barefoot in the palace kitchen in Lyr, listening to the alarm on your old phone.
+ [Let it play once more.]
    ~ SetFlag("kept_voice", true)
    On the third pass you hear somebody sneeze in the background.
    -> sister
+ [Turn it off and put the kettle on.]
    The switch clicks back up. You’ve forgotten the water.
    -> sister

=== sister ===
{GetVar("kept_voice") > 0:“That sneeze is me.”|“For the record, the recycling goes out on Fridays now.”}
Elin, your younger sister, is sitting on the floor against the cupboards. She’s spent half the night getting the pins out of her hair. There’s a tidy little pile of them on a saucer.
“I took her to see your first flat. She was appalled you’d have to remember bin day yourself.” Elin holds out a hand for the phone. “Where did you find that thing?”
+ [“In my toolbox. I used it to photograph the wiring before I took a panel apart.”]
    ~ SetFlag("engineer",true)
    ~ Shift("Energy",2)
    “Oh God. The summer you worked on the grid. Every time I rang you I got a photograph of a fuse box.”
    “You kept asking what I was doing.”
    “I was trying to find out if you were free for lunch.”
    -> lunch
+ [“In my old dispatch bag. I carried it on every night shift at the depot.”]
    ~ SetFlag("depot",true)
    ~ Shift("Authority",1)
    “The one with the silver stripes? Mum used to spot you on the quay from her window.”
    “Half the port wore those.”
    “She waved at half the port.”
    -> lunch
+ [“In the tin where I kept the rent receipts. Back when I did the books for the housing cooperative.”]
    ~ SetFlag("accounts",true)
    ~ Shift("Chamber",1)
    “You charged me for a broken window.”
    “You broke a window.”
    “I was throwing you the keys. You’d locked yourself out.”
    -> lunch

=== lunch ===
You sit down beside her. A hairpin digs into your heel.
“I went to that flat yesterday,” Elin says. “After the burial. I sat on the step with a bag of oranges like an idiot. I nearly called you.”
+ [“You still have a key. You’ve always been the one person who could let yourself in.”]
    ~ SetFlag("key",true)
    ~ Shift("Elin",2)
    She pulls a key from the chain round her neck. “I was afraid you’d changed the lock.”
    “It sticks. Lift the door a bit.”
    -> message
+ [“I wish you had. I owe you a call. About three years’ worth, actually.”]
    ~ SetFlag("estranged",true)
    ~ Shift("Elin",-1)
    “Three years and a birthday.” She nudges your knee. “I’d have settled for a terrible card from a petrol station.”
    “Can we start with breakfast?”
    “I’ve still got the oranges.”
    -> message
+ [“After Dad went into hospital, we only ever called each other with bad news.”]
    ~ SetFlag("carers",true)
    ~ Shift("Elin",1)
    “I used to start every call with ‘He’s fine.’ Even when I was ringing the dentist.” She leans her head against the cupboard. “He asked me to bring him the sports pages today.”
    -> message

=== message ===
Elin hands the phone back. “Could you send me that recording? I’ve got hours of Queen Mara opening things. I’d quite like twelve seconds of Mum.”
You send it. For a moment the two phones are side by side on the tiles.
Then hers lights up. A message from Leda, a night nurse from Venn, the inland hospital district. She and her colleagues came to the funeral yesterday.
“They’re still outside,” Elin says. “I told them I’d get them five minutes with you before their bus leaves. You can say no.”
+ [“She always wrote back to people. I want to keep that part of her job. Tell them I’ll call the ward myself.”]
    ~ SetFlag("listen",true)
    ~ Shift("Inland",1)
    “Your number, then. I’m not spending the rest of my life pretending to be your secretary.” She waits while you type it in.
    -> gate
+ [“I spent yesterday being told where to stand. Today I want to be the one who opens the door.”]
    ~ SetFlag("command",true)
    ~ Shift("Authority",1)
    “All right, Your Majesty.” She looks down. “Shoes first, though.”
    -> gate
+ [“I’d like us to do this together. I don’t want to lose my sister to this job as well.”]
    ~ SetFlag("family_first",true)
    ~ Shift("Elin",1)
    “Then promise me one breakfast a week. Just us. Nobody taking minutes.”
    “Wednesdays?”
    “You’ve already got the alarm.”
    -> gate

=== gate ===
By the time you reach the courtyard, the nurses have put on their coats. Your uncle Tomas, who runs the royal household, is trying to direct half of them to a side entrance.
“It’s the memorial breakfast,” he explains. “The Lantern Church hosts the main hall. The River Fellowship has the chapel.” The royal family worships with the Lantern clergy. Most inland congregations belong to the Fellowship.
Leda has a tray of coffees balanced on one hand. “I’ve got two milky ones here. Do you know which church they belong to?”
+ [Take the tray. “Come in together. I know where they keep the sugar.”]
    ~ SetFlag("shared_steps", true)
    ~ Shift("River", 2)
    ~ Shift("Elin", 2)
    ~ Shift("Tomas", -1)
    The first man through the door takes both coffees. “Both mine,” he admits. “I’ve been up since Tuesday.”
    -> ward
+ [“Uncle, keep the service as planned. I’ll have breakfast with the ward in the chapel.”]
    ~ Shift("Lantern", 2)
    ~ Shift("Tomas", 2)
    ~ Shift("Elin", -1)
    Tomas opens the chapel. Elin waits for the nurses to pass. “Next time tell me before I promise them a seat at our table.”
    -> ward

=== ward ===
Halfway through breakfast Leda’s phone rings.
“Red socket. The one under the sink.” She listens. “Yes, the fridge too.”
She hangs up. “Sorry. The west wing’s lost power again. Your mother came out last winter. She made them show her the backup circuit.”
+ {GetVar("engineer") > 0} [“I used to test those circuits. Is the red one carrying the whole ward?”]
    “Two fridges and the kettle, if nobody catches us.” She unfolds a delivery slip. “We were supposed to have a new transformer by now.”
    -> slip
+ {GetVar("depot") > 0} [“Who signed for the replacement?”]
    “Nobody. It’s still sitting on the quay.” She retrieves a delivery slip from her bag.
    -> slip
+ {GetVar("accounts") > 0} [“Has the carrier already been paid?”]
    “Twice, according to our bookkeeper. I brought the slip. Would you mind looking?”
    -> slip
+ [“What do you need before tonight?”]
    “Fuel. And someone to find out why the replacement is still on the quay.” She gives you a folded delivery slip.
    -> slip

=== slip ===
The freight release bears the seal of the royal household. Below it someone has written HOLD FOR REVIEW.
Elin leans over your shoulder. “That’s Uncle Tomas’s handwriting.”
The palace clerk comes looking for you. The Assembly is waiting to hear your regnal name at the oath ceremony. Behind him, Tomas is already heading upstairs.
+ [Take the slip and follow him] -> END

=== study ===
“King KINGNAME,” Elin tries out in the corridor. “I’ll need a little practice.”
{GetVar("key") > 0:“You’ve got until we reach the door.” She hooks a finger through the chain round her neck and grins.}
{GetVar("estranged") > 0:You slow down a little so she can catch up. You used to take these stairs two at a time together.}
{GetVar("carers") > 0:“Dad wants the first signed copy,” she says. “Apparently he’s going to frame it next to your swimming certificate.”}
+ [Knock on your uncle’s door.] -> office

=== office ===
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
An hour later, at the oath ceremony, you see {GetVar("shared_steps") > 0:the nurses together in the front pew|Elin saving a place for Leda in the gallery}. When you finish reading the Charter, the Speaker hands you the royal seal.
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
{GetVar("Tariff") > 0:Elin hands you a bill on the way into the chamber. “Leda’s. See the bit about energy support? She thought she’d filled something in wrong. I had to tell her we voted for it.”}
{GetVar("Rebate") > 0:“The credit came through on Wednesday,” Leda writes. “I took my dad out for soup. He insisted on paying his half.”}
{GetVar("key") > 0:Elin has left oranges on your kitchen table. She got the door open on the second try.}
{GetVar("estranged") > 0:There’s a petrol station birthday card on your desk. Inside, Elin has written “Two years left to go.”}
{GetVar("carers") > 0:Elin rings before the hearing. “He’s fine,” she says, and you both laugh.}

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
{GetVar("accounts") > 0:The cooperative has sent its summer accounts. You recognise the treasurer’s habit of drawing a little sun beside every bill paid on time. This month the margin is blank.}
{GetVar("depot") > 0:Your old shift supervisor sends the loading rota. Your name has finally come off the emergency contact list. In its place someone has written “Try the palace.”}
{GetVar("engineer") > 0:Your old grid crew sends you a photograph of a scorched relay. Elin replies to the group before you can. “He’s free for lunch, if that’s what you meant.”}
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
{GetVar("food") < 5400:Elin is wrapping the leftover bread in a napkin. “Do you remember when we used to feed the ends to the gulls? The woman at the bakery told me people buy them by the bag now.”}
{GetVar("unemployment") > 1450:There’s a message on your old phone from the quay. A supervisor you know is asking if the palace is hiring. He’s asking for himself.}
{GetVar("family_first") > 0:{GetVar("breakfast") > 0:Elin sets two places before the household arrives. Wednesday breakfast has survived the year.|Elin has stopped putting Wednesdays in your diary.}}
{GetVar("listen") > 0:{GetVar("called") > 0:Leda’s handwritten note begins “Dear KINGNAME”. She’s crossed out “Your Majesty”.|A reminder on your phone still reads “Ring the ward”.}}
{GetVar("command") > 0:{GetVar("Port") > 0:Tomas has framed your first release order. He hung it where the old household warrants used to be.|Tomas has brought the unsigned freight release. “You wanted to open the door yourself,” he says.}}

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

=== february ===
It’s Wednesday. {GetVar("kept_voice") > 0:Your mother’s voice wakes you a minute before the phone rings.|The kettle has just boiled when the phone rings.}
Elin is downstairs with breakfast. Leda is on the other line. A cold snap has taken another feeder out of service. The ward has enough heat until noon.
{GetVar("engineer") > 0:You recognise the fault code. The crew can safely switch one of the reserve lines.}
{GetVar("listen") > 0:“You gave me this number,” Leda says. “I hope you meant it.”}
{GetVar("family_first") > 0:Elin looks at the two plates. “I could put yours in the oven.”}
+ {GetVar("Energy") >= 2} [Take Leda’s call and switch two reserve units to Venn.]
    ~ SetFlag("called",true)
    ~ Shift("Energy",-2)
    ~ Shift("Inland",1)
    The connection crackles. “Hear that?” Leda asks. Somewhere on the ward a child is complaining that his radiator is too hot.
    -> END
+ [Keep breakfast with Elin. Ask the port to lend its mobile generator.]
    ~ SetFlag("breakfast",true)
    ~ Shift("Elin",1)
    ~ Shift("Coast",-1)
    Elin halves an orange. “Mum always gave me the half with the sticker.” The port cancels a ferry sailing to spare the generator.
    -> END

=== august ===
At midnight the grid dispatcher sends a photograph of the harbour. Only the red navigation lights are on.
{GetVar("Grid") > 0:The new substation gives the inland team room to help.|The inland team is holding what little capacity it has for Venn.}
{GetVar("Energy") < 2:The reserve is too low for a full restart.}
+ {GetVar("Energy") >= 2} [Spend two reserve units to restart the harbour.]
    ~ Shift("Energy",-2)
    ~ Shift("Coast",2)
    ~ SetFlag("lit_port",true)
    All along the quay, the lamps come on in pairs. The dispatcher sends the same photograph again.
    -> END
+ [Keep the reserve for hospitals. Accept a night without ferries.]
    ~ Shift("Coast",-1)
    ~ Shift("Chamber",-1)
    The harbour master opens the waiting room. At dawn the first paper carries a photograph of families asleep on benches.
    -> END
