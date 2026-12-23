EXTERNAL GetVar(key)
EXTERNAL SetFlag(key, value)
EXTERNAL TriggerDecree(key)
EXTERNAL Shift(key, amount)
-> winter

=== phone ===
The first thing anyone asks you to do as sovereign is to stop a demolition. You are still in the black suit you wore to your mother’s funeral yesterday.
Nara Vey::“It’s Kes, Your Majesty. The contractor has a warrant to widen the hangar doors. The workshop has an order protecting the lease. Queen Mara signed both.”
Your private secretary holds the line open. In the background, someone is reversing a truck.
Davin Orr::“I run the workshop, Your Majesty. They’ve taken the first hinge out. If they take the second, I can’t lock up the rescue aircraft tonight.”
+ [“Stop work. Put the hinge back. I want both orders on my desk after the oath.”]
    ~ SetFlag("stay_work",true)
    Davin Orr::“Thank you. I’ll put the crew on the day shift. We’ll have to pay them for coming out.”
    -> callback
+ [“They can work on the empty bay. Keep the repair shop secure. Send me both orders.”]
    ~ SetFlag("split_work",true)
    Davin Orr::“I’ll mark the dividing line myself. The rescue crews can use the north entrance.”
    -> callback
=== callback ===
Nara Vey::“The estate office will want a ruling in writing. I’ll bring the file when you see the prime minister.”
+ [Go down to the kitchen] -> END

=== winter ===
You write the workshop number on yesterday’s funeral programme.
In the kitchen you get out your old phone to look for the estate office. A reminder starts playing.
Queen Mara · recording::“Wednesday, love. Both of them this week.”
She made it when you first moved out and kept missing bin day. You can hear the kitchen radio behind her.
+ [Let it play once more.]
    ~ SetFlag("kept_voice", true)
    On the third pass you hear somebody sneeze in the background.
    -> sister
+ [Turn it off and put the kettle on.]
    The switch clicks back up. You’ve forgotten the water.
    -> sister

=== sister ===
Elin::{GetVar("kept_voice") > 0:“That sneeze is me.”|“For the record, the recycling goes out on Fridays now.”}
Elin, your younger sister, is sitting on the floor against the cupboards. She’s spent half the night getting the pins out of her hair. There’s a tidy little pile of them on a saucer.
Elin::“I took her to see your first flat. She was appalled you’d have to remember bin day yourself.” Elin holds out a hand for the phone. “Where did you find that thing?”
+ [“In my toolbox. I used it to photograph the wiring before I took a panel apart.”]
    ~ SetFlag("engineer",true)
    ~ Shift("Energy",2)
    Elin::“Oh God. The summer you worked on the grid. Every time I rang you I got a photograph of a fuse box.”
    You::“You kept asking what I was doing.”
    Elin::“I was trying to find out if you were free for lunch.”
    -> lunch
+ [“In my old dispatch bag. I carried it on every night shift at the depot.”]
    ~ SetFlag("depot",true)
    ~ Shift("Authority",1)
    Elin::“The one with the silver stripes? Mum used to spot you on the quay from her window.”
    You::“Half the port wore those.”
    Elin::“She waved at half the port.”
    -> lunch
+ [“In the tin where I kept the rent receipts. Back when I did the books for the housing cooperative.”]
    ~ SetFlag("accounts",true)
    ~ Shift("Chamber",1)
    Elin::“You charged me for a broken window.”
    You::“You broke a window.”
    Elin::“I was throwing you the keys. You’d locked yourself out.”
    -> lunch

=== lunch ===
You sit down beside her. A hairpin digs into your heel.
Elin::“I went to that flat yesterday. After the burial. I sat on the step with a bag of oranges like an idiot. I nearly called you.”
+ [“You still have a key. You’ve always been the one person who could let yourself in.”]
    ~ SetFlag("key",true)
    ~ Shift("Elin",2)
    Elin::She pulls a key from the chain round her neck. “I was afraid you’d changed the lock.”
    You::“It sticks. Lift the door a bit.”
    -> message
+ [“I wish you had. I owe you a call. About three years’ worth, actually.”]
    ~ SetFlag("estranged",true)
    ~ Shift("Elin",-1)
    Elin::“Three years and a birthday.” She nudges your knee. “I’d have settled for a terrible card from a petrol station.”
    You::“Can we start with breakfast?”
    Elin::“I’ve still got the oranges.”
    -> message
+ [“After Dad went into hospital, we only ever called each other with bad news.”]
    ~ SetFlag("carers",true)
    ~ Shift("Elin",1)
    Elin::“I used to start every call with ‘He’s fine.’ Even when I was ringing the dentist.” She leans her head against the cupboard. “He asked me to bring him the sports pages today.”
    -> message

=== message ===
Elin::Elin hands the phone back. “Could you send me that recording? I’ve got hours of Queen Mara opening things. I’d quite like twelve seconds of Mum.”
You send it. For a moment the two phones are side by side on the tiles.
Elin::“Is that the funeral programme? You’ve written all over it.”
You tell her about Kes. She recognises the number. The airfield and the emergency stores both belong to the Crown. Your mother used to hold an open morning for their staff once a month.
Elin::“There’s a group downstairs now. They came for the funeral. The nurses asked whether anybody would still see them.”
She shows you the message from Leda, a night nurse at Venn Hospital.
Elin::“They stayed at the parish hostel overnight. They’re at the gate now.” She checks the time. “I told them I’d get them five minutes with you before their bus leaves. You can say no.”
+ [“She always wrote back to people. I want to keep that part of her job. Tell them I’ll call the ward myself.”]
    ~ SetFlag("listen",true)
    ~ Shift("Inland",1)
    Elin::“Your number, then. I’m not spending the rest of my life pretending to be your secretary.” She waits while you type it in.
    -> gate
+ [“I spent yesterday being told where to stand. Today I want to be the one who opens the door.”]
    ~ SetFlag("command",true)
    ~ Shift("Authority",1)
    Elin::“All right, Your Majesty.” She looks down. “Shoes first, though.”
    -> gate
+ [“I’d like us to do this together. I don’t want to lose my sister to this job as well.”]
    ~ SetFlag("family_first",true)
    ~ Shift("Elin",1)
    Elin::“Then promise me one breakfast a week. Just us. Nobody taking minutes.”
    You::“Wednesdays?”
    Elin::“You’ve already got the alarm.”
    -> gate

=== gate ===
By the time you reach the courtyard, the nurses have put on their coats. Your uncle Tomas, who runs the royal household, is trying to direct half of them to a side entrance.
Tomas::“It’s the memorial breakfast,” he explains. “The Lantern Church hosts the main hall. The River Fellowship has the chapel.” The royal family worships with the Lantern clergy. Most inland congregations belong to the Fellowship.
Leda::Leda has a tray of coffees balanced on one hand. “I’ve got two milky ones here. Do you know which church they belong to?”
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
    Elin::Tomas opens the chapel. Elin waits for the nurses to pass. “Next time tell me before I promise them a seat at our table.”
    -> ward

=== ward ===
Leda sits beside you at breakfast. She has drawn a little map of the hospital on a paper napkin. Before she can explain the thick line down the middle, her phone rings.
Leda::“Red socket. The one under the sink.” She listens. “Yes, the fridge too.”
Leda::She hangs up. “Sorry. The west wing’s lost power again. Your mother came out last winter. She made them show her the backup circuit.”
+ {GetVar("engineer") > 0} [“I used to test those circuits. Is the red one carrying the whole ward?”]
    Leda::“Two fridges, Your Majesty. We’ve had to unplug everything else.” She unfolds a delivery slip. “We were supposed to have a new transformer by now.”
    -> slip
+ {GetVar("depot") > 0} [“Who signed for the replacement?”]
    Leda::“No one at the hospital, Your Majesty. It’s still on the quay.” She retrieves a delivery slip from her bag.
    -> slip
+ {GetVar("accounts") > 0} [“Has the carrier already been paid?”]
    Leda::“Twice, according to our bookkeeper. I brought the slip. Would you mind looking?”
    -> slip
+ [“What do you need before tonight?”]
    Leda::“If the Crown could release some fuel, Your Majesty, it would give us time to find out what happened to the replacement.” She gives you a folded delivery slip.
    -> slip

=== slip ===
The freight release bears the seal of the royal household. Below it someone has written HOLD FOR REVIEW.
Elin::Elin leans over your shoulder. “That’s Uncle Tomas’s handwriting.”
You::“Are you sure?”
Elin::“He used to mark our schoolwork, remember? Look at the way the R goes right through the line.”
Leda::Leda glances at the clock. “I have to get the bus. Keep the slip. I took a picture of it.”
Palace clerk::The palace clerk comes looking for you. “We leave for the Assembly at eleven. The printers need your name by ten.” He gives you his pen. Behind him, Tomas is already heading upstairs.
+ [Sign the proclamation before following Tomas] -> END

=== study ===
Elin::“ROYALTITLE KINGNAME,” Elin tries out in the corridor. “I’ll need a little practice.”
Elin::{GetVar("key") > 0:“You’ve got until we reach the door.” She hooks a finger through the chain round her neck and grins.}
{GetVar("estranged") > 0:You slow down a little so she can catch up. You used to take these stairs two at a time together.}
Elin::{GetVar("carers") > 0:“Dad wants the first signed copy. Apparently he’s going to frame it next to your swimming certificate.”}
+ [Knock on your uncle’s door.] -> office

