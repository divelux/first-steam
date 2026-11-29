// First Steam — an interactive story about your first visit to a public sauna.
// (c) 2026 DIVELUX Inc. Story text CC BY 4.0, code MIT.
// Written in Ink. Endings are tagged "ENDING: <name>".

VAR fin = true
VAR manners = 0
VAR showered = false
VAR seat_towel = false
VAR bottle = false
VAR phone_in = false
VAR hat = false
VAR asked_loyly = false
VAR ladles = 0
VAR bench = 1
VAR heat = 0
VAR cooled = 0
VAR quiet = true
VAR returned_hat = false

-> start

=== function place() ===
{fin:
    ~ return "Helsinki"
}
~ return "Duluth"

=== function water() ===
{fin:
    ~ return "the sea"
}
~ return "the lake"

=== function hi() ===
{fin:
    ~ return "\"Moi.\""
}
~ return "\"Evening.\""

=== start ===
# CLEAR
# TITLE: First Steam
It is a dark evening in late November, and you have promised yourself one thing this year: you will go to a public sauna. Not a hotel sauna with nobody in it. A real one, with regulars, a wood stove and cold water a few steps from the door.

Your friend Mia, who grew up with this, wrote you a note on the back of a receipt. It says, in full: "Shower. Towel. Ask. Drink. Cool off. Don't be weird."

You have read it eleven times. You are still not sure about the last one.

Where is your first steam?

* [A harbor sauna in Helsinki, Finland]
    ~ fin = true
    You picked the obvious place. Finland has more saunas than it has reasons to explain them, and the one you chose sits on the edge of the harbor, all dark wood and fogged windows. Through the glass you can see people in swimsuits walking, very calmly, toward the sea.
    -> arrival
* [A lakeshore sauna in Duluth, Minnesota]
    ~ fin = false
    You picked the place where a lot of Finnish families settled more than a century ago and brought their saunas with them. The one you chose is a cedar building on the shore of Lake Superior. The lake is huge and grey and looks like it has opinions.
    -> arrival

=== arrival ===
# CLEAR
The front desk smells like cedar and coffee. A young attendant with a name tag that says {fin:EERO|JESS} slides a key across the counter.

"Mixed session tonight, so swimsuits on," {fin:Eero|Jess} says. "Lockers on the left, showers past the lockers, sauna through the wooden door. The water is out the back. Any questions?"

You have about forty. A laminated sign by the counter lists the house rules in tidy letters.

* [Read the sign properly]
    ~ manners = manners + 1
    You read the whole thing, the way you read instructions on a new appliance: slowly, with your lips moving a little.

    SHOWER BEFORE THE SAUNA.
    SIT ON A TOWEL.
    NO PHONES OR PHOTOS IN THE SAUNA OR CHANGING ROOMS.
    ASK BEFORE THROWING WATER ON THE STONES.
    DRINK WATER. TAKE BREAKS. LEAVE IF YOU FEEL UNWELL.

    It is basically Mia's receipt, but laminated. You feel oddly proud of her.
    -> arrival_q
* [Skim it and nod like you know]
    You let your eyes slide over the sign in a way you hope looks experienced. You catch the words "shower" and "towel" and something in capital letters about phones.

    {fin:Eero|Jess} watches you nod. It is the kind of nod a person makes when they have not read the sign.
    -> arrival_q

= arrival_q
* ["Is there anything first-timers always get wrong?"]
    ~ manners = manners + 1
    {fin:Eero|Jess} brightens, like nobody has asked this in a while.

    "Two things. People skip the shower, and people throw a whole bucket on the stones because they saw it in a video. Ask first. The stove is not a fire you have to put out."

    You file that away under Things Mia Already Told Me But Louder.
    -> lockers
* ["How long should I stay in?"]
    "As long as it feels good, and not a minute more," {fin:Eero|Jess} says. "There's no prize. People who try to win the sauna usually end up on the bench outside, looking at the sky."

    That is somehow both comforting and a warning.
    -> lockers
* [Just say thanks and go]
    "Thanks," you say, and take the key. It is on a stretchy wristband, which makes you feel like a swimmer in a movie about swimmers.
    -> lockers

