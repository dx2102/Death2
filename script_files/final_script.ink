// TAG LIST:
// pause: stop until prompted to.
// battle: start the soul capture minigame when this dialogue closes.
// IDEAS: 
// can the patient talk to the player during minigame? 
VAR speaker = "Someone"
VAR start_abigail = false
VAR start_sherry = false
VAR start_keith = false
VAR start_david = false
VAR start_twins = false
VAR complete_abigail = false
VAR complete_sherry = false
VAR complete_keith = false
VAR complete_david = false
VAR complete_twins = false
VAR diary_henry = false
VAR diary_abigail = false
VAR diary_sherry = false
VAR diary_keith = false
VAR diary_david = false
VAR diary_twins = false
VAR battle_difficulty = 3


-> home 
=== home ===
{ complete_abigail && complete_keith && complete_sherry && complete_david && complete_twins:
    -> END
- else:
    -> next_patient
}
-> DONE

// DIARIES: the game plays these on their own when the diary on the desk is read,
// so a diary can be read at any time without moving the patient's conversation.
=== abigail_diary ===
    ~ speaker = "Abigail's Notes"
    "Push through the pain."
    "One more revision."
    "I can rest after the submission."
    "Don't fall behind."
    "I have worked too hard to stop now."
    # pause
    -> DONE

=== sherry_diary ===
    ~ speaker = "Sherry's Bible"
    A handwritten note tucked between the pages:
    "I have fought a good fight,
    I have finished my course,
    I have kept the faith."
    "The Lord has carried me through every hardship.
    I pray that when my time comes,
    I will be ready to meet Him."
    # pause
    -> DONE