=== office ===
Your uncle Tomas ran the Guard’s transport service before he took charge of the royal household. He is trying to work the little brass catch on his briefcase. He used to open it one-handed, usually with a grandchild hanging off the other arm.
You::“Give it here.” You push the lid down until the catch gives. Inside, on top of the invoices, is yesterday’s order of service.
Tomas::“I nearly rang her about this on Monday. Got as far as picking up the phone.”
Tomas::He lays the dispatch sheet beside yours. “A trustee of our family foundation owns the carrier. If I’d let that truck leave without a review, we’d have been accused of paying our own people twice.”
You::“How long have you known?”
Tomas::“Since the week before she died.”
Elin::Elin comes in without knocking. “Can we get the truck moving while you check the invoices? The ward can’t wait for the accountants.”
Tomas::Tomas takes off his glasses. “Yes. If you sign the release, I’ll take responsibility for the delay. I should have brought it to you sooner.”
+ [Hand Elin the original. Keep a copy for the council.]
    ~ SetFlag("copy", true)
    ~ Shift("Elin", 2)
    ~ Shift("Tomas", -2)
    Tomas::“Let me find the first invoice too. You’ll need both if you’re going to explain why I stopped it.”
    -> council
+ [“Tomas, bring me the freight register tonight. Keep this in the family until then.”]
    ~ SetFlag("private", true)
    ~ Shift("Tomas", 2)
    ~ Shift("Elin", -2)
    Elin::“Can I photograph it for our records?” Elin waits for your nod. “I think the nurses deserve an explanation. I’ll leave that call to you.”
    -> council

=== council ===
At noon you look up from the floor of the Assembly and see {GetVar("shared_steps") > 0:Elin waving from the front row|Elin still holding the folded napkin from breakfast}. When you finish reading the Charter, the Speaker hands you the royal seal.
By two you’re back in the study. Iven Tal, the prime minister, has brought a cheese sandwich cut into four triangles. He offers you two.
Iven Tal::“Your mother used to feed me on days like this. I thought somebody should remember to feed you.”
He unfolds the division list. His coalition has 112 of the Assembly’s 210 seats. Six names are circled.
Iven Tal::“Those six represent ferry towns. If we send fuel inland, they want to know which sailings they’ll lose.”
You::“And if they all walk?”
Iven Tal::“That leaves me 106. Exactly enough to keep the government in office.”
He folds the list back along its crease. There’s a hospital stamp on the other side.
+ [“What did Venn send you?”] -> transfer_list

=== transfer_list ===
Tal hands you Leda’s transfer list. Three names, three hospital numbers. In the margin, in smaller writing, someone has asked whether a father can ride in the ambulance.
You::“Can he?”
Iven Tal::Tal looks at the list. “I don’t know. Shall we ask her?”
It takes two calls to get through to the ward. Tal puts the phone between you.
Leda::“The father? Yes, we can take him. I’d rather keep them both here. If the depot can spare the fuel, Your Majesty, all three could stay here.”
Iven Tal::Tal moves his sandwich off the order. “Forty million for delivery. It’s your depot, so your seal is enough. That leaves the coast without its emergency allocation. We can hear from the harbour first if you like. Just give the driver his orders before January closes.”
+ [“Send the fuel to Venn today.”]
    ~ TriggerDecree("Fuel")
    Iven Tal::Tal calls the duty officer. “Get a driver to the depot. I have the royal order.”
    -> END
+ [“Bring the other claims on those stores to my desk first.”]
    Iven Tal::“I’ll leave the order in the health file with your other decrees. I’ll tell Leda we’re checking the ferry timetable.”
    -> END

=== spring ===
Elin::At nine on the first morning of April, the Assembly publishes the winter accounts. Your phone lights up with a link from Elin. “Page 41. Zoom in on the signature.” The Speaker has asked for the hospital’s delivery slip.
{GetVar("Port") > 0:The transformer has left the quay. The committee still wants to know who delayed it.|The transformer is still on the quay. The committee has asked the port to preserve the original records.}
Elin::{GetVar("Tariff") > 0:Elin hands you a bill on the way into the chamber. “Leda’s. See the bit about energy support? She thought she’d filled something in wrong. I had to tell her we voted for it.”}
Leda::{GetVar("Rebate") > 0:“The credit came through on Wednesday,” Leda writes. “I took my dad out for soup. He insisted on paying his half.”}
{GetVar("key") > 0:Elin has left oranges on your kitchen table. She got the door open on the second try.}
Elin::{GetVar("estranged") > 0:There’s a petrol station birthday card on your desk. Inside, Elin has written “Two years left to go.”}
Elin::{GetVar("carers") > 0:Elin rings before the hearing. “He’s fine,” she says, and you both laugh.}

{GetVar("Fuel") > 0:Leda sends a photograph of the generator log. The ward got through winter without moving a patient.|Leda sends the transfer list. In January, three patients spent the coldest night in the corridor of another hospital.}
The next page is a statement from Nela Vos, who runs the ferry desk at Isel. One of Tal’s six deputies has attached her January shift sheet.
Nela Vos::{GetVar("Fuel") > 0:“Once the depot sent the fuel to Venn, I had to take the spare boat off standby. On the 19th the usual boat needed a pump. I spent the afternoon ringing round to see who could put the crew up.”|“We still had our fuel when the pump went on the 19th. I put the spare boat on. The only people I had to ring were the two drivers who’d left their vans on the other one.”}
Nela Vos::{GetVar("generator") > 0:“The morning we lost in February was different. They needed our crew for the generator. I’ve put the rebookings on a separate sheet.”}
At the spring budget hearing, the Speaker asks who held up the transformer.
Elin::{GetVar("Elin") >= 2:Elin slides a signed statement under your hand. “You can use my name.”|Elin squeezes your shoulder. “I’d rather stay out of the papers. I’ll be right behind you.”}
+ {GetVar("Elin") >= 2} [Call Elin as a witness.]
    ~ SetFlag("witness", true)
    ~ Shift("Chamber", 3)
    ~ Shift("Tomas", -2)
    Elin::Elin adjusts the microphone. “I want it written down that my uncle taught me to read a freight bill. He’s the reason I knew which line to look at.”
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
Elin::{GetVar("engineer") > 0:Your old grid crew sends you a photograph of a scorched relay. Elin replies to the group before you can. “Lunch is still on. Can we have one day without a service call?”}
The coastal pumps and inland clinics are drawing more power than the grid can supply. Ona from the River chapel in Venn and Vik from Lantern Hall in Isel both offer to open their halls. There’s only one crew to install the cooling units.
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
Elin::On the first Sunday of October, Elin brings the household books to lunch. The cover is warped where someone set down a wet glass. She traces the ring with a finger. “She always blamed us for that.” You had agreed to settle the future of the accounts before the Assembly’s December confidence vote.
{GetVar("Bond") > 0:September’s note has been rolled over. Tal has sent the first interest statement.|The September note has been paid. Tal has underlined the remaining cash balance twice.}
Elin::{GetVar("food") < 5400:Elin is wrapping the leftover bread in a napkin. “Do you remember when we used to feed the ends to the gulls? The woman at the bakery told me people buy them by the bag now.”}
{GetVar("unemployment") > 1450:There’s a message on your old phone from the quay. A supervisor you know is asking if the palace is hiring. He’s asking for himself.}
Elin::{GetVar("family_first") > 0:{GetVar("breakfast") > 0:Elin sets two places before the household arrives. Wednesday breakfast has survived the year.|{GetVar("lunch") > 0:Elin brings a bag of rolls. “Breakfast at lunchtime. We’re getting quite good at this.”|Elin nudges your plate closer. “Eat before it gets cold.”}}}
{GetVar("listen") > 0:{GetVar("called") > 0:Leda’s handwritten note begins “Dear KINGNAME”. She’s crossed out “Your Majesty”.|{GetVar("generator") > 0:Leda’s note ends with a thank-you for the loan of the generator.|Elin asks if you’ve heard from the ward lately.}}}
Tomas::{GetVar("command") > 0:{GetVar("Port") > 0:Tomas has framed your first release order. He hung it where the old household warrants used to be.|Tomas has brought the unsigned freight release. “You wanted to open the door yourself,” he says.}}

{GetVar("carers") > 0:Dad rings from his flat. He wants to know who moved the spare key. You and Elin both say “I didn’t” at the same time.}
{GetVar("clip_public") > 0:Anet Vos has printed the full photograph alongside the lease bids. The apprentices’ names are blacked out.|{GetVar("clip_private") > 0:The Speaker returns the uncropped image in a committee envelope. Both bidders have signed the correction.}}
The annual council meets in the dining room. This time you sit in your mother’s chair.
{GetVar("copy") > 0:Elin places the original delivery slip on the table.|{GetVar("register") > 0:Elin lays a print of her photograph beside the committee’s copy of the register. The clerk has marked the page in pencil.|Elin lays a print of her photograph beside the sealed register.}}
~ SetFlag("trustee_named",true)
Nara has attached the Kes site plan to the invoices. The company seeking the south hangar signed all three.
The transformer for Venn hospital was held at Cavo in January. The carrier’s bills have finally been checked against the hospital’s bank records.
Tomas turns the last invoice over. On the back, in blue ink, someone has written “Credit agreed, 29 September.”
Tomas::“Mira Senn. She’s the trustee who owns the carrier. Her company billed the port for unloading and billed the hospital again. The third invoice is for storage. That one we owe.”
You::{GetVar("register") > 0:“We gave the committee the register in April. Why did it take until September to get that credit?”|“You knew her name in January. Why did I have to wait until October to hear it?”}
Tomas::{GetVar("register") > 0:“The register tells you who unloaded it. We needed both bank statements to show she’d been paid twice.”|“I told the foundation’s lawyer. He asked me to keep it between us until we had the bank records.”}
You::“And the hospital?”
Tomas::Tomas takes a moment. “I should have called them myself. I let them spend nine months trying to prove they’d paid a bill.”
Elin::{GetVar("witness") > 0:Elin finds the date in her testimony. “The nurses kept asking if giving evidence had helped. Can I send them this?”}
{GetVar("register") > 0:The committee clerk has already matched the three numbers in the register. She wants permission to publish the correction with them.}
Tomas::“Give the ward my number,” Tomas says to Elin. He turns back to you. “I’d like to stay on. I know which other contracts to check.”
+ [Place the accounts under an independent auditor.]
    ~ Shift("Chamber", 2)
    ~ Shift("Elin", 1)
    ~ Shift("Tomas", -2)
    ~ SetFlag("auditor", true)
    Tomas::Tomas takes the accounts key off his ring. “It’ll take me a while to get used to this.”