=== lockers ===
# CLEAR
The changing room is warm and quiet. Benches, hooks, a row of lockers painted the color of old pine. You change into your swimsuit and look at what is left in your bag: a big towel, a small towel, a water bottle and your phone.

* [Lock the phone away]
    ~ manners = manners + 1
    ~ phone_in = false
    You put the phone on the top shelf of the locker and turn the key. It buzzes once, as if to say "you'll be back." You will. But not for a while.
    -> lockers_b
* [Bring the phone, just in case]
    ~ phone_in = true
    You keep the phone in your hand. Just in case. In case of what, you are not sure. In case the sauna needs to be checked against a map.
    -> lockers_b

= lockers_b
* [Take the water bottle too]
    ~ bottle = true
    ~ manners = manners + 1
    You fill the bottle at the tap by the mirror. The water is cold and tastes like nothing, which is exactly how water should taste.
    -> aila
* [Leave the water bottle; you're not here to drink]
    ~ bottle = false
    You leave the bottle in the locker. You came here to sweat, not to stay hydrated like a houseplant.

    Mia's receipt, somewhere in your head, says "Drink." You tell it to be quiet.
    -> aila

=== aila ===
On the bench next to you, an older woman is lacing a small canvas bag shut. She has silver hair cut short, a faded blue swimsuit, and on her head, a grey felt hat shaped like a bell.

She catches you looking. "First time?" she asks.

"Is it that obvious?"

"You are holding your towel like it is a passport." She smiles. "I'm Aila. I have been coming on Thursdays for thirty years. Before that my mother brought me."

* [Ask about the hat]
    "Can I ask about the hat?"

    Aila taps the brim. "Wool felt. It keeps the hot air off the top of my head, so the rest of me can enjoy the heat. Old trick." She lowers her voice, as if sharing a family secret. "Keep it dry. People see wool and think they should soak it. Then they are wearing a hot wet sock on their head. Dry felt does the work."

    She digs in the canvas bag and holds up a second one, a little lopsided. "My husband's. He forgets it on Thursdays and remembers it on Fridays. You can borrow it, if you like."
    -> aila_hat
* [Ask what you should know]
    ~ manners = manners + 1
    "Is there anything I should know?"

    Aila thinks about it seriously. "Be quiet in the right way. Not silent like a library. Quiet like a forest. People talk a little, softly. Nobody talks about work." She ties the bag. "And if you want steam, you ask. Even if it is only you and me in there."

    She notices you looking at her hat. "Wool felt," she says. "Keeps the heat off the top of my head. Dry, always dry." She pulls a spare from the bag. "My husband's. He forgets it. Want to try?"
    -> aila_hat
* [Just say hello]
    {hi()} you say.

    {hi()} Aila says back, and that seems to settle something. She stands, adjusts her grey felt hat and pulls a second one from the bag. "Spare," she says. "In case you want it. People always look at mine."
    -> aila_hat

= aila_hat
* [Borrow the hat]
    ~ hat = true
    You put it on. It is soft and a little loose, and it sits low over your ears. Aila looks at you with approval.

    "Too big," she says, "which is right. Fold the edge up if it falls in your eyes."

    You fold the edge up. You look like a gnome in a storybook. You decide this is fine.
    -> shower
* [Thank her, but go without]
    "Thanks, I think I'll try it plain first."

    "Good. Then you know the difference next time." Aila puts the spare back in the bag. "Shower first," she adds, already walking. "Everyone is watching to see if you shower." She pauses. "Nobody is watching. But shower."
    -> shower

=== shower ===
# CLEAR
The showers are a row of steel heads over a tiled floor. A small sign says, again, SHOWER BEFORE THE SAUNA, this time with a drawing of a stick figure looking very clean.

* [Proper shower: soap, rinse, the works]
    ~ showered = true
    ~ manners = manners + 1
    You wash like you mean it. Warm water, soap, rinse, done. You come out feeling like a person who has read signs and respected them. A man at the next shower gives you a small nod, the kind that says "correct."
    -> towel
* [Quick rinse, mostly for show]
    ~ showered = true
    You stand under the water for exactly as long as it takes to be technically wet. It counts. Probably. Nobody stops you.
    -> towel
* [Skip it. You're about to sweat anyway.]
    You walk past the showers with the confidence of someone who has done the math. The math says: sweat is sweat.

    You get as far as the wooden door when {fin:Eero|Jess} appears beside you, holding a stack of clean towels.

    "Showers are back that way," {fin:Eero|Jess} says, very kindly, in the voice people use for lost dogs. "Everyone does it. It keeps the benches nice for the next person."

    Your ears go hot, and you have not even been in the sauna yet.
    ** [Go back and shower]
        ~ showered = true
        You go back and shower properly. It takes two minutes. Nobody was watching, just as Aila said. Except {fin:Eero|Jess}. And now you.
        -> towel

=== towel ===
You stand in front of the wooden door with your two towels: the big one for afterwards, and the small one.

* [Take the small towel to sit on]
    ~ seat_towel = true
    ~ manners = manners + 1
    You fold the small towel over your arm. It is for the bench, so the wood stays clean and so your legs do not meet the hot top board directly. You feel ready. Mostly.
    -> door
* [Take the big towel and wear it like a cape]
    You drape the big towel over your shoulders like a cape. It is not clear what it is for, but it looks dramatic.
    -> door
* [Go in with no towel at all]
    You leave both towels on the hook. Simpler. Less to carry.
    -> door

=== door ===
# CLEAR
You open the wooden door.

Heat meets you at once, dry and enormous, like walking into a hug from a very large and slightly too warm relative. The room is dim. A black stove stands in the corner under a pile of grey stones. Three wide benches climb the wall like stairs. Four people sit on them in no particular order, sweating with great dignity.

The door is still open behind you. You can feel the heat leaving past your back.

* [Step in and close the door quickly]
    ~ manners = manners + 1
    You step in and pull the door shut behind you. Somebody on the top bench exhales in a way that might mean "thank you." The heat settles again.
    -> door_b
* [Stand in the doorway and take it all in]
    You stand in the doorway and take it all in. It is beautiful. It is also letting all the heat out.

    "Door," says a man on the middle bench. Not rudely. Just the word, the way you might say "rain" when it starts to rain.

    You step in and shut it. The room seems to forgive you, slowly.
    -> door_b

= door_b
{seat_towel:
    You spread the small towel on the bench before you sit.
- else:
    {fin:Eero|Jess} must have seen something, because the door opens a crack and a hand passes in a folded paper seat cover. "For the bench," the voice says. The door closes. You sit on the seat cover. You feel like a sandwich, but a clean one.
}
{hi()} you say, quietly, to the room. Two people nod. One says it back.

Aila is already on the top bench, in her grey hat, eyes closed.

Where do you sit?

* [Top bench, next to Aila. Go big.]
    ~ bench = 3
    You climb to the top. The higher you go, the hotter it gets, because hot air rises and has nowhere else to go. Up here it rests on your shoulders like a heavy coat.
    -> round1
* [Middle bench. A reasonable person's bench.]
    ~ bench = 2
    You take the middle bench. It is hot, properly hot, but you can breathe without thinking about breathing.
    -> round1
* [Bottom bench, near the door, for a gentle start]
    ~ bench = 1
    You sit on the bottom bench. It is warm, the kind of warm where you can think. From down here you can see everyone's feet, which is a strangely friendly view.
    -> round1

=== round1 ===
# CLEAR
For a while nobody says anything. The stove ticks. Somewhere outside a gull complains. The heat starts to work its way in, past your skin, past your shoulders, down to some place in your chest that has been tense since about March.

{phone_in: -> phone_moment}
-> round1_talk

= phone_moment
The phone in your hand feels warm. Then hot. Then very hot, the way a phone feels when it is about to tell you it needs to cool down.

A young man across from you glances at it and then very carefully looks anywhere else. Aila opens one eye.

"Not in here," she says softly. "People come here to be nobody for an hour. A phone makes them somebody again."

* [Apologize and take it back to the locker]
    ~ phone_in = false
    "Sorry. You're right."

    You slip out, closing the door fast this time, and lock the phone away. When you come back, the young man gives you a small nod. You have been forgiven by a stranger in a swimsuit. It feels great.
    -> round1_talk
* ["Just one quick photo of the stove, for my friend?"]
    -> camera_ending

= round1_talk
The man on the middle bench starts talking in a low voice with his neighbor, something about a boat engine and a brother-in-law. Their voices are soft and round.

You feel the urge to say something too.

* [Join in, quietly, about the lake or the weather]
    ~ manners = manners + 1
    "Is it always this calm out there?" you ask, nodding toward the window and the dark water.

    "Tonight it is calm," the boat man says. "Tuesday it was not. Tuesday {water()} tried to come in for a sauna." His neighbor laughs, quietly, into his knees.

    It is a small conversation, the right size for the room.
    -> loyly
* [Tell everyone about your job, at full volume]
    ~ quiet = false
    ~ manners = manners - 1
    You start telling the room about your job. You explain the quarterly targets. You explain your manager. Your voice bounces off the cedar.

    Nobody interrupts. Nobody answers either. The boat man finds something extremely interesting on the ceiling. When you finally stop, the silence comes back like water filling a hole in the sand.

    Aila, without opening her eyes, says: "Nobody talks about work here." It is not a scolding. It sounds more like a weather report.
    -> loyly
* [Say nothing and just listen]
    You say nothing. You listen to the stove, the gull, the low voices, your own breathing. It is the most relaxed silence you have been in for months, and you did not have to do anything to earn it.
    -> loyly

=== loyly ===
# CLEAR
Next to the stove there is a wooden bucket with water in it and a long-handled ladle resting on the rim. The stones on the stove look grey and patient.

You know what this is. You have seen videos. You pour water on the stones, the stones hiss, and a wave of steam rolls up and over everyone. {fin:In Finnish the steam has its own word, löyly, and people say it the way some people say "home."|Up here, people who grew up with it still use the Finnish word for that steam, löyly, and they say it with some pride.}

The room has gone quiet again. The heat has settled a little. It feels like a moment where someone might add steam.
-> ch

= ch
* [Ask the room: "May I throw some water?"]
    ~ asked_loyly = true
    ~ manners = manners + 2
    "Would anyone mind if I put some water on the stones?"
    {fin:
        Aila opens her eyes and smiles. "In Finnish we say: saako heittää löylyä? May I throw löyly? But yes. You may."
    - else:
        Aila opens her eyes. "My grandmother would ask it in Finnish: saako heittää löylyä? May I throw löyly? But yes. You may."
    }
    The boat man raises one hand, palm out: "One for me." That seems to mean one ladle.
    -> loyly_throw
* [Just grab the ladle and go for it]
    ~ manners = manners - 1
    You grab the ladle without a word, dip it deep and swing it over the stones.
    ~ ladles = 1
    -> loyly_unasked
* [Leave the steam to the regulars]
    You decide this is not your moment. You are a guest at somebody else's stove.

    After a minute, Aila says, to nobody in particular, "Saako heittää löylyä?" There are nods. She ladles a little water onto the stones. The steam rises with a long hiss and rolls over the top bench, then down to you. It is softer than you expected and much hotter. Everyone breathes out at once, like a choir.

    "Hyvät löylyt," the boat man says quietly. Good steam. It sounds like a compliment to the stove and to Aila at the same time.
    -> heat1
* [Drink from the ladle. You're thirsty.]
    You pick up the ladle and, before anyone can stop you, take a long drink.

    The water is warm and tastes like a wooden bucket. There is a pause in the room that lasts slightly longer than any pause you have ever experienced.

    "That's for the stones," Aila says gently.

    {bottle:
        "Your bottle is right there," the boat man adds, pointing at it. It is. You put the ladle back and drink from your bottle, cold and clean. Everyone pretends this did not happen. Finns, and the people who learned from them, are very good at that.
    - else:
        "The tap is by the mirror," the boat man adds. "Drinking water. That one is stove water." You put the ladle back, very carefully, as if it might be evidence.
    }
    ~ manners = manners - 1
    -> ch

= loyly_throw
You dip the ladle, not too full, and pour it slowly over the stones.

The stones hiss like a cat that has been surprised in a kitchen. A cloud of steam rises, curls along the ceiling and comes down over the benches like a warm blanket being thrown over a bed. {bench == 3:Up on the top bench it hits you all at once, and you laugh out loud before you can stop yourself.|It reaches you a second later, softened by the room.}

"Hyvät löylyt," the boat man says.

You did that. You made the good steam. You try not to look too pleased with yourself and fail completely.
-> heat1

= loyly_unasked
The stones roar. A thick cloud rolls up and over the room. The boat man flinches; his neighbor puts a hand over his ears, which are suddenly very hot. Aila says nothing, but she pulls the brim of her hat down a little.

It was a lot. It was, honestly, a ladle and a half.

* [Put the ladle down. Read the room.]
    You put the ladle back on the rim. Then, a little late, you say: "Sorry. I should have asked."

    "Next time," Aila says, "ask. Then everybody gets ready, and everybody enjoys it." The boat man nods. Nobody is angry. It is just that you have learned something the hot way.
    -> heat1
* [That was amazing. Do it again. And again.]
    ~ ladles = ladles + 2
    -> steam_storm_ending

=== heat1 ===
# CLEAR
~ heat = bench
{hat:
    ~ heat = heat - 1
}
The heat rises and settles. Sweat starts at your forehead and finds its own way down.

{hat:
    Under the wool felt, the top of your head feels strangely calm, as if your head has gone to a shady spot while the rest of you stays at the party. You understand, now, why Aila has worn one for thirty years.
}
{bench == 3 && not hat:
    Up here, the top of your head is getting the worst of it. Your ears are burning. Your hair feels hot enough to toast bread.
}
{bench == 1:
    Down on the bottom bench, the heat is gentle and steady. You could stay here a while.
}

Time goes by in a way that is hard to measure. Maybe a few minutes. Maybe a few more. People leave one by one, without announcing it, and others come in and close the door fast.

* [Stay a bit longer. You can take it.]
    ~ heat = heat + 2
    You stay. You are tougher than this sauna. You are, at the very least, as tough as the bench.

    {heat >= 4:
        After a while your heartbeat feels loud in your ears and the room seems slightly too bright. That is the body saying something, and it is not saying "well done."
    - else:
        It is hot, but you are fine. You decide you will listen the moment your body says otherwise.
    }
    -> cool1
* [Go out when you've had enough]
    ~ manners = manners + 1
    You notice that you have had enough. Not too much. Enough. Aila said the best rounds end a little before you want them to.
    -> cool1

=== cool1 ===
# CLEAR
{heat >= 5:
    -> overheat_ending
}
{heat >= 4:
    You stand up, and the room tilts a little, politely, like a boat. You hold the rail and step down one bench at a time.
}
You step out the back door into the cold November air.

It is the best thing that has ever happened to your skin. Steam lifts off your arms and shoulders and drifts away in the light from the windows. Down a short wooden path there is a ladder into {water()}, black and still, with a lamp shining on the first few rungs.

Aila is already out here, wrapped in a big towel.

{hat:
    You took the felt hat off at the door, without being told, and you are holding it in your hand, dry and warm. "Good," Aila says, nodding at it. "Not in the water. Never in the water."
}

How do you cool off?

* [Climb down the ladder into the cold water, slowly]
    ~ cooled = cooled + 2
    You walk to the ladder. Aila comes with you, without asking, the way people do here; nobody goes into cold water alone.

    You go in one rung at a time. The cold climbs your legs, your waist, your chest. You make a sound you have never made before, a kind of surprised owl. Then you are in, up to the shoulders, for a few breaths, and then you are climbing out again, every inch of you awake.

    "Now you have been to a sauna," Aila says.
    -> rest1
* [Take the cold shower by the door]
    ~ cooled = cooled + 1
    You take the cold shower by the door. It is a perfectly respectable choice. The water hits your shoulders and you shout one short word that you will not repeat in front of children.

    Aila laughs. "That is the right word," she says. "We have the same word."
    -> rest1
* [Sit on the bench outside and let the air do it]
    ~ cooled = cooled + 1
    You sit on the long bench outside, wrapped in the night air, and let the cold do its work slowly. Your skin goes from hot to warm to cool. It is the gentlest version of cold there is, and it still feels like a small miracle.
    -> rest1
* [Skip the cooling, go straight back in]
    You turn straight back toward the door. Why waste good heat?

    Aila puts a hand on your arm. "The cold is half of it," she says. "Without the cold, it is just a hot room." You sit down next to her instead, mostly because she has not let go of your arm.
    ~ cooled = cooled + 1
    -> rest1

=== rest1 ===
# CLEAR
You sit on the outside bench, wrapped in your big towel{not seat_towel: (you went back for it; Aila insisted)}. The stars are out over {water()}. Somewhere behind you, the stove door clanks as somebody adds wood.

{bottle:
    You open your water bottle and drink half of it in one go. It is the best water you have ever had, which is strange, because it is the same water from the tap by the mirror.
- else:
    Your mouth is very dry. You think about the water bottle in your locker with real longing.
}

* {not bottle} [Go get water from the tap]
    ~ bottle = true
    ~ manners = manners + 1
    You pad inside, fill a cup at the tap by the mirror and drink it slowly, then fill it again. Mia's receipt said "Drink," and Mia, as usual, was right. You will not tell her this.
    -> rest1_b
* {not bottle} [Skip it. You'll drink at home.]
    You decide you will drink at home. It is fine. It is probably fine.

    Aila looks at you and silently hands you her own bottle. "Drink," she says. "Then you get your own." You drink, and you get your own. Arguing with Aila feels like arguing with weather.
    ~ bottle = true
    -> rest1_b
* {bottle} [Offer Aila some water]
    ~ manners = manners + 1
    You offer Aila your bottle. She shakes her head and holds up her own, a battered metal thing covered in stickers from a ski resort. "Thirty years," she says. "I bring water."
    -> rest1_b
* {bottle} [Just sit and look at the stars]
    You sit and look at the stars and drink, and do not think about anything at all, which is a skill you did not know you had.
    -> rest1_b

= rest1_b
"So," Aila says, after a while. "Again?"

* [Yes. Round two.]
    -> round2
* [One round is enough for a first time]
    "I think one round is enough for a first time."

    Aila nods, as if you have said something wise. "Then you leave wanting more. That is the best way."
    -> finale

=== round2 ===
# CLEAR
Back inside, the room has changed. New people, same heat. The boat man is gone. In the corner sits a man with a bundle of birch twigs, still leafy, that smells like a summer forest. {fin:In Finnish it is a vihta or a vasta, depending on which part of the country your grandmother came from.|Aila whispers that the Finns call it a vihta or a vasta, and that people have argued about the word for longer than anyone can remember.}

{seat_towel:
    You spread your small towel on the bench again.
- else:
    You took a paper seat cover from the stack by the door this time, without being told. Aila notices and gives one small nod.
    ~ manners = manners + 1
}

Where do you sit this time?

* [Top bench again, or for the first time]
    ~ bench = 3
    You climb to the top.
    -> round2_b
* [Middle bench]
    ~ bench = 2
    You take the middle bench.
    -> round2_b
* [Bottom bench. You know yourself now.]
    ~ bench = 1
    You take the bottom bench. You know yourself now. It is a nice feeling.
    -> round2_b

= round2_b
The man with the birch bundle looks at you. "Okay if I use this?" he asks. "It gets leaves everywhere."

* ["Go ahead, I love the smell"]
    You nod. He swats his own back and shoulders in a slow, practiced rhythm, and the air fills with the smell of wet birch leaves and summer. A leaf lands on your knee. You keep it there, like a medal.
    -> round2_c
* ["Could you wait until I step out?"]
    "Could you wait until I step out?"

    "Of course." He rests the bundle on his knees. Nobody here seems to mind being asked anything, as long as they are asked.
    -> round2_c

= round2_c
The stones have gone quiet again. People shift on the benches. Someone glances toward the bucket.

{asked_loyly:
    Aila catches your eye and tips her head toward the ladle. "You know how," she says.
}

* {asked_loyly} [Ask the room, then throw one gentle ladle]
    ~ manners = manners + 1
    "Saako heittää löylyä?" you say. Your Finnish is terrible. Everyone understands it anyway.

    Nods all around. The birch man says, "One." You pour one ladle, slowly. The steam rises, rolls, settles. Everyone breathes out together, like a choir that has practiced.

    "Hyvät löylyt," says the birch man.

    "Hyvät löylyt," says Aila, and she says it to you.
    -> heat2
* {not asked_loyly} [Ask the room this time]
    ~ asked_loyly = true
    ~ manners = manners + 1
    "May I put some water on the stones?" you ask.

    "Please," says the birch man. "One, not too full."

    You pour one gentle ladle. The stones hiss, the steam rolls over the benches, and the whole room breathes out. You feel like you have been handed a key to something.
    -> heat2
* [Let someone else do it]
    You let someone else do it. A woman on the top bench asks the question, gets the nods and pours. The steam comes down like warm rain without the rain. You close your eyes.
    -> heat2

=== heat2 ===
~ heat = bench
{hat:
    ~ heat = heat - 1
}
The second round feels different. Slower. You are not worried about anything now: not the door, not the towel, not the ladle. You are just warm.

{hat:
    The felt hat sits on your head, dry and soft, and keeps the top of your head out of the worst of it. You fold the brim up a second time when it slips. Aila sees this and says nothing, which from her is a standing ovation.
}

* [Stay as long as you can, to prove a point]
    ~ heat = heat + 3
    You decide this round is a contest. You will be the last one on the bench. You will win the sauna.

    One by one the others leave. The birch man goes. Aila goes, with a look at you that you choose not to read.
    -> cool2
* [Leave while it still feels good]
    ~ manners = manners + 1
    You leave while it still feels good, the way you leave a party before the music gets too loud. Aila follows a minute later, which you decide is a compliment.
    -> cool2

=== cool2 ===
{heat >= 5:
    -> overheat_ending
}
# CLEAR
Outside again, and the cold is just as good the second time. Better, maybe, because now you know it is coming.

* [Ladder, cold water, slowly, with Aila]
    ~ cooled = cooled + 2
    You go down the ladder together. This time you do not make the owl noise. You make a much smaller noise, a kind of sigh. Aila hears it and laughs. "Now you are a regular," she says. "Regulars sigh."
    -> finale
* [Cold shower]
    ~ cooled = cooled + 1
    The cold shower again. You still say the word. Aila still laughs.
    -> finale
* [Bench and night air]
    ~ cooled = cooled + 1
    You sit on the bench and let the night take the heat out of you, slowly, until you are just a person again, a very relaxed one.
    -> finale

=== finale ===
# CLEAR
You sit wrapped in your big towel. The stove ticks behind the wall. Across the water, lights blink on a ship or a buoy or a house; it is hard to tell and it does not matter.

{hat:You remember the borrowed hat.}
* {hat} [Give the hat back to Aila, dry]
    ~ returned_hat = true
    ~ manners = manners + 1
    You hold out the felt hat. It is warm and perfectly dry.

    Aila turns it over in her hands. "Good," she says. "Dry. Now it just needs to air out." She hangs it on a hook by the door, next to hers, where the cold air can get to it. "Next Thursday it is yours again, if he forgets it. He will forget it."
    -> endings
* {hat} [Forget you're wearing it]
    You forget you are wearing it. It has become part of your head.

    Aila reaches over and lifts it off, kindly, like taking a cat off a chair. "Hang it to air," she says. "Never in a dryer, never in a washing machine. My husband did that once. It came out the size of an egg cup." She hangs it on the hook by the door, next to hers.
    -> endings
* -> endings

=== endings ===
{manners >= 11 && asked_loyly && cooled >= 2:
    -> regular_ending
}
-> good_ending

=== regular_ending ===
# ENDING: Thursday Regular
Aila stands, tucks her towel tighter and looks at you for a long moment, the way a carpenter looks at a board.

"You showered," she says. "You sat on a towel. You asked before the steam. You drank water. You went into the cold. You did not talk about work." She counts these on her fingers. "My mother would say you were raised right."

"My friend wrote it on a receipt," you admit.

"Then your friend was raised right." She picks up her canvas bag. "Thursday. Same time. You can throw the first löyly."

You walk back to the lockers feeling about two inches taller and completely boneless. Your phone is waiting in the locker with a message from Mia: "So?? Were you weird??"

You type back: "No. I think I'm a Thursday person now."

THE END. You found the Thursday Regular ending. There are other ways this evening can go. Some are funnier.
-> END

=== good_ending ===
# ENDING: A Good First Steam
You get dressed slowly. Everything feels a little softer than it did two hours ago: your shoulders, the light in the changing room, the sound of other people's voices.

On the way out, Aila lifts a hand. "Next time," she says, "{not asked_loyly:ask for the steam. |}{cooled < 2:Try the ladder. |}{not bottle:Bring water. |}{manners < 11:And remember Mia's receipt. |}But you did well."

{fin:Eero|Jess} at the front desk asks how it was.

You think about it. The heat. The cold. The quiet. The steam rolling over the benches like a wave that never quite breaks.

"I'll be back," you say. And you mean it.

THE END. You found the A Good First Steam ending. Regulars say there is a better one, if you follow the receipt.
-> END

=== steam_storm_ending ===
# CLEAR
# ENDING: Steam Storm
You throw a second ladle. Then a third. The stones scream like a kettle in a cartoon. The steam comes down not like a blanket but like a wall, and the room goes white.

Somebody says a word in {fin:Finnish|Minnesotan} that you are fairly sure is not in the phrase book.

When the cloud clears a little, you are alone. Everyone has quietly left, one by one, in the polite way people leave a restaurant where someone is having an argument. Aila left last. She did not say anything. She did not need to.

The door opens. {fin:Eero|Jess} looks in, sees you holding the ladle, and sighs the sigh of a person who has seen this before, many times, mostly from people who saw it in a video.

"One ladle," {fin:Eero|Jess} says, "and you ask first. The stove isn't a fire you have to put out. Come cool off for a bit, and then try again. Gently."

You sit outside on the bench in the cold air, holding your own knees, and think about what you have done. Through the window you can see the others go back in, one by one. After a while, Aila comes out and sits beside you.

"Everybody does it once," she says. "My cousin did it twice. On the same day."

THE END. You found the Steam Storm ending. Next time, try asking before the löyly.
-> END

=== camera_ending ===
# CLEAR
# ENDING: Camera Shy
"Just one photo," you say. "Of the stove. For my friend."

You raise the phone. The screen is fogged. Through the fog you can see the stove, and the edge of the boat man's knee, and the young man across from you trying to become invisible.

That is the problem. In a sauna, there is no such thing as a photo of just the stove.

The door opens. {fin:Eero|Jess} has a very calm face. "Phones stay in the lockers," {fin:Eero|Jess} says. "It's the one rule we're strict about. People need to know nobody is taking pictures in here." A pause. "Let's go put it away. You can come back next time, phone-free."

You walk out past the lockers with your hot phone in your hot hand. It shows a message from Mia: "Don't be weird."

You finally understand the last line of the receipt.

THE END. You found the Camera Shy ending. Next time, lock the phone away.
-> END

=== overheat_ending ===
# CLEAR
# ENDING: The Bench Outside
You stand up and the room does a slow, polite spin. Your heart is loud. Your legs feel like they belong to someone with worse legs.

This is the moment Mia's receipt did not cover, so you do the sensible thing: you hold the rail, step down carefully, and go out the back door to sit down in the cool air.

Aila is beside you in a second. She does not fuss. She sits you on the long bench, puts {bottle:your water bottle|her own water bottle} in your hand and says, "Drink. Slowly. Sit." You drink slowly. You sit.

The world stops spinning. The stars come back, one by one, like they were waiting to see if you were okay. You are okay. You are just done for tonight.

"Everybody does this once," Aila says. "The sauna is not a competition. The sauna always wins." She pats your knee. "Next time, leave when it still feels good. Then come back for more."

{fin:Eero|Jess} brings a blanket and a cup of water and asks, gently, if you would like to sit inside. You stay on the bench a while longer, under the stars, having learned the most important rule of all in the most memorable way.

THE END. You found The Bench Outside ending. If you ever feel unwell in a sauna, get out, sit down, cool off and drink water. Next time, leave while it still feels good.
-> END
