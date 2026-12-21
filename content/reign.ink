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
“They stayed at the parish hostel overnight,” Elin says. “They’re at the gate now.” She checks the time. “I told them I’d get them five minutes with you before their bus leaves. You can say no.”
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
Leda sits beside you at breakfast. She has drawn a little map of the hospital on a paper napkin. Before she can explain the thick line down the middle, her phone rings.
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
“Are you sure?”
“He used to mark our schoolwork, remember? Look at the way the R goes right through the line.”
Leda glances at the clock. “I have to get the bus. Keep the slip. I took a picture of it.”
The palace clerk comes looking for you. “We leave for the Assembly at eleven. The printers need your name by ten.” He gives you his pen. Behind him, Tomas is already heading upstairs.
+ [Sign the proclamation before following Tomas] -> END

=== study ===
“King KINGNAME,” Elin tries out in the corridor. “I’ll need a little practice.”
{GetVar("key") > 0:“You’ve got until we reach the door.” She hooks a finger through the chain round her neck and grins.}
{GetVar("estranged") > 0:You slow down a little so she can catch up. You used to take these stairs two at a time together.}
{GetVar("carers") > 0:“Dad wants the first signed copy,” she says. “Apparently he’s going to frame it next to your swimming certificate.”}
+ [Knock on your uncle’s door.] -> office

=== office ===
Tomas is trying to work the little brass catch on his briefcase. He used to open it one-handed, usually with a grandchild hanging off the other arm.
“Give it here.” You push the lid down until the catch gives. Inside, on top of the invoices, is yesterday’s order of service.
“I nearly rang her about this on Monday,” he says. “Got as far as picking up the phone.”
He lays the dispatch sheet beside yours. “A trustee of our family foundation owns the carrier. If I’d let that truck leave without a review, we’d have been accused of paying our own people twice.”
“How long have you known?”
“Since the week before she died.”
Elin comes in without knocking. “Can we get the truck moving while you check the invoices? The ward can’t wait for the accountants.”
Tomas takes off his glasses. “Yes. If you sign the release, I’ll take responsibility for the delay. I should have brought it to you sooner.”
+ [Hand Elin the original. Keep a copy for the council.]
    ~ SetFlag("copy", true)
    ~ Shift("Elin", 2)
    ~ Shift("Tomas", -2)
    “Let me find the first invoice too,” Tomas says. “You’ll need both if you’re going to explain why I stopped it.”
    -> council
+ [“Tomas, bring me the freight register tonight. Keep this in the family until then.”]
    ~ SetFlag("private", true)
    ~ Shift("Tomas", 2)
    ~ Shift("Elin", -2)
    “Can I photograph it for our records?” Elin waits for your nod. “I think the nurses deserve an explanation. I’ll leave that call to you.”
    -> council

=== council ===
At noon you look up from the floor of the Assembly and see {GetVar("shared_steps") > 0:Elin waving from the front row|Elin still holding the folded napkin from breakfast}. When you finish reading the Charter, the Speaker hands you the royal seal.
By two you’re back in the study. Iven Tal, the prime minister, has brought a cheese sandwich cut into four triangles. He offers you two.
“Your mother used to feed me on days like this. I thought somebody should remember to feed you.”
He unfolds the division list. His coalition has 112 of the Assembly’s 210 seats. Six names are circled.
“Those six represent ferry towns. If we send fuel inland, they want to know which sailings they’ll lose.”
“The palace controls the ports and emergency stores. Your seal will get fuel to Venn today. The engineers can draw up a proposal for the Assembly once the transformer leaves the quay.”
+ [“Open the emergency stores today.”  •  40M and 1 authority]
    ~ TriggerDecree("Fuel")
    Tal calls the duty officer. “Get a driver to the depot. I have the king’s order.”
    -> END
+ [“Bring the other claims on those stores to my desk first.”]
    “I’ll send the district reports up with the ledger. The nurses will need an answer before we close the quarter.”
    -> END

=== spring ===
The last week of March goes into a brown box marked WINTER ACCOUNTS. On the first morning of April a clerk wheels it into the Assembly. The Speaker has asked for the hospital’s delivery slip.
{GetVar("Port") > 0:The transformer has left the quay. The committee still wants to know who delayed it.|The transformer is still on the quay. The committee has asked the port to preserve the original records.}
{GetVar("Tariff") > 0:Elin hands you a bill on the way into the chamber. “Leda’s. See the bit about energy support? She thought she’d filled something in wrong. I had to tell her we voted for it.”}
{GetVar("Rebate") > 0:“The credit came through on Wednesday,” Leda writes. “I took my dad out for soup. He insisted on paying his half.”}
{GetVar("key") > 0:Elin has left oranges on your kitchen table. She got the door open on the second try.}
{GetVar("estranged") > 0:There’s a petrol station birthday card on your desk. Inside, Elin has written “Two years left to go.”}
{GetVar("carers") > 0:Elin rings before the hearing. “He’s fine,” she says, and you both laugh.}