Tomas::He keeps turning the ring round his finger. “Am I still taking you fishing on Sunday?”
You::“You’d better. I’ve already bought the worms.”
    -> END
+ [Retain Tomas and require him to report directly to you.]
    ~ Shift("Tomas", 2)
    ~ Shift("Chamber", -2)
    Elin::“I’d have picked the auditor. Can we at least agree to read the figures together once a month?”
Tomas::Tomas pulls his chair over. “We can start now. You’ve got better eyes than I have.”
    -> END

=== quay ===
The foreman at Cavo turns his camera towards the dispatch office. {GetVar("Port") > 0:He points to the carbon copy of the release you signed.|Through the open door you can see the transformer, still strapped to a flatbed.}
Cavo foreman::{GetVar("depot") > 0:“You’ve worked dispatch. Look at the seal number on the left.” The last two digits differ from Leda’s copy.|“There are two different seals on the paperwork. I need to know whose manifest to use.”}
+ [Send the duplicate to the Assembly clerk.]
    ~ Shift("Chamber", 1)
    ~ Shift("Tomas", -1)
    ~ SetFlag("manifest",true)
    Cavo foreman::“I’ll keep the original here. Your uncle’s office has offered to help us trace the second seal.”
    -> END
+ [Have the household check both numbers privately.]
    ~ Shift("Tomas", 1)
    ~ Shift("Coast", 1)
    ~ SetFlag("manifest",true)
    The foreman calls back before lunch. The coast guard has cleared the warehouse. {GetVar("Port") > 0:He confirms the driver left on your authority.|The royal hold still needs your seal.}
    -> END

=== bedside ===
Leda answers from the ward. Someone in the background is trying to find a missing pair of slippers.
Leda::{GetVar("Fuel") > 0:“We have fuel. The people from the coast heard what it cost them. They’d like to speak to you.”|“The reserve is nearly empty, Your Majesty. We’re preparing transfers.”}
+ [Invite the coastal delegation to the next council.]
    ~ Shift("Coast",1)
    ~ SetFlag("ward_call",true)
    Leda::“Could the clerk put them down for the afternoon, Your Majesty? The first boat gets in at eleven.”
    -> END
+ [Ask Leda to send the ward’s account to the Speaker.]
    ~ Shift("Inland",1)
    ~ SetFlag("ward_call",true)
    Leda::“I’ll get the porter to sign it too. He’s the one who moved the beds.”
    -> END

=== february ===
Elin::On the first Wednesday of February, Elin arrives with a paper bag tucked inside her coat. “The baker said these would stay warm all the way up the hill. He was lying.”
You’re halfway through splitting a roll when Leda rings from Venn. The west wing has lost its heating. The backup sockets still work, but the radiators are already cold.
Elin::“Go on,” Elin says. She takes the knife from you, still holding the other half of the roll. “I’ll find out who’s on duty at the port.”
Leda::{GetVar("listen") > 0:“Your Majesty, I’m sorry about the hour. Your office said to call if the heating failed.”|“Your Majesty, the duty officer asked me to explain what’s happened.”}
You::“You’ve got me. Let’s get you some heat.”
{GetVar("Energy") >= 2:The dispatcher can switch the ward to the national reserve. That leaves two fewer units for the next outage.|The dispatcher rules out a transfer. There aren’t two units left in the reserve.}
Elin comes back with the harbour master on her phone. He can send a mobile generator if he takes the crew off the morning ferry.
+ {GetVar("Energy") >= 2} [Draw two reserve units. Keep the ferry running.]
    ~ SetFlag("called",true)
    ~ SetFlag("ward_answered",true)
    ~ Shift("Energy",-2)
    ~ Shift("Inland",1)
    Leda holds the phone against a radiator. There’s a knock, a gurgle, then somebody asking her why on earth she’s doing that.
    Leda::“I was told ROYALTHEY wanted to hear it,” she says. You can hear her laughing.
    -> later
+ [Send the mobile generator. Ask the port to rebook the morning passengers.]
    ~ SetFlag("generator",true)
    ~ SetFlag("ward_answered",true)
    ~ Shift("Coast",-1)
    The van reaches Venn a little before ten. Leda rings back to say the first radiator is hot. The harbour master sends you a list of passengers still waiting for a place on the afternoon boat.
    -> later

=== later ===
By the time you get back to the kitchen, the rolls are gone. There’s a note in Elin’s handwriting.
Elin::“Had to go. Ate yours too. You can take it up with me at lunch.”
{GetVar("family_first") > 0:Elin::You find her in the garden at one with a second paper bag. “We said Wednesdays. Nobody said anything about the hour.”}
    ~ SetFlag("lunch",GetVar("family_first") > 0)
-> END

=== august ===
July ends with six nights above thirty degrees. Shortly after midnight on the first of August the grid dispatcher sends a photograph of the harbour. Only the red navigation lights are on.
{GetVar("Grid") > 0:Venn has a funded substation. It is on a separate circuit from the harbour.|The inland team is holding what little capacity it has for Venn.}
Adel Renn::{GetVar("air_ready") > 0:“Your Majesty, the north runway at Kes is certified. A flight can replace the supply ship, but the terminal will stay dark.”}
Milo Arven::{GetVar("engineers_ready") > 0:“The territorial engineers can open the passenger ramp. They cannot move cargo.”}
{GetVar("Energy") < 2:The reserve is too low for a full restart.}
{GetVar("battery_ready") > 0:The mobile battery at Cavo can power a single ramp. The supply ship can leave, but passengers will have to wait.}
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

+ {GetVar("battery_ready") > 0} [Dispatch the mobile battery. Keep national reserves intact and gain one Coast point.]
    ~ SetFlag("battery_used",true)
    ~ SetFlag("lit_port",true)
    ~ Shift("Coast",1)
    The battery can run one ramp and the refrigerated medicine lockers. It takes until sunrise to clear the queue, but the supply ship gets away on time.
    -> END

+ {GetVar("air_ready") > 0} [“Use the north runway at Kes. Fly the cargo and keep the grid reserve.”]
    ~ SetFlag("air_drop",true)
    ~ Shift("Coast",-1)
    Adel Renn::“The cargo is away, Your Majesty. We have no seats for passengers. The terminal will stay open until morning.”
    -> END
+ {GetVar("engineers_ready") > 0} [“Call the reserve engineers. Get the passengers home first.”]
    ~ SetFlag("evac",true)
    ~ Shift("Coast",1)
    Milo Arven::“The footbridge is safe. We can board people on foot, but the freight will have to wait.”
    -> END

=== ministers ===
~ SetFlag("briefed",true)
Elena Marović, the finance minister, empties her pockets onto the council table. Two ferry tickets and a receipt from the canteen.
Elena Marović::“My son starts his apprenticeship in Cavo on Monday. The morning ferry gets him there seven minutes late.”
Rima Sol::Rima Sol, the labour minister, turns one ticket over. “Which yard?”
Elena Marović::“The one with your brother’s name on the gate.”
Rima Sol::“Then I know exactly how late he can be.” Rima smiles. “Six minutes.”
+ [“How many other apprentices have that problem?”] -> hearing
+ [“Elena, what would it cost to keep the early boat running?”] -> books

=== hearing ===
Rima Sol::“Sixteen on that shift. I know because they’ve all written to me. They can afford the crossing or the tools. Most are borrowing one or the other.”
Elena Marović::Elena folds the tickets together. “I was going to pay for my son’s tools. I hadn’t thought to ask what the others did.”
+ [“Give the apprentices the floor at our next hearing.”]
    ~ Shift("Chamber",1)
    ~ Shift("Tomas",-1)
    ~ SetFlag("students",true)
    Rima Sol::“Fine. But let them speak before the palace contractors. The last bus home is at five.”
    -> END
+ [“Invite the yard owners too. Let them explain their shift times.”]
    ~ Shift("Coast",1)
    ~ SetFlag("owners",true)
    Rima Sol::Rima writes her brother’s name first. “I’m going to enjoy making this call.”
    -> END

=== books ===
Elena Marović::“Keeping a boat on the route is easy. It’s finding a crew that can work both ends of the day. If we use the royal fleet we’ll have to cancel a tour.”
Rima Sol::Rima pushes the tickets back across the table. “And what does that cost us?” The finance minister has a condition. If the household supplies a boat, the Assembly will want to see the cost of every royal trip.
You::“My uncle’s good humour,” you say.
+ [Give Tal permission to publish the household’s travel claims.]
    ~ Shift("Tomas",-1)
    ~ Shift("Chamber",1)
    ~ SetFlag("travel",true)
    Elena Marović::Elena puts the tickets back in her pocket. “These two are mine. I’ll make sure the clerk knows.”
    -> END
+ [Ask Rima to arrange a private meeting with the ferry union.]
    ~ Shift("Coast",1)
    ~ SetFlag("union_talk",true)
    Rima Sol::Rima looks at her watch. “They’re changing shifts. Give me ten minutes.”
    -> END

=== return_visit ===
Rima has come back with an envelope addressed to you in sixteen different hands.
{GetVar("students") > 0:The apprentices spoke first. The hearing ended in time for the bus.}
{GetVar("owners") > 0:Her brother has moved the start of the shift by ten minutes.}
{GetVar("travel") > 0:Your uncle attached a handwritten objection to every page of the travel claims.}
{GetVar("union_talk") > 0:The ferry union has offered a trial rota for the early crossing.}
Rima Sol::{GetVar("Training") > 0:“The first stipends arrived on Friday. One of them bought his mother a set of spanners.”|“They’re still sharing tools. But look what they’ve made.”}
+ [Open the envelope.]
    A photograph slides onto the table. Sixteen apprentices stand beside a steel bench with a neatly welded handrail. The brass plaque reads FOR THE PEOPLE WAITING FOR THE FIRST FERRY.
    ~ SetFlag("followed",true)
    -> thanks