=== david_diary ===
    ~ speaker = "Get Well Soon Card"
    "We love you, Daddy!"
    "Come home soon!"
    "We miss you!"
    [A child's drawing of a happy family]
    "Come home to me soon, my love."
    [A heart outlined in glittering pink]
    Love,
    Julie, and the kiddies.
    # pause
    -> DONE

=== keith_diary ===
    ~ speaker = "Keith's Diary"
    "Finally an escape from everything.
    I don't have to worry anymore.
    Nothing really matters.
    I don't know what I'm supposed to be doing.
    Everyone says things will get better.
    But what if they don't?
    I just want everything to stop."
    # pause
    -> DONE

=== twins_diary ===
    ~ speaker = "Luca's Diary"
    "Matteo does everything for me.
    He always looks after me.
    I wish I could do something for him for once.
    I hate that he has to worry about me.
    I feel like I'm holding him back."
    ~ speaker = "Matteo's Diary"
    "Luca has always needed me.
    I promised I would protect him.
    I don't care what happens to me.
    I just want him to have a chance to live.
    If I could take his place, I would."
    # pause
    -> DONE

=== next_patient ===
{ 
    - start_abigail && not complete_abigail:
        -> abigail
    - start_keith && not complete_keith: 
        -> keith
    - start_sherry && not complete_sherry:
        -> sherry
    - start_david && not complete_david:
        -> david
    - start_twins && not complete_twins:
        -> twins
}


=== abigail ===
    ~ battle_difficulty = 3
    ~ speaker = "Abigail"

    * "It is time."
        "Time?"
        "But I can't!"
        "I haven't finished my dissertation."
        -> abigail_intro

    = abigail_intro
        { diary_abigail:
            * "I've read your notes, it's quite impressive."
                ~ battle_difficulty = 2
                -> abigail_dissertation
        }
        * "You're worried about work on your deathbed?"
            -> abigail_work
        * "Death doesn't wait for life to feel fulfilled."
            -> abigail_life
        -> DONE

    = abigail_dissertation
        ~ speaker = "Abigail"
        "Isn't it?"
        "I just know I'm close to something big."
        "Just give me a chance to prove it!"
        "Just a little more time."
        "At least let me publish-"
        * "Big things take far longer than a single human's lifespan."
            ~ speaker = "Death"
            "Just because you don't see results immediately,"
            "Doesn't mean the work you've put in up until now is in vain."
            "It is just time to pass it on to someone else."
            ~ speaker = "Abigail"
            "Someone else..."
            "This really is the end, isn't it?"
            -> abigail_fight
        * "Death is inevitable."
            ~ speaker = "Death"
            "It comes sooner or later."
            "And there will always be goals left unaccomplished."
            ~ speaker = "Abigail"
            "But I haven't done enough."
            "There's still so much I wanted to do."
            -> abigail_fight

    = abigail_end
        * "Walk into the afterlife with your chin up."
            -> abigail_fight
        * "Yes, all things come to an end."
            -> abigail_fight

    = abigail_work
        ~ speaker = "Abigail"
        "Of course I am!"
        "I spent my whole life working for this."
        "I can't die without actually seeing it through!"
        "What would my life have meant then?"
        * "You don't need accolades for life to be meaningful."
            ~ speaker = "Death"
            "As I see it, your work has advanced your field, done or not."
            "I guess that itself is an accolade."
            ~ speaker = "Abigail"
            "That gives me some peace..."
            -> abigail_fight
        * "You're right."
            ~ battle_difficulty = 4
            ~ speaker = "Death"
            "Either way, your life must come to an end."
            "Time to go."
            -> abigail_fight

    = abigail_life
        ~ speaker = "Abigail"
        "It's just that..."
        "All my life, I've worked so hard."
        "There's so much I missed out on."
        "And so much I'll never get to experience."
        * "You can experience it in your next life."
            ~ speaker = "Death"
            "Time to go."
            -> abigail_fight
        * "That doesn't mean it was in vain."
            ~ speaker = "Death"
            "You loved your work, didn't you?"
            "You shouldn't regret spending your time on something you love."
            ~ speaker = "Abigail"
            "I guess..."
            -> abigail_fight

    = abigail_fight
        ~ speaker = "Abigail"
        "..." # battle
        ~ complete_abigail = true
        -> home


=== sherry ===
    ~ battle_difficulty = 4
    ~ speaker = "Sherry"

    * "It is time."
        "Ahhh..."
        "My Lord, my God..."
        "The Father, The Son, and The Holy Spirit..."
        "I wondered when this day would come."
        "Have you come to-"
        "Wait..."
        "The way you are dressed..."
        "...And that ferocious weapon!"
        "You...must be Satan."
        "God cannot look like this!"
        -> sherry_intro

    = sherry_intro
        { diary_sherry:
            * "The Lord may take many forms..."
                -> sherry_faith
        }
        * "Yes, I'm Satan."
            -> sherry_fail
        * "You cannot see my face..."
            -> sherry_direct

    = sherry_fail
        ~ speaker = "Sherry"
        "That is absolutely sacrilegious."
        "Only a demon of Satan would conflate God and the Devil."
        ~ battle_difficulty = 5
        -> sherry_battle

    = sherry_faith
        ~ speaker = "Sherry"
        "You saw my Bible?"
        "Those words have brought me comfort for many years."
        "My faith has carried me through so much."
        "I have prayed for strength, and I have received it."
        "I only hope that I have been worthy."
        "Exodus 33:20... What the Lord said to Moses before he led the people to Israel"
        "I understand that it is you my Lord,"
        "and that I was wrong to doubt you."
        "I suppose it is finally time to rest."
        ~ battle_difficulty = 1
        -> sherry_fight

    = sherry_direct
        ~ speaker = "Sherry"
        "So it is true."
        "I had hoped I would have a little more time."
        "But the Lord's timing is not our own."
        "I must trust in His plan."
        ~ battle_difficulty = 2
        -> sherry_fight

    = sherry_fight
        ~ speaker = "Sherry"
        "Very well."
        "I am ready."
        -> sherry_battle

    = sherry_battle
        "May the Lord be with me." # battle
        ~ complete_sherry = true
        -> home


=== keith ===
    ~ battle_difficulty = 1
    ~ speaker = "Keith"

    * "It is time."
        "..."
        "Yea, sure."
        "I'm fine with this."
        "You're Death, right?"
        "Okay, perfect. Can we just get this over with?"
        -> keith_intro

=== keith_intro ===
    { diary_keith:
        "You read my diary?"
        "Well, now you know."
        "There's not really much else to say."
    }
    * "Life does have meaning."
        -> keith_meaning
    * "Perhaps life has no meaning. In the end, death is inevitable."
        -> keith_inevitable
    * "Think about what your absence would mean to them."
        -> keith_people

    = keith_meaning
        ~ speaker = "Keith"
        "Keep trying?"
        "I've been trying."
        "Everyone keeps telling me that things will get better."
        "But nobody tells me how."
        "What am I supposed to do when I can't find a reason to keep going?"
        -> keith_decision

    = keith_inevitable
        ~ speaker = "Keith"
        "Exactly."
        "Everything ends eventually."
        "So why does any of it matter?"
        "I don't understand why everyone makes such a big deal about it."
        "It's not like anything lasts forever."
        -> keith_decision

    = keith_people
        ~ speaker = "Keith"
        "You think I haven't thought about that?"
        "I know people care."
        "That's part of the problem."
        "I don't want to be a burden."
        "I don't want everyone worrying about me."
        "I just want things to be quiet."
        -> keith_decision

    = keith_decision
        ~ speaker = "Keith"
        "So..."
        "Are you going to take me?"
        * "I will reap your soul."
            -> keith_reap
        * "I cannot reap you. You need medical attention, not death."
            -> keith_spare

    = keith_reap
        ~ speaker = "Keith"
        "..."
        "I suppose that's what I asked for." # battle
        Collection Complete.
        ~ complete_keith = true
        -> home

    = keith_spare
        ~ speaker = "Keith"
        "What?"
        "You're... refusing?"
        "You think there's something that can be done?"
        "I don't know if I believe you."
        "But..."
        "I guess I don't really know what happens next."
        ~ complete_keith = true
        -> home


=== david ===
    ~ battle_difficulty = 2
    ~ speaker = "David"

    * "It is time."
        "Ugh... wah?"
        "Who're youse?"
        "What's going on?"
        ~ speaker = "Death"
        "You're in a hospital, David."
        "You were in an accident."
        -> david_intro

    = david_intro
        ~ speaker = "David"
        "An accident...?"
        "Oh, ugh..."
        "Julie...I need to tell Julie..."
        { diary_david:
            "What's that?"
            "..."
            "A card?"
            "From my kids?"
            "...From Julie?"
            "Oh..."
            "They made this for me?"
            -> david_care
        }
        -> david_next

    = david_care
        * "If you cared so much about your family, why weren't you more careful?"
            -> david_question
        * "You left your family behind because you couldn't be bothered to pay attention!"
            -> david_reprimand

    = david_next
        * "Julie? Is that your spouse?"
            "Yes..."
            "The most beautiful woman I've ever laid eyes on..."
            "We finally made a life for ourselves."
            "I need to let her know..."
            -> david_acceptance
        * "You won't be telling anyone anything."
            ~ speaker = "Death"
            "Your time has come."
            "And you will depart without goodbyes."
            -> david_acceptance

    = david_question
        ~ speaker = "David"
        "I..."
        "I do care about them."
        "They're everything to me."
        "I didn't mean for any of this to happen."
        "I was just having a drink."
        "I thought I was fine to drive."
        "God..."
        "What have I done?"
        ~ battle_difficulty = 2
        -> david_fight

    = david_reprimand
        ~ speaker = "David"
        "Hey! Watch it!"
        "I made a mistake, alright?"
        "I wasn't thinking."
        "I didn't think anything would happen."
        "I thought I'd make it home."
        "My kids..."
        "I need to see my kids."
        "Oh Julie..."
        "I'm so sorry for leaving you..."
        ~ battle_difficulty = 4
        -> david_fight

    = david_acceptance
        ~ speaker = "David"
        "So that's it?"
        "My family just has to move on?"
        "My kids are still so young."
        "They don't even know what's happened."
        "I wanted to watch them grow up."
        "Julie will have to raise them all on her own?"
        "No, I can't do that to her!"
        "I wanted to be a good husband..."
        "I wanted to grow old with her."
        "I don't know how they're supposed to do that without me."
        ~ battle_difficulty = 1
        -> david_fight

    = david_fight
        ~ speaker = "David"
        "I..."
        "I don't want to go." # battle
        Collection Complete.
        ~ complete_david = true
        -> home


=== twins ===
    ~ battle_difficulty = 3
    
    * "It is time." 
    ~ speaker = "Luca"
    - "..."
    - "........"
    - "............."
    ~ speaker = "Matteo"
    - "Hello? Who're you?"
    * The one that will pass this one on to the next world.
        -> pass_on
    * You shouldn't concern yourself with me.
        -> shouldnt
   
    
    = pass_on
        - "Pass on?"
        - "..."
        - "Are you saying that he will die tonight?"
        * Yes.
            -> confirmation
        * It is inevitable.
            -> confirmation
        
    = confirmation
        "No!"
        "Who says he has to?"
        "Luca doesn't deserve this."
        "He's already done so much for me."
        "Ever since we were babies he's offered himself to me..."
        * How he's lived is quite irrelevant to me.
            -> cold
        * I see. 
            -> medium
        * A generous soul? A pity.
            -> warm
        
    = cold
        "But it matters to me!"
        * A human cannot interfere with my job.
            -> fight
    = medium
        "..."
        "I'm really sorry Luca."
        "I'm sorry that I couldn't do anything."
        -> fight
    = warm
        "Yes..."
        "We were hiding in the closet."
        "Just waiting... for it to be finally over."
        "It was loud."
        "And there were so many screams." 
        "I...I couldn't breathe."
        "I was really scared, so he hugged me."
        "Ever since we were babies, Luca's hugs are the only thing that really comforts me."
        "They're big and warm, even though we are the same size."
        "When he hugs me, everything else slips away from my mind."
        "It's like we become our own cocoon."
        "Where we cannot see or hear anything besides me and Luca."
        "I almost didn't notice when Mommy became quiet."
        "Haha..."
        "I didn't know how badly he was hurt until the nurses told me."
        "...I pleaded with the doctors to share a room with him."
        "Because I didn't want to leave his side."
        "..."
        "I think I know who you are."
        "You're Death, right?"
        "Ms. Robinson told us how some places in history had a personification of Death that brings them to the afterlife."
        "So are you here to take Luca?"
        "..."
        "I can't do anything without Luca."
        "He saved me."
        "And I kinda owe it to him."
        
        "...Can you take me instead?"
        * Yes.
            -> matteo
        * No.
            -> beg
         
    = matteo
        ~ battle_difficulty = 1
        "Really?"
        "Thanks."
        "I hope he won't be mad at me for this."
        -> fight
    = beg
        "Please?"
        * I really can't. I'm sorry. It's not up to me.
            -> luca
        * Well, maybe I can make something work.
            -> matteo
    
    = luca
        "Ah..."
        "Okay."
        "...Goodbye Luca."
        -> fight
        
        
    = shouldnt
        "Actually I should, why are you talking to Luca?"
        "Don't bother him. He's tired."
        "He just needs to sleep."
        "...He's already done a lot for me tonight."
        * He will be sleeping forever.
            -> forever
        * A generous soul? A pity.
            -> warm
        

    = forever
        ~battle_difficulty = 5
        "Forever?"
        "But that doesn't make sense because everyone will wake up..."
        "..........eventually."
        "..."
        "Are you going to take my brother away?"
        "That's not fair."
        "You can't...just do that! To my brother!"
        "He doesn't deserve that." 
        "He's so nice and funny."
        "I love his hugs."
        "And how he gives me the bigger half of the cookie."
        "He's not that hurt, so you can wait."
        "..."
        "Oh, you're not waiting."
        "...Please don't do this."
        "I love my brother a lot."
        "I shouldn't have told him that I hated him yesterday."
        "I can't tell him that I'll miss him."
        "Please..."
        "LUCA PLEASE DON'T LEAVE ME...!"
        -> fight
        
    
    = fight
        "..." # battle
        Collection Complete.
        ~ complete_twins = true
        -> home



-> END