{GetVar("Fuel") > 0:Leda sends a photograph of the generator log. The ward got through winter without moving a patient.|Leda sends the transfer list. In January, three patients spent the coldest night in the corridor of another hospital.}
At the spring budget hearing, the Speaker asks who held up the transformer.
{GetVar("Elin") >= 2:Elin slides a signed statement under your hand. “You can use my name.”|Elin squeezes your shoulder. “I’d rather stay out of the papers. I’ll be right behind you.”}
+ {GetVar("Elin") >= 2} [Call Elin as a witness.]
    ~ SetFlag("witness", true)
    ~ Shift("Chamber", 3)
    ~ Shift("Tomas", -2)
    Elin adjusts the microphone. “I want it written down that my uncle taught me to read a freight bill. He’s the reason I knew which line to look at.”
Tomas looks up for the first time. She meets his eye and reads the date aloud. Two undecided members ask for the contract.
    -> END
+ [Release the freight register to the committee.]
    ~ SetFlag("register", true)
    ~ Shift("Chamber", 1)
    The clerk breaks the seal in front of the committee. Tomas moves his chair so the clerk can spread out the invoices.
    -> END
+ [Invoke household privilege and withhold the names.]
    ~ Shift("Tomas", 2)
    ~ Shift("Chamber", -3)
    The Speaker records your refusal. The government whip quietly revises his count.
    -> END

=== summer ===
In June, the clerks stop bringing you the reservoir figures each Friday. By the first week of July you’re getting them twice a day.
{GetVar("Water") > 0:The repaired wells in Daran have bought the farms a little time.|The mayor of Daran reports that three wells are running dry.}
{GetVar("accounts") > 0:The cooperative has sent its summer accounts. You recognise the treasurer’s habit of drawing a little sun beside every bill paid on time. This month the margin is blank.}
{GetVar("depot") > 0:Your old shift supervisor sends the loading rota. Your name has finally come off the emergency contact list. In its place someone has written “Try the palace.”}
{GetVar("engineer") > 0:Your old grid crew sends you a photograph of a scorched relay. Elin replies to the group before you can. “He’s free for lunch, if that’s what you meant.”}
A heat wave brings the coastal pumps and inland clinics close to their limit. At the palace, the two faith councils bring rival plans for using their halls as cooling centres.
{GetVar("River") < GetVar("Lantern"):The River delegates have brought a petition about the two separate breakfasts in January.|The Lantern delegation asks for guarantees that coastal families will still have places.}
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
On the first Sunday of October, Elin brings the household books to lunch. The cover is warped where someone set down a wet glass. She traces the ring with a finger. “She always blamed us for that.” You had agreed to settle the future of the accounts before the Assembly’s December confidence vote.
{GetVar("Bond") > 0:September’s note has been rolled over. Tal has sent the first interest statement.|The September note has been paid. Tal has underlined the remaining cash balance twice.}
{GetVar("food") < 5400:Elin is wrapping the leftover bread in a napkin. “Do you remember when we used to feed the ends to the gulls? The woman at the bakery told me people buy them by the bag now.”}
{GetVar("unemployment") > 1450:There’s a message on your old phone from the quay. A supervisor you know is asking if the palace is hiring. He’s asking for himself.}
{GetVar("family_first") > 0:{GetVar("breakfast") > 0:Elin sets two places before the household arrives. Wednesday breakfast has survived the year.|{GetVar("lunch") > 0:Elin brings a bag of rolls. “Breakfast at lunchtime. We’re getting quite good at this.”|Elin nudges your plate closer. “Eat before it gets cold.”}}}
{GetVar("listen") > 0:{GetVar("called") > 0:Leda’s handwritten note begins “Dear KINGNAME”. She’s crossed out “Your Majesty”.|{GetVar("generator") > 0:Leda’s note ends with a thank-you for the loan of the generator.|Elin asks if you’ve heard from the ward lately.}}}
{GetVar("command") > 0:{GetVar("Port") > 0:Tomas has framed your first release order. He hung it where the old household warrants used to be.|Tomas has brought the unsigned freight release. “You wanted to open the door yourself,” he says.}}