=== thanks ===
Rima Sol::“Elena’s boy is the tall one at the back,” says Rima. “She’s got this on her desk already. Don’t tell her I told you.”
+ [Write back by hand. Ask for a copy for the palace kitchen.]
    ~ Shift("Elin",1)
    Elin::Elin finds a magnet shaped like a pear. “Mum kept all our school pictures here too.”
    -> END
+ [Ask the Speaker to display it outside the committee room.]
    ~ Shift("Chamber",1)
    The following week a deputy sends you a photograph of the bench in use. An old man is asleep on it, his newspaper folded under his head.
    -> END


=== safeguards ===
As the autumn session opens, Speaker Ada Ren phones from the Assembly. Her security team has found the route of your motorcade on a public feed. Several deputies have been threatened on their way to work. Two are considering staying home.
{GetVar("law_Civil") > 0:Under the new civilian protection law, the Speaker alone controls entry. The two deputies will attend with a trained escort.|General Varo, the commander of the national guard, wants sole control of access to the chamber until the result is announced. The two deputies say they’ll attend if he gets it.}
Tomas::{GetVar("law_Civil") == 0:“Varo asked me to bring his old driver to the funeral. I served with Varo,” your uncle Tomas says. “He’ll keep the door safe. I’m less sure he’ll give the keys back if Tal loses.”}
Elin::Elin puts the Speaker on the other line. “She’s offered parliamentary escorts. The chamber would keep its own keys.”
+ [Keep the Speaker in charge. Offer parliamentary escorts.]
    ~ SetFlag("security_set",true)
    { GetVar("law_Civil") > 0:
        ~ Shift("Chamber",2)
        Two deputies confirm their attendance.
    }
    Tomas::“I’ll go in with the first group. Some of those people have known me since I had hair.”
    -> END
+ {GetVar("law_Civil") == 0} [Give Varo sole command. Two deputies will back Tal, but Varo could seize power if the vote fails.]
    ~ SetFlag("security_set",true)
    ~ SetFlag("guard_mandate",true)
    ~ Shift("Chamber",2)
    Tomas::Tomas folds his copy of the order. “I’ll stay with the Speaker. If he tries to close the chamber, you’ll hear it from me.”
    -> END

=== caucus ===
Prime Minister Iven Tal has taken the place nearest the radiator. He’s laid three handwritten amendments across it to dry.
Iven Tal::“I’m sorry about the ink. There were flowers here for your mother. I knocked the vase over.”
Elena Marović::Elena Marović, the finance minister, peels off the first sheet. “The budget committee will back borrowing if we publish every repayment. I can bring two deputies. They’ll want to see those accounts before we ask for another ship.”
Rima Sol::Rima Sol, the labour minister, has a different offer. “Three coast members will come with me if the yards get a hearing on apprenticeships. One of them spent twenty years teaching kids to weld. He’d quite like to see the classroom again.”
Iven Tal::“We have one committee afternoon. Which file do I take upstairs?”
+ [“Elena, bring the repayment schedule. I’ll take questions with you.”]
    ~ SetFlag("books_pact",true)
    ~ Shift("Chamber",2)
    Iven Tal::Tal puts the sheet back on the radiator. “Five more minutes. The last zero’s still running.”
    -> END
+ [“Give the apprentices the floor. We’ll put training in the June budget.”]
    ~ SetFlag("yard_pact",true)
    ~ Shift("Chamber",3)
    Rima Sol::“I’ll have the foreman keep the classroom open. If we can’t pay the tutors by June, I want to be the one to tell them.”
    -> END
+ [Reserve the afternoon for the two faith councils. Narrow the gap between them.]
    ~ SetFlag("faith_pact",true)
    {GetVar("River") < GetVar("Lantern"):
        ~ Shift("River",2)
    - else:
        {GetVar("Lantern") < GetVar("River"):
            ~ Shift("Lantern",2)
        - else:
            ~ Shift("Chamber",1)
        }
    }
    The Lantern Church sends a priest. The River Fellowship sends the woman who drives the clinic bus. They spend most of the afternoon rearranging the stops.
    -> END

=== shoal ===
Tarin Vale, your foreign minister, asks the clerk to put two charts on the wall. On ours, the fishing boat is six kilometres inside Varenna’s waters. On the chart seized by the patrol, it is eight kilometres inside Karsin’s.
Tarin Vale::“Your Majesty, both charts use the same position. They disagree about where to start measuring. Yesterday Karsin boarded the boat, kept the log and sent the crew home.”
Karsin, our eastern neighbour, claims the waters around East Sound. Both countries have issued survey licences there since the border fighting in 1996. Now Karsin wants a share of the seabed royalties before it lets survey crews through.
Tarin Vale::{GetVar("Drives") > 0:“We’ve already ordered replacement drives. A refit covers the same boats. It wouldn’t give us another patrol.”}
Tarin Vale::“The island republic of Mera will host talks if we give the fishing crews a seat. Or we can use the repair berth for our patrol boats. We have to tell the yard today.”
Elena Marović::{GetVar("books_pact") > 0:Elena has already put the maintenance accounts on the table. “You can have the berth. The passenger launch waiting for its engine goes to the back of the queue.”}
+ [Send both crews to Mera. Secure a chance at a joint survey.]
    ~ SetFlag("mera",true)
    Tarin Vale::“I’ll ask Mera to put both charts in the minutes. That way the captains can attend without accepting either boundary.”
    -> END
+ [Give the berth to the patrols. Improve readiness at the cost of coastal support.]
    ~ SetFlag("refit",true)
    ~ Shift("Coast",-1)
    The yard sends the revised list. At the bottom someone has added, in pencil, the number of commuters who’ll need a lift.
    -> END

=== crossing ===
In East Sound, our eastern neighbour Karsin has tied a chain of buoys across the survey lane. The passenger channel remains open. The automated ferries have already downloaded a new route. Tarin Vale, your foreign minister, puts a recording on the table. The captain of our survey ship is asking permission to turn around. You can hear a spoon rattling in a cup.
Tarin Vale::{GetVar("mera") > 0:“We have a draft from Mera. Equal access, shared royalties if they find anything. The crews insisted that neither coast guard can board a fishing boat alone.”|“Their minister offered a six-month standstill. They’ll leave the buoys where they are. We’ll lose the rest of the survey season.”}
{GetVar("refit") > 0:The patrols are back from the yard. Their crews have had eleven days together at sea.}
{GetVar("equipment_ready") > 0:The new drive units have arrived. They cover the same patrols as a refit.}
The direct line lights up. President Irsa Dalen of Karsin negotiated the old channel treaty with your mother.
Irsa Dalen::“Your Majesty, I can keep the passenger lane clear. I need to tell my captains whether your survey ship will cross.”
You::“It will hold while we speak. Our foreign ministers will confirm the position in writing.”
Iven Tal::“An armed crossing means war. I’ll need 106 votes, and 180 million this quarter and again in winter. Until the vote, the captain waits outside.”
Tarin Vale::{GetVar("crew_terms") > 0:Tarin has a second sheet. “Both harbours have signed. We can suspend the survey and keep the fishing lane open. The seasonal survey crews will still be out of work.”}
+ {GetVar("mera") > 0} [Sign the joint survey. Reopen the lane and gain coastal support.]
    ~ SetFlag("accord",true)
    ~ Shift("Coast",2)
    Tarin rings the captain. He asks her to repeat the order. The second time you can hear cheering through the bridge door.
    -> END
+ {GetVar("crew_terms") > 0} [Suspend the survey with a guaranteed fishing passage. Lose one coastal point.]
    ~ SetFlag("safe_return",true)
    ~ SetFlag("standstill",true)
    ~ Shift("Coast",-1)
    At six, the first list comes over the radio. The harbour master reads it slowly enough for the families to write down every name.
    -> END
+ [Accept the standstill. Keep the peace and lose coastal support.]
    ~ SetFlag("standstill",true)
    ~ Shift("Coast",-2)
    The survey ship turns back. Rima starts calling the seasonal crews before they hear it on the news.
    -> END
+ [Ask the Assembly to consider an armed crossing. A separate vote is required.]
    ~ SetFlag("war_motion",true)
    Tarin Vale::“I’ll leave the line open. If July closes without a vote, I’m bringing them home under the standstill.”
    -> END

=== fleet ===
Since the July vote the patrols have been fighting to keep the survey lane open. Adel Renn, the defence minister, marks the last safe supply point on the chart. Karsin has offered a withdrawal before the winter storms.
Adel Renn::“We can still bring the crews back together. In another week the relief crews will be going out in worse weather than the people they’re replacing.”
{GetVar("air_drop") > 0:The flight from Kes delivered the August supplies.|{GetVar("lit_port") > 0:The August restart kept the supply pier open.|The blackout cost the fleet a resupply run in August.}}
{GetVar("equipment_ready") > 0:The replacement drives are in service. The fleet can rotate crews again.|{GetVar("refit") > 0:The refitted boats are still on station.|Two patrols are waiting for parts.}}
Fleet admiral::“We need two things out of three,” the admiral says. “Serviceable boats, the August delivery, or a final lift from the emergency reserve. Otherwise we have to give up the lane.”
+ {GetVar("Energy") >= 2} [Send the final lift. Use two reserve units.]
    ~ Shift("Energy",-2)
    ~ SetFlag("convoy",true)
    Quartermaster::The quartermaster rings back at dusk. “The stores are aboard. The first relief crew is on its way back.”
    -> END
+ [Hold with the supplies already at sea.]
    ~ SetFlag("hold_line",true)
    Adel Renn::“I’ll notify the captains. They’ll need a fresh weather report before they decide how far out they can stay.”
    -> END
+ [Accept a ceasefire. Withdraw the survey and recognise neither claim.]
    ~ SetFlag("truce",true)
    ~ Shift("Coast",-1)
    The admiral reads the recall twice. Tarin waits for the captain to read it back before she sits down.
    -> END

=== bread ===
The Treasury has fallen below its protected reserve. Tal cannot count on a majority. Two district councils have begun holding back relief trucks for their own queues. Volunteers at one roadblock are carrying rifles.
Elin::Elin spreads out a map on the kitchen table. “Leda drove this road yesterday. They made her open every box. Even the one with her lunch in it.”
{GetVar("faith_pact") > 0:The clinic driver from the winter hearing has already persuaded both congregations to send witnesses.}
Rima Sol, the labour minister, wants the River Fellowship and Lantern Church to escort the trucks together. The governor wants the guard to clear the road by force. Tal warns that if the Treasury fails and local units split, armed clearance could start a civil war.
+ [Send both districts the same delivery list. Ask them to share the trucks.]
    ~ SetFlag("relief_talks",true)
    ~ Shift("Chamber",2)
    The first lorry crosses with a priest in the passenger seat. At the next checkpoint he gets out to let the clinic driver take his place.
    -> END
+ [Order armed clearance. Risk civil war if the economy crashes and the government loses confidence.]
    ~ SetFlag("clearance",true)
    ~ Shift("Chamber",-2)
    The governor reports the road open. Then a second message arrives. Half the local guard has gone home with its weapons.
    -> END

=== whip ===
Iven Tal::Prime Minister Tal has pencilled a circle around the names of four deputies. “They keep asking who gets the second delivery. I can get them back in the room if we can show them the route.”
{GetVar("yard_pact") > 0:{GetVar("funded_june") > 0:Rima brings in the tutors. The yard kept its end of the agreement.|Rima closes her folder. “I told them in June. I won’t ask them to come back on another promise.”}}
Elena Marović::{GetVar("books_pact") > 0:Elena has brought the repayment register. “The committee checked the figures. They’ll listen to me.”}
+ {GetVar("books_pact") > 0} [“Elena, will you take the budget questions in public?”]
    ~ Shift("Chamber",2)
    ~ SetFlag("hearing_done",true)
    Elena Marović::Elena refuses the chair at the head of the table. “I’ll sit by the screen. Last time nobody could see what I was pointing at.”
    -> END
+ {GetVar("yard_pact") > 0 && GetVar("funded_june") > 0} [Ask Rima and the tutors to negotiate a coastal delivery. Improve coastal standing by two.]
    ~ Shift("Coast",2)
    ~ SetFlag("hearing_done",true)
    A tutor hands Tal the keys to the training van. “Bring it back with a full tank.”
    -> END
+ [Give the overlooked district the next delivery. Reduce the territorial gap by up to two.]
    ~ SetFlag("equalise",true)
    ~ SetFlag("hearing_done",true)
    Tal pins the amended route outside his office. By evening somebody has put a bus timetable beside it.
    -> END

=== carbon ===
Elena Marović, your finance minister, has a smudge of blue on her cheek. You tap your own cheek to show her where. She wipes the wrong side.
You::“Other one.”
Elena Marović::“Oh, leave it. I’ve been through sixty of these.”
She hands you the top sheet. The yard in Cavo wants a place on the technical college course for a first-year apprentice. The paper is so thin you can see the grain of the desk through it.
Elena Marović::“My son. I knew his handwriting before I got to the name. He puts little roofs on his sevens. I taught him that.”
+ [“Does he know you’ve seen it?”]
    Elena Marović::“He’d die. He made me walk two streets behind him on his first day at the yard.”
    -> clerk
+ [“I take it you’re on the selection panel.”]
    Elena Marović::“I’m supposed to chair it. My husband suggested I put on a false moustache. Very helpful man.”
    -> clerk

=== clerk ===
Elena Marović::“The clerk can appoint a deputy chair. Or we could send the whole pile back and ask for numbered copies. We’ve got time to do either before the shortlist goes up.”
Elena Marović::{GetVar("books_pact") > 0:“I’ve just asked a roomful of people to publish their accounts. I’d rather they didn’t find out about this from the papers.”}
+ [“Number every application. Give the key to the clerk.”]
    ~ SetFlag("blind_review", true)
    Elena Marović::“All sixty?”
    You::“You said we had time.”
    Elena Marović::She smiles. “I was hoping you’d say that. It sounds so much better when it’s somebody else’s idea.”
    Elena Marović::She leaves you the clean half of her eraser. “For when you do your estimates. I’ll help you take the borrowing figures to committee.”
    -> END
+ [“Let your deputy chair it. You can go home and ask him how his day was.”]
    ~ SetFlag("recused", true)
    Elena Marović::“He’ll say ‘fine’. Then he’ll disappear upstairs and tell his sister everything.”
    Elena Marović::She puts the forms away. “I’ll ring the clerk first.”
    -> END

=== stool ===
Rima Sol, the labour minister, turns a photograph round so you can see it. A row of apprentices in borrowed overalls. Half a bicycle. A green wooden stool.
Rima Sol::“See that stool? Ask our finance minister about it sometime. Elena and I bought it for three crowns when we shared a flat in Lyr. See the burn on the seat? She used to put a hot pan there when the gas went out.”
You::“You gave it to the yard?”
Rima Sol::“My brother borrowed it in March. Nineteen years ago.”
Rima Sol::{GetVar("blind_review") > 0:“Elena told me about the numbered forms. She spent a whole Sunday covering up little roofs on sevens.”}
Rima Sol::{GetVar("recused") > 0:“Elena stepped off the panel. Her boy still thinks it’s because she had a dentist’s appointment.”}
+ [“What’s the stool doing in the photograph?”]
    Rima Sol::“That’s where they sit when the foreman wants a word. Yesterday one of the girls put it on the other side of his desk.”
    -> rota
+ [“You two never sit together at council. I thought you hardly knew her.”]
    Rima Sol::“I know what she puts in her tea. I also know she’ll cost a lost hour to the last penny and forget to ask who lost it.”
    -> rota

=== rota ===
Rima Sol::“The college is reviewing the early shift. Elena wants us to give them one answer. I want them to hear what the students have to say about getting the first boat.”
Rima Sol::{GetVar("Training") > 0:“We’ve got the stipends now. It’d be nice if they could get to class.”}
+ [“Let the apprentices elect someone. Give that person the stool.”]
    ~ SetFlag("apprentice_chair",true)
    The photograph comes back an hour later. The girl has drawn a crown on the stool in green ink.
    Rima Sol::Rima has added a note. “I think you’ve started something. I’ll bring their representative to the next committee.”
    -> END
+ [“Write it together. Put both views in the minutes if you disagree.”]
    ~ SetFlag("joint_minutes",true)
    Rima Sol::“We’ll need a long lunch.”
    At four, an empty plate comes back from the cabinet room with a pencilled list of sailing times underneath. Two different hands, arguing even in the margins.
    -> END

=== radio_hour ===
Tarin Vale, your foreign minister, asks if you mind turning the radio down. Then she sets another radio on your desk.
Tarin Vale::“This is the one we use at home. My father repaired the dial with a shirt button. You have to push quite hard.”
There’s a burst of static. A man gives his boat’s name and the number of people aboard. Another voice repeats the figures in the language of Karsin.
Tarin Vale::“My father. And the woman who bought his old boat. They do this every day at six.”
+ [“Why does she count them twice?”]
    Tarin Vale::“Last winter he came home with two men he’d taken off a sinking launch. She’d counted them as missing. She spent the night looking for them.”
    -> channel
+ [Wait for the second boat to finish.]
    A little voice comes over the speaker. “Goodnight, Grandad.” Tarin turns the dial down quickly. “That’s my niece. She’ll be mortified if she finds out who’s listening.”
    You::“As far as she’s concerned, I was out of the room.”
    -> channel

=== channel ===
Tarin Vale::{GetVar("refit") > 0:“Our patrols are back at sea. The skippers would like to know what happens if they meet one of theirs on the way home.”}
Tarin Vale::“The skippers want an official daily call between the two ports. If we stop surveying, they could still bring both fleets home without having to guess where the patrols are.”
+ [“Give the crews the channel. Let them set the times.”]
    ~ SetFlag("crew_line",true)
    Tarin Vale::“I’ll ask them. If they agree, I can put a safe return clause on the table before the survey vote.”
    Tarin Vale::She reaches for the radio. You hear her say, “Dad, I’m at work. I’ll do the voices when I get home.”
    -> END
+ [“Keep the family call private. Have the ministry contact the harbour masters.”]
    ~ SetFlag("official_line",true)
    Tarin Vale::“That’ll take longer. We’ll have to use the existing terms for the survey.”
    Tarin Vale::She switches the radio off. “Thank you for asking. I hadn’t realised how much I wanted to keep that tape.”
    -> END

=== spare_plate ===
Prime Minister Iven Tal is clearing the dining table. He’s carrying three plates down his sleeve with the confidence of a man who has done this for wages.
Iven Tal::“Hotel work,” he says, catching you looking. “Before law school. I could do five then.”
Iven Tal::{GetVar("guard_mandate") > 0:“The Speaker asked me today if she’ll have to show a soldier her pass to get into her own chamber. I couldn’t give her an answer.”}
Iven Tal::{GetVar("Passage") > 0:“The first question in December will be about East Sound. I’ll take that one. I asked for the vote.”}
Iven Tal::He sets a plate down again. “There’s a question about the yard. Finance and Labour have each prepared a statement for the Assembly. Neither of them has read the other’s.”
Iven Tal::{GetVar("joint_minutes") > 0:“I’d like them to do what they did over the timetable. Get the differences out in the open.”}
Iven Tal::{GetVar("yard_pact") > 0:{GetVar("funded_june") > 0:“You got the tutors paid. Rima remembers.”|“Rima had to send those tutors home in June. She hasn’t forgotten.”}}
+ [“How bad is it between them?”]
    Iven Tal::“Elena left a scarf on Rima’s chair this morning because she sits in a draught. Then she spent an hour trying to get her figures thrown out.”
    -> minutes
+ [“Tell me what you’d do.”]
    Iven Tal::“When two people sent the same dinner back I used to take the cook out to the table.”
    -> minutes