The annual council meets in the dining room. This time you sit in your mother’s chair.
{GetVar("copy") > 0:Elin places the original delivery slip on the table.|Elin lays a print of her photograph beside the sealed register.}
Tomas asks to keep control of the household accounts. “Someone has to tell these contractors no.”
+ [Place the accounts under an independent auditor.]
    ~ Shift("Chamber", 2)
    ~ Shift("Elin", 1)
    ~ Shift("Tomas", -2)
    ~ SetFlag("auditor", true)
    Tomas takes the accounts key off his ring. “It’ll take me a while to get used to this.”
He keeps turning the ring round his finger. “Am I still taking you fishing on Sunday?”
“You’d better. I’ve already bought the worms.”
    -> END
+ [Retain Tomas and require him to report directly to you.]
    ~ Shift("Tomas", 2)
    ~ Shift("Chamber", -2)
    “I’d have picked the auditor,” Elin says. “Can we at least agree to read the figures together once a month?”
Tomas pulls his chair over. “We can start now. You’ve got better eyes than I have.”
    -> END

=== quay ===
The foreman at Cavo turns his camera towards the dispatch office. {GetVar("Port") > 0:He points to the carbon copy of the release you signed.|Through the open door you can see the transformer, still strapped to a flatbed.}
{GetVar("depot") > 0:“You’ve worked dispatch. Look at the seal number on the left.” The last two digits differ from Leda’s copy.|“There are two different seals on the paperwork,” he says. “I need to know whose manifest to use.”}
+ [Send the duplicate to the Assembly clerk.]
    ~ Shift("Chamber", 1)
    ~ Shift("Tomas", -1)
    ~ SetFlag("manifest",true)
    “I’ll keep the original here. Your uncle’s office has offered to help us trace the second seal.”
    -> END
+ [Have the household check both numbers privately.]
    ~ Shift("Tomas", 1)
    ~ Shift("Coast", 1)
    ~ SetFlag("manifest",true)
    The foreman calls back before lunch. The coast guard has cleared the warehouse. {GetVar("Port") > 0:He confirms the driver left on your authority.|The royal hold still needs your seal.}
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
On the first Wednesday of February, Elin arrives with a paper bag tucked inside her coat. “The baker said these would stay warm all the way up the hill. He was lying.”
You’re halfway through splitting a roll when Leda rings from Venn. The west wing has lost its heating. The backup sockets still work, but the radiators are already cold.
“Go on,” Elin says. She takes the knife from you, still holding the other half of the roll. “I’ll find out who’s on duty at the port.”
{GetVar("listen") > 0:“You said I could call,” Leda says. “I know what time it is.”}
“You’ve got me. Let’s get you some heat.”
{GetVar("Energy") >= 2:The dispatcher can switch the ward to the national reserve. That leaves two fewer units for the next outage.|The dispatcher rules out a transfer. There aren’t two units left in the reserve.}
Elin comes back with the harbour master on her phone. He can send a mobile generator if he takes the crew off the morning ferry.
+ {GetVar("Energy") >= 2} [Draw two reserve units. Keep the ferry running.]
    ~ SetFlag("called",true)
    ~ SetFlag("ward_answered",true)
    ~ Shift("Energy",-2)
    ~ Shift("Inland",1)
    Leda holds the phone against a radiator. There’s a knock, a gurgle, then somebody asking her why on earth she’s doing that.
    “His Majesty wanted to hear it,” she says. You can hear her laughing.
    -> later
+ [Send the mobile generator. Ask the port to rebook the morning passengers.]
    ~ SetFlag("generator",true)
    ~ SetFlag("ward_answered",true)
    ~ Shift("Coast",-1)
    The van reaches Venn a little before ten. Leda rings back to say the first radiator is hot. The harbour master sends you a list of passengers still waiting for a place on the afternoon boat.
    -> later

=== later ===
By the time you get back to the kitchen, the rolls are gone. There’s a note in Elin’s handwriting.
“Had to go. Ate yours too. You can take it up with me at lunch.”
{GetVar("family_first") > 0:You find her in the garden at one with a second paper bag. “I thought Wednesdays were sacred,” you tease. “They are,” she says. “Nobody said anything about the hour.”}
    ~ SetFlag("lunch",GetVar("family_first") > 0)
-> END

=== august ===
July ends with six days of unbroken heat. Shortly after midnight on the first of August the grid dispatcher sends a photograph of the harbour. Only the red navigation lights are on.
{GetVar("Grid") > 0:The crews have a funded substation project. Tonight they still have to work with the lines already in service.|The inland team is holding what little capacity it has for Venn.}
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