=== minutes ===
{GetVar("joint_ready") > 0:Both ministers have agreed to sit down with you. Tal thinks a common statement could bring two undecided deputies back.|Tal has room for two statements on the order paper. The ministers haven’t agreed on a joint appearance.}
+ {GetVar("joint_ready") > 0} [Set two more places. Ask them to present together.]
    ~ SetFlag("shared_desk",true)
    ~ Shift("Chamber",2)
    Elena arrives first. Rima brings the green stool.
    Elena Marović::“You kept that thing?”
    Rima Sol::“No. I stole it back.”
    By the time the soup arrives they’ve agreed on a timetable. Tal is standing behind you with the ladle, grinning.
    -> END
+ [“Take the questions yourself. I’ll sit behind you.”]
    ~ SetFlag("tal_floor",true)
    Iven Tal::“Then for heaven’s sake try to look interested. Last time I spoke for twenty minutes and your mother did the crossword.”
    -> END
+ [“Let them both speak. Put the full disagreement on the record.”]
    ~ SetFlag("separate_record",true)
    Iven Tal::“Fair enough.” Tal picks up the last plate. “I’ll have to move the transport debate. The two of them can go on for hours.”
    -> END

=== kitchen_table ===
Someone has put your mother’s gardening shoes on the kitchen table. There’s a tiny paper fish sticking out of the left one.
Elin::Elin is bent over a cardboard box with her hair tied up in a tea towel. “Before you ask, I’ve been looking for her spare greenhouse key since six.”
You::“She kept it in the freezer.”
Elin opens the freezer. The key is sitting in an ice tray beside the peas.
+ [“She said it was the one place neither of us ever looked.”]
    Elin::“That was after you tried to grow tomatoes in December.”
    You::“They grew.”
    Elin::“You served six people one tomato.”
    -> paper_fish
+ [“I came down here to tell her the roses were out.”]
    Elin::Elin closes the freezer very gently. “I still save her a seat on the tram. I put my bag there until we’ve passed her stop.”
    For a little while you sit together on the edge of the kitchen table.
    -> paper_fish

=== paper_fish ===
You ease the fish out of the shoe. A child has written a question along its belly. Do the fish get dizzy when the tide turns the turbines?
Elin::“Mum promised she’d go back to the island school with an answer. They wrote to me yesterday. I drafted a very official reply, and then I thought, I could just go.”
Elin::She sets the fish between your cups. “Will you come with me in October? We could ask the marine station to join the class.”
+ [“Let’s do it. You get the scientists. I’ll bring the fish.”]
    ~ SetFlag("school_visit",true)
    ~ Shift("Elin",1)
    Elin::“Put it somewhere safe.” She opens the freezer for you.
    -> END
+ [“Let the scientists take the class. I’d like a day with just you.”]
    ~ SetFlag("quiet_day",true)
    ~ Shift("Elin",1)
    Elin::“I know a place with no reception. It’s the laundry downstairs.”
    -> END

=== heat_network ===
The heat alert on your phone goes off at the same time as everyone else’s. For a few seconds the council room sounds like a reversing van.
Housing officer::A housing officer from Venn is still on the video wall. “It’s thirty-four degrees in my dad’s bedroom at midnight. The building charges him the peak rate to cool it. He sleeps on the bus instead.”
Housing officer::{GetVar("Halls") > 0:“You opened the halls to both faiths. I’ve got the keys here. What I need is people who can stay all night.”|“We can keep the bus stations cool. What I need is drivers willing to change shifts.”}
+ [“Who’s already doing the rounds?”]
    Housing officer::“River volunteers take the early shift. Lantern families have the vans. Neither group wants to hand over a list of vulnerable residents to the other.”
    -> heat_terms
+ [“Can your father tell us which stops people use?”]
    Housing officer::“I asked him. He’s got a list of the stops with working lifts. And a fairly long list of the ones the app says are working.”
    -> heat_terms

=== heat_terms ===
The council has a single overnight crew to spare. Dispatching it to one region means a longer wait in the other.
{GetVar("volunteers") > 0:Both congregations offer a second crew. Enough residents have signed up to keep both routes open. Two undecided deputies will back Tal if the routes run together.|The volunteer rota still has gaps. A joint route needs positive support from both faiths and enough public support. The briefing gives the exact threshold.}
+ {GetVar("volunteers") > 0} [Ask the volunteer drivers to cover both routes.]
    ~ SetFlag("joint_route",true)
    ~ Shift("Chamber",2)
    ~ Shift("Coast",1)
    ~ Shift("Inland",1)
    At dawn the officer sends a photo of her father asleep at home, his phone charging on the floor beside him.
    -> END
+ [Send the bus inland. The coast will have to wait.]
    ~ SetFlag("estate_bus",true)
    ~ Shift("Inland",2)
    ~ Shift("Coast",-1)
    The first driver turns off the recorded announcements. Half the passengers are asleep by the second stop.
    -> END
+ [Send the bus to the coast. The inland estates will have to wait.]
    ~ SetFlag("quay_bus",true)
    ~ Shift("Coast",2)
    ~ Shift("Inland",-1)
    The fish market gives the drivers its overnight charging slots. In Venn the housing officer takes her father home with her.
    -> END

=== sunday_home ===
Elin::{GetVar("school_visit") > 0:The school sends a message before breakfast. They’ve moved the visit online so the children on the islands can join. Elin has drawn a fish on the back of an electricity bill.|Elin finds you in the palace laundry, sitting on the worktop with two mugs of coffee. “I see you’ve discovered the only room in the building where the press office can’t reach us.”}
Elin::{GetVar("quiet_day") > 0:“You remembered. I thought I’d have to come and kidnap you.”}
{GetVar("Passage") > 0:She keeps the coast guard’s family channel open on her phone. Every so often a name appears and she ticks it off against a list.}
Elin::“I’ve been going through the messages people send after a cabinet meeting. You should see the ones that don’t make the official roundup.”
{GetVar("Knowledge") > 0:She plays a voice note from a Daran student. “My daughter’s six. She thinks we’re in the same year because we both started school this year. Please don’t tell her I’m thirty-eight.”}
{GetVar("Engineering") > 0:A machinist in Venn has sent a photograph of two halves of a pump. “Apparently one of these took nine weeks to arrive last year. You’ll have to tell me which one.”}
{GetVar("Logistics") > 0:There’s a picture of twins standing at the fence by the new freight line. Behind it, a complaint about the twelve minutes the passenger train now spends at a signal. Both came from the same address.}
{GetVar("Knowledge")+GetVar("Engineering")+GetVar("Logistics") == 0:She shows you a voice note from Leda at Venn hospital. It’s a minute of a baby hiccupping. “First grandchild. She sent it to the whole cabinet by mistake.”}
+ [“How many of those did Mum actually answer?”]
    Elin::“There’s a folder called Finished. I thought it meant she’d replied.” Elin takes your mug. “It’s people who’d finished treatment. She’d ring them a month later.”
    -> sunday_reply
+ [“How long have you been reading them on your own?”]
    Elin::“Since the funeral. I was trying to find the last thing she’d read.” She rubs a thumb along the edge of her phone. “I never did.”
    -> sunday_reply

=== sunday_reply ===
Elin::“Can we do one together? I keep starting with ‘On behalf of the Crown’ and then I sound like the tax office.”
+ [“Put it on speaker. You go first.”]
    ~ SetFlag("shared_call",true)
    ~ Shift("Elin",1)
    The call goes to voicemail. Elin gets as far as “On behalf” and you both have to hang up. It takes three tries to leave a message.
    -> END
+ [“I’ll write it. You tell me when I sound like Mum.”]
    ~ SetFlag("shared_note",true)
    ~ Shift("Elin",1)
    You::“Dear…” you begin.
    Elin::“There. That sounds like you.”
    -> END

=== cabinet_law ===
The cabinet has to decide who sets the price of charging an electric vehicle. The Crown owns half the national network. A private operator owns the rest.
Iven Tal, your prime minister, has brought the transport minister and a map of every public charging point in Varenna. Half the lights on it are grey.
You::“Broken?” you ask.
Iven Tal::“Private. We own half the network. A district ambulance has to carry three different accounts to cross the country.”
Transport minister::The minister touches one of the grey dots. “My father runs that station. He mortgaged the house to put in two fast bays. He’d quite like to know if he’s about to lose his customers.”
+ [“What would it take to buy the other half?”]
    ~ SetFlag("buy_hearing",true)
    Transport minister::“A hundred and twenty million, plus ten for the transfer. We could make one public card work everywhere.”
    Iven Tal::Tal closes the map. “I’ll bring the inland delegation into the room. One of them will back the purchase. You still have to put the bill to the Assembly.”
    -> END
+ [“What would the operator pay for our shares?”]
    ~ SetFlag("sale_hearing",true)
    Transport minister::“A hundred and twenty million. Ten goes to the transfer. The company takes on expansion, but we give up the right to set its prices.”
    Iven Tal::“I’ll ask the port delegation to attend. That’s one extra voice for the sale if you propose it.”
    -> END

=== inauguration ===
At Daran Technical University, Mina, the first student admitted from the evening school, has a sleeping baby strapped to her chest. The dean is whispering instructions into a microphone that is very much on.
Student::“Can you hold this?” she asks you.
For one alarming second you think she means the baby. She hands you a pair of scissors.
Student::{GetVar("law_Tuition") > 0:“Last year my deposit was more than two months’ rent. This year I bought a laptop.”}
Student::{GetVar("law_Dual") > 0:“My placement starts at six. The nursery opens at seven. Could you mention that when you talk to the dean?”}
+ [“Would you like to show us the campus before the speeches?”]
    ~ SetFlag("campus_walk",true)
    ~ Shift("Inland",1)
    She takes you straight to the broken lift. The dean spends the rest of the tour on the phone to the contractor.
    -> END