=== ministers ===
~ SetFlag("briefed",true)
Elena Marović, the finance minister, empties her pockets onto the council table. Two ferry tickets and a receipt from the canteen.
“My son starts his apprenticeship in Cavo on Monday. The morning ferry gets him there seven minutes late.”
Rima Sol, the labour minister, turns one ticket over. “Which yard?”
“The one with your brother’s name on the gate.”
“Then I know exactly how late he can be.” Rima smiles. “Six minutes.”
+ [“How many other apprentices have that problem?”] -> hearing
+ [“Elena, what would it cost to keep the early boat running?”] -> books

=== hearing ===
“Sixteen on that shift,” Rima says. “I know because they’ve all written to me. They can afford the crossing or the tools. Most are borrowing one or the other.”
Elena folds the tickets together. “I was going to pay for my son’s tools. I hadn’t thought to ask what the others did.”
+ [“Give the apprentices the floor at our next hearing.”]
    ~ Shift("Chamber",1)
    ~ Shift("Tomas",-1)
    ~ SetFlag("students",true)
    “Fine,” Rima says. “But let them speak before the palace contractors. The last bus home is at five.”
    -> END
+ [“Invite the yard owners too. Let them explain their shift times.”]
    ~ Shift("Coast",1)
    ~ SetFlag("owners",true)
    Rima writes her brother’s name first. “I’m going to enjoy making this call.”
    -> END

=== books ===
“Keeping a boat on the route is easy,” Elena says. “It’s finding a crew that can work both ends of the day. If we use the royal fleet we’ll have to cancel a tour.”
Rima pushes the tickets back across the table. “And what does that cost us?”
“My uncle’s good humour,” you say.
+ [Give Tal permission to publish the household’s travel claims.]
    ~ Shift("Tomas",-1)
    ~ Shift("Chamber",1)
    ~ SetFlag("travel",true)
    Elena puts the tickets back in her pocket. “These two are mine. I’ll make sure the clerk knows.”
    -> END
+ [Ask Rima to arrange a private meeting with the ferry union.]
    ~ Shift("Coast",1)
    ~ SetFlag("union_talk",true)
    Rima looks at her watch. “They’re changing shifts. Give me ten minutes.”
    -> END

=== return_visit ===
Rima has come back with an envelope addressed to you in sixteen different hands.
{GetVar("students") > 0:The apprentices spoke first. The hearing ended in time for the bus.}
{GetVar("owners") > 0:Her brother has moved the start of the shift by ten minutes.}
{GetVar("travel") > 0:Your uncle attached a handwritten objection to every page of the travel claims.}
{GetVar("union_talk") > 0:The ferry union has offered a trial rota for the early crossing.}
{GetVar("Training") > 0:“The first stipends arrived on Friday,” Rima says. “One of them bought his mother a set of spanners.”|“They’re still sharing tools,” Rima says. “But look what they’ve made.”}
+ [Open the envelope.]
    A photograph slides onto the table. Sixteen apprentices stand beside a steel bench with a neatly welded handrail. The brass plaque reads FOR THE PEOPLE WAITING FOR THE FIRST FERRY.
    ~ SetFlag("followed",true)
    -> thanks

=== thanks ===
“Elena’s boy is the tall one at the back,” says Rima. “She’s got this on her desk already. Don’t tell her I told you.”
+ [Write back by hand. Ask for a copy for the palace kitchen.]
    ~ Shift("Elin",1)
    Elin finds a magnet shaped like a pear. “Mum kept all our school pictures here too.”
    -> END
+ [Ask the Speaker to display it outside the committee room.]
    ~ Shift("Chamber",1)
    The following week a deputy sends you a photograph of the bench in use. An old man is asleep on it, his newspaper folded under his head.
    -> END


=== safeguards ===
As the autumn session opens, the Speaker phones from the Assembly. Several deputies have been threatened on their way to work. Two are considering staying home.
General Varo, the commander of the national guard, wants sole control of access to the chamber until the result is announced. The two deputies say they’ll attend if he gets it.
“I served with Varo,” your uncle Tomas says. “He’ll keep the door safe. I’m less sure he’ll give the keys back if Tal loses.”
Elin puts the Speaker on the other line. “She’s offered parliamentary escorts. The two deputies still aren’t happy about it, but the chamber would keep its own keys.”
+ [Keep the Speaker in charge. Offer parliamentary escorts.]
    ~ SetFlag("security_set",true)
    “I’ll go in with the first group,” Tomas says. “Some of those people have known me since I had hair.”
    -> END
+ [Give Varo sole command. Gain two votes and risk a coup if Tal loses.]
    ~ SetFlag("security_set",true)
    ~ SetFlag("guard_mandate",true)
    ~ Shift("Chamber",2)
    Tomas folds his copy of the order. “I’ll stay with the Speaker. If he tries to close the chamber, you’ll hear it from me.”
    -> END