+ [“Take my place at the lectern. I’ll keep an eye on the time.”]
    ~ SetFlag("campus_floor",true)
    ~ Shift("Chamber",1)
    You::“You have four minutes,” you tell her. She takes eleven. A deputy from the south stays behind to ask for a copy of her speech.
    -> END

=== summit ===
Mera wants its port to certify disputed loads. Each inspection would earn the island a fee. The island delegation has patched a fishing boat into the summit by satellite. The deck rolls gently behind its captain. A mug slides out of view.
Tarin Vale::Tarin Vale, your foreign minister, leans across. “That’s skipper Jan Orri. He’s the one whose logbook Karsin took. He wanted to come ashore, but he’d lose a day’s catch.”
Fishing captain::The chair from Mera asks who will certify the cargo if the two countries disagree. The captain holds up an empty hand. “They’ve still got my book.”
+ [“Give a crew representative a seat on the inspections panel.”]
    ~ SetFlag("summit_crew",true)
    ~ Shift("Coast",1)
    Tarin writes the amendment. “That gives us another point with Mera. The cargo agreement itself still needs a vote.”
    The captain ducks below the camera and comes back with his mug.
    -> END
+ [“Publish every disputed inspection for the Assembly to review.”]
    ~ SetFlag("summit_public",true)
    ~ Shift("Chamber",1)
    The chair agrees to a public register. A deputy beside you puts down her phone. “Tell Tal he can count on me.”
    -> END

=== law_review ===
The clerk brings the first letters about the laws you sponsored. Several came through the same district office, bundled into a single file.
{GetVar("law_Sell") > 0:An ambulance driver sends a picture of three charging receipts for one trip. “Which one goes on my expenses?”}
{GetVar("law_Buy") > 0:A night driver sends a picture of the national charging card. “I got to throw out the other three.”}
{GetVar("law_Visas") > 0:A newly recognised engineer has attached a photograph of her first payslip and a rental application marked unsuccessful.}
{GetVar("law_Return") > 0:A teacher asks for two more desks. A family has come home after nine years in Mera.}
{GetVar("law_Privacy") > 0:A volunteer writes that she’s driving the night bus again. She can finally keep her home address off the shared roster.}
{GetVar("law_Open") > 0:A local paper has started printing the names of winning bidders next to its council reports.}
Iven Tal::“We can take their evidence in public,” says Tal. “Or I can send the committee to the districts. If you want to replace a law, there’s still time for a winter vote.”
+ [“Let the witnesses question the ministers here.”]
    ~ SetFlag("review_public",true)
    ~ Shift("Chamber",1)
    The clerk moves the microphones to the visitors’ side of the table.
    -> END
+ [“Go to the inland districts. Pay the witnesses for their time out of my travel allowance.”]
    ~ SetFlag("review_local",true)
    ~ Shift("Inland",1)
    The clerk crosses the royal motorcade off the booking and reserves twelve seats on the morning train.
    -> END

=== tal_check ===
{GetVar("Quarter") == 1:
    ~ SetFlag("tal_q1",true)
    Iven Tal::Prime Minister Iven Tal has brought his own lunch to the palace. He unwraps half a sandwich and offers you the other half. “Someone cancelled the kitchen order when your mother died. We’ve had six meetings here since. Nobody wants to be the one to put it back.”
    Iven Tal::He opens the hospital’s freight file. “The ward can authorise a repair. Only the port can release the part. I’d like to know who speaks for both when a truck gets stuck.”
}
{GetVar("Quarter") == 2:
    ~ SetFlag("tal_q2",true)
    Tal is standing in the public gallery. Below, a porter is gathering the cups left by the budget committee.
    Iven Tal::{GetVar("register") > 0:“That register got us the dates. I’m still missing a signature.”|“There’s a gap between the port log and the hospital copy. I’m trying to work out whether anyone saw the goods change hands.”}
}
{GetVar("Quarter") == 3:
    ~ SetFlag("tal_q3",true)
    Tal brings a form the port uses to release emergency supplies. There are seven boxes for signatures. Three belong to offices that close at five.
    Iven Tal::“When the first heat alert came in, the dispatcher spent forty minutes looking for a night supervisor. I’d like a rule that works at two in the morning.”
}
{GetVar("Quarter") == 4:
    ~ SetFlag("tal_q4",true)
    Iven Tal::Tal pulls up the minutes of the household meeting. “Mira Senn has agreed to return the second payment. I’ve got a dozen district managers asking what to do the next time a carrier disputes a bill.”
    Iven Tal::{GetVar("auditor") > 0:“Your auditor can check the paperwork afterwards. Who makes the call on the day?”|“Tomas gave me his private number. He can’t take every call.”}
}
Iven Tal::{GetVar("Votes") < 106:“One other thing. I can still bring your bills to a vote. I can’t promise to defend the palace in December. I’m short of a majority myself.”}
+ {GetVar("engineer") > 0 && GetVar("trace") == 0} [“I used to sign the test sheet. Use the serial number on it for every stage of delivery.”]
    Iven Tal::Tal sketches a box on the dispatch form. “Here, beside the engineer’s signature. That saves the ward typing it all out again.”
    -> traced
+ {GetVar("depot") > 0 && GetVar("trace") == 0} [“At the depot we scanned the last seal before unloading. Give the ward that same record.”]
    Iven Tal::“Even when the shift changes?” He tries the sample code on his phone. “Yes. There’s the night crew.”
    -> traced
+ {GetVar("accounts") > 0 && GetVar("trace") == 0} [“We used one purchase number across every department. I can show your clerk.”]
    You find the number in the corner of the freight slip. Tal draws a line through the space for a second one.
    -> traced
+ [“Put a ward manager on the call with the port. I want to hear where they disagree.”]
    ~ SetFlag("ward_manager",true)
    Iven Tal::“I’ll ask Leda who’s on duty. We can work around the handover.”
    -> END
+ [“Send the district managers the file first. They have to live with the procedure.”]
    ~ SetFlag("district_review",true)
    Iven Tal::“Give me a week. They’ll want to compare it with their own deliveries.”
    -> END

=== traced ===
~ SetFlag("trace",true)
Iven Tal::“Let me try it on the next load before we change every form in the country.”
-> END

=== last_bus ===
The second Thursday of April. You’re downstairs at Venn hospital waiting for the lift when Leda asks if you’ve got a minute.
Leda::{GetVar("Fuel") > 0:“Your Majesty, one of the families who stayed here in January has been back for follow-up appointments. The father asked to speak to you about the bus.”|“Your Majesty, the father who wanted a seat in the ambulance is back for a follow-up. He’d like to tell you about the journey.”}
She introduces him as Marek, a machinist from Keld. He takes a paper ticket out of his wallet. It reads 05:40. His appointment was at two.
Marek::“If I take the next one, I miss the connection at Keld. I’m usually back in time to put my daughter to bed. Yesterday I wasn’t.”
Leda::“I can move six appointments a week. The early slots are full of people who live across the street. Nobody ever thought to ask how far the others had come.”
+ [“Ask patients to swap when you confirm the appointment. No one loses a place.”]
    ~ SetFlag("bus_swap",true)
    Leda::“We can try that on Thursday. There’s a woman who always asks for a late slot so she can take her husband to work.”
    Marek::“Could you ring me? I’m on the factory floor until five. I don’t see the messages.”
    -> END
+ [“Let the clinic in Keld handle the routine visits. Which ones actually need the hospital?”]
    ~ SetFlag("bus_local",true)
    Leda::“Blood tests, mostly. I’ll have to ask their nurse how many she can fit in. She’s on her own on Fridays.”
    Marek::“My brother works next door. I could leave the little one with him.”
    -> END

=== last_bus_return ===
In October, a brown envelope turns up in the palace post. Inside are six months of appointment slips and a photograph of a girl in a swimming cap. Leda calls while you’re looking at it.
Leda::“Marek said you’d remember him. The bus from Keld. That’s his daughter at her first race.”
The inland mayors want the results published now. The Assembly committee chair has asked Tal for a month to finish the trial before anyone gives evidence.
{GetVar("bus_swap") > 0:
    Leda::“We found four people willing to swap. He made it to the pool with ten minutes to spare. Two others still miss the last bus. One works nights and never picks up when we ring.”
- else:
    Leda::“We got his blood tests moved to Keld. He got to see her swim. The nurse there stayed late three Fridays in a row. I’ve stopped sending her new referrals until we sort that out.”
}
{GetVar("Clinics") > 0:Leda::“The extra clinic shifts helped us cover the phones. Keld still has to do its own bookings.”}
+ [“Send Tal the waiting times, including the two trips that were hardest to arrange. Leave the families’ names out.”]
    ~ SetFlag("bus_evidence",true)
    ~ Shift("Inland",1)
    Leda::“I’ll send him the timetables too. Half those connections look possible if you’ve never tried walking between the stops.”
    -> END
+ [“Keep the trial at Venn for now. Give the staff a month to fix the gaps before the committee calls them in.”]
    ~ SetFlag("bus_trial",true)
    ~ Shift("Chamber",1)
    Leda::“Good. The committee chair has been asking us for more time. She’ll back Tal’s timetable if he gives us another month.”
    -> END


=== kes_winter ===
At five you call Kes back. Nara has put the two orders side by side. One is missing its second page.
Nara Vey::“Your mother approved a wider entrance for emergency freight. The contractor sent the crew a plan for a commercial depot instead. Look at the account number.”
{GetVar("depot") > 0:You recognise Cavo’s dispatch prefix.|{GetVar("accounts") > 0:You match the last six digits to the hospital invoice.|{GetVar("engineer") > 0:The drawing puts a loading rail straight through the service benches.|The number matches the hospital carrier’s account.}}}
Iven Tal::“It’s the firm holding Venn’s transformer. They’ve bid for a ten-year lease. If they win, the repair shop moves out. Twelve apprentices need to know whether to enrol.”
+ [“Mr Orr, I’ll make sure the trainees have a bench. Bring me your figures in April.”]
    ~ SetFlag("bench",true)
    ~ Shift("Inland",1)
    Davin Orr::“I’ll tell them exactly that. Could you send a letter, Your Majesty? The bank will want something in writing.”
    -> END
+ [“Publish both offers. I want every bidder working from the same measurements.”]
    ~ SetFlag("audit_bid",true)
    ~ Shift("Chamber",1)
    Iven Tal::“Including the rent we charge now? Good. I’ll warn the estate director. It hasn’t changed since 2031.”
    -> END

=== kes_spring ===
The morning after the April hearing, the first two tenders arrive from Kes. The carrier has listed the workshop’s staff as available for hire. Labour minister Rima Sol has checked the names.
Rima Sol::“Sera Orr. She’s a licensed aircraft mechanic. Her father runs the workshop. She wrote the cooperative bid for him.”
Sera Orr::“I also applied for the cargo job, Your Majesty. My father knows. He drove me to the interview.”
{GetVar("bench") > 0:Sera has brought your January letter about the trainees. She wants to know whether it covers people who change employers.|{GetVar("audit_bid") > 0:The published rent has brought six more mechanics into the cooperative. Sera has applied to both.|The carrier wants exclusive use. The workshop wants a ten-year lease.}}
Sera Orr::“The freight company turned me down at midnight. Their system thinks my licence expired. I renewed it in February. I can’t find a person to tell.”
Ina Ser::“The same service checks pilots and port workers. I could bring a right of appeal to the Assembly. Your office could also ask for this one file back.”
+ [“Send me the bill. Leave her name out of the debate.”]
    ~ SetFlag("appeal_backed",true)
    Ina Ser::“I’ll ask the Speaker for time. The district members have been waiting for someone to sponsor it.”
    -> END
+ [“Ask for her file, with her permission. I want to see where the mistake happened.”]
    ~ SetFlag("case_review",true)
    Sera Orr::“I’d like to be there when they open it. I’ve been trying to get a copy for a month.”
    -> END

=== kes_summer ===
On Friday the estate surveyor sends the missing page. Mara authorised access for hospital cargo only, with the repair bays protected until December. The carrier priced the job as if it already had the lease.
{GetVar("split_work") > 0:The empty bay you opened in January now takes urgent deliveries. The carrier wants its commercial rate for each one.|{GetVar("stay_work") > 0:Your stop order kept both bays intact. The crew’s call-out charge appears on the same account as the hospital freight.|The estate lawyer asks for both plans to be filed with the bids.}}
{GetVar("register") > 0:The Assembly can now compare the account with the public freight register.|Nara sends the account to the household lawyers for comparison with the Cavo invoices.}
On the first Sunday in July you go looking for a quiet place to read the drought report. Halfway down the east corridor somebody is playing the same four bars, very slowly, on the piano.
Elin::“You can come in. I can see your shoes under the door.”
Elin teaches piano in Lyr. Her pupils are giving the winter concert. On the invitation, she has crossed out the words “in memory of” and written “music chosen by” above them.
Elin::“Mum picked the whole programme last year. She even circled the interval. Twenty minutes, underlined twice.”
You::“She thought they poured the drinks too slowly.”
Elin::“They do. Will you try the left hand? I can’t tell if it’s me or the piano.”
+ [“Move over. Start where you keep getting stuck.”]
    ~ SetFlag("duet",true)
    Elin::“I wasn’t stuck. I was waiting for you to sit down.”
    By the third attempt you can get to the bottom of the page. She writes both your initials above the first bar.
    -> END
+ [“I can turn the pages. I’d rather hear you play it properly.”]
    ~ SetFlag("back_row",true)
    Elin::“Then watch my foot. When I kick you, turn.”
    She gets through the difficult passage on the first try. You stay for the rest of the morning.
    -> END

=== photograph ===
Anet Vos has covered the palace for twenty years. She sends Nara a photograph before the evening edition closes. It shows your mother outside the workshop with a sign behind her that reads “Cargo concession approved”.
Nara Vey::“That was the November survey. Look at the reflection in the hangar window. The sign in the glass says ‘Rescue access’.”
{GetVar("split_work") > 0:The carrier has attached your permission to use the empty bay as evidence of a deal.|{GetVar("stay_work") > 0:The caption says you cancelled a contract in January. All you stopped was work on the doors.|The paper wants to know whether the Queen awarded a lease.}}
Ina Ser::{GetVar("law_Open") > 0:“The bids are public under the new law. We can link the original to the file tonight.”|{GetVar("law_Privacy") > 0:“The trainees are identifiable in the original. We have to mask their faces and passes before release.”|“The estate camera signed the original. The Speaker will accept it, even in a closed hearing.”}}
Nara Vey::“The crew want their names kept out of it. The deputies want the correction before the tenders close.”
+ [“Give Vos the original with the crew masked. Put my January instruction beside it.”]
    ~ SetFlag("clip_public",true)
    ~ Shift("Chamber",1)
    Nara Vey::“She’ll run both. She also wants to know who gave the contractor our survey drawings. I’ll put that to the director.”
    -> END
+ [“Send it to the Speaker in confidence. Have both bidders correct the record.”]
    ~ SetFlag("clip_private",true)
    ~ Shift("Inland",1)
    Ina Ser::“The mechanics will give evidence in private. The newspaper goes to print at six. I’ll tell them what we can confirm.”
    -> END

=== kes_autumn ===
At the October inspection of Kes, Davin Orr has marked the outline of a freight pod on the hangar floor. You have to step across it to reach his desk.
{GetVar("Strip") > 0:{GetVar("air_drop") > 0:The north runway is still marked with the tyre tracks from the August relief flights.|The engineers have reopened the north runway. Its use is separate from the lease.}|The north strip is still closed. The cargo bid uses the main runway.}
Sera Orr::{GetVar("Appeal") > 0:“The new reviewer found my certificate under my old address. I’ve been offered the job now.”|{GetVar("case_review") > 0:“They let me see the file. It had my old address. They’re still waiting for someone to authorise the change.”|“I’m still waiting on the licence. I took a temporary job in dispatch.”}}
Elena Marović::“The carrier will advance 120 million for next year. The cooperative needs 25 million to take possession. Both bids expire in December.”
Twenty-six mechanics would have to reapply for cargo jobs. Ivo, nineteen, has a place on the next repair course if the benches stay.
Davin Orr::“I’ve worked here thirty-one years. I’d like my daughter to take the other job if she wants it. I’d also like to finish a shift without wondering who owns the lathe.”
{GetVar("bench") > 0:Your letter promising space for trainees is pinned to the tool board. The cargo offer has no such guarantee.}
+ [“Let me hear the staff before I send the offers to Council.”]
    ~ SetFlag("lease_heard",true)
    ~ SetFlag("floor_heard",true)
    Sera Orr::“Ask the night shift as well. Half of them commute from Venn. The cargo company pays for the bus.”
    Both leases will be on your desk under Royal decrees, Government.
    -> END
+ [“Send both contracts to Council. I want the cost of leaving things as they are.”]
    ~ SetFlag("lease_heard",true)
    Elena Marović::“The current operator would stay month to month. No advance, no deposit. They won’t take on a new class without a longer lease.”
    The two contracts are available under Royal decrees, Government.
    -> END

=== december_call ===
Nara returns the two January orders to you for filing. Your mother wrote “keep the workshop until December” on the reverse in green ink.
{GetVar("bench") > 0:{GetVar("Trust") > 0:Ivo has a bench for spring, as you promised.|The college has asked you where to place Ivo. Your January guarantee is still on file.}}
{GetVar("audit_bid") > 0:Both lease offers are in the public record. The Assembly has asked for the same terms at the next estate auction.}
{GetVar("summit_public") > 0:Karsin’s embassy sends the inspection figures to every newspaper at once.|{GetVar("summit_crew") > 0:Jan Orri’s signature is on the first inspection note from Mera.}}
The count takes eleven minutes. You listen from the little room behind the Speaker’s chair, where the sound comes through the wall a moment before it reaches the television.
{GetVar("Votes") >= 106:Tal has kept his majority. He finds you in the corridor with the first draft of his January programme.|Tal has lost the vote. He gives the Speaker his resignation and waits for you by the stairs.}
Iven Tal::{GetVar("Votes") >= 106:“Your Majesty, I can get one item heard before the budget. I’d like to agree on it tonight.”|“The Speaker will start looking for a new majority tomorrow. You’ll see the party leaders before I do. What will you ask them for?”}
{GetVar("Passage") > 0:A list from the defence ministry has reached the palace. It gives the length of each crew’s deployment, including the days spent waiting for relief.|{GetVar("accord") > 0:Mera has asked whether local councils will receive any future survey royalties.|The estate office has sent a list of every royal lease expiring in 2051. There are forty-three.}}
{GetVar("Trust") > 0:Davin Orr has signed for the keys at Kes. For the first time he has written “member” in the space marked “position”.}
{GetVar("Rent") > 0:The carrier has asked for the names of the night shift. Sera Orr wants to know whether to send the trainees’ names too.}
{GetVar("lease_heard") > 0 && GetVar("Rent") == 0 && GetVar("Trust") == 0:The temporary licence at Kes runs out at the end of January. Davin Orr is still waiting to place the spring class.}
+ [“Every estate lease should come with a plan for the people already working there. Start with Kes.”]
    ~ SetFlag("next_estate",true)
    Iven Tal::“I’ll send the list to Labour tonight. They should speak to the night shift before the day managers arrive.”
    -> END
+ {GetVar("Passage") > 0} [“Bring the service chiefs and the families together. I want dates for relief and leave.”]
    ~ SetFlag("next_leave",true)
    Iven Tal::“Adel’s been asking for that meeting. I’ll give her the room.”
    -> END
+ [“Show the districts what we can afford before we offer them anything.”]
    ~ SetFlag("next_budget",true)
    Iven Tal::“Elena has a version of the accounts with the contracts still to be paid. It’s shorter than the one she gave the papers. I’ll have it sent round.”
    -> END
