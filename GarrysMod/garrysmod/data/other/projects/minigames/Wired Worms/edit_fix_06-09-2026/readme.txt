#-=-=-=-=-=-=-=--=--=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=#
#           /""\    Welcome to                             #
#          (()())   BULLS WIRED WORMS (fixed by team2fed)  #
#        () \  / () readme file                            #
#           \__/                                           #
#-=-=-=-=-=-=-=--=--=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=#

in this readme file:
	1. how to install the addons
	2. how to setup worm data
	3. how to setup your worm team
	4. how to setup a round
	5. controls
	6. extra tools / things included

------------------------------------------------------------
1. how to install the addons

   1a. Expression 2 chips
       - go into the "expression2" folder
       - copy the contents of the "worms" folder into:
           garrysmod/data/expression2/worms/
         (if the worms folder does not exist, create it)

   1b. Saved dupes (Adv Duplicator 2)
       - go into the "advdupe2" folder
       - copy the contents of the "wired worms fix" folder
         into your adv duplicator 2 save folder, for example:
           garrysmod/data/advdupe2/
         (the exact folder depends on the adv duplicator 2
         addon you use)

   1c. Required addons on the server/client:
       - Wiremod
       - Adv Duplicator 2

------------------------------------------------------------
2. how to setup worm data

   the worm data file contains all worm models, names and
   weapons used by the game. create it once before playing.

   Option A - with saved dupe:
       - open the adv duplicator 2 tool
       - browse to "wired worms fix" and paste
         "create data"
       - after 5 sec chip is selfDestruct, it's mean for it successfully writed data  

   Option B - manually:
       - spawn the E2 called "worms data export"
         (wormsdatacreator.txt)
       - it will write "wormsdata.txt" into
         garrysmod/data/expression2/
       - it self-destructs after a few seconds(it's mean for it successfully writed data )

   you only need to do this once per server. every client
   chip reads this file when it spawns.

------------------------------------------------------------
3. how to setup your worm team

   each worm is a player-controlled ship made of body parts
   (hitboxes) with a client E2 chip on it. you can build your
   own worm, or paste the "wired_worms_12_client" saved dupe
   to get a working example.

   the client chip has these inputs:
       HB1 HB2 HB3 HB4  - entity: the worm body hitboxes
                          (head, breast, tail, hands...)
       AdvPod / Cam     - wirelink: the player seat / camera.
                          wire an adv pod or camera wirelink
                          so the driver can control the worm.
       KeyBoard         - number/keyboard: weapon selection
       Numpad           - number/numpad: weapon selection
                          (you only need one of the two)
       GPS              - vector: gps position (optional)

   wiring:
       - weld all worm body parts together, with the head
         hitbox as the main building point (HB1)
       - give the worm thrusters / gyroscopes and a fly-by-
         wire controller, then wire the client chip to it so
         it can move the worm
       - spawn the client E2 on the worm and wire the
         hitboxes to HB1..HB4
       - wire the adv pod wirelink to "AdvPod" so the player
         controls the worm

   when a game starts the master chip sends the worm a
   spawn position. the worm automatically registers itself.

   IMPORTANT: the client E2 chip must be spawned AFTER the
   wormsdata.txt file exists (it reads it every 2 seconds)
   and the chip must be on the same signal group "Worms".

------------------------------------------------------------
4. how to setup a round

   spawn the master chip (worms_v12_master.txt) or paste the
   "wired_worms_12_master" saved dupe.

   the master chip has these inputs:
       NewGame      - button: register all spawned teams and
                      start a new game (spawn all worms)
       NewRound     - button: start a new round. press it
                      while a round is running to end that
                      round and start a new one.
       RoundTime    - number: round length in seconds
                      (default 30)
       RoundDelay   - number: delay before a round starts
                      in seconds (default 5)
       AutoRound    - toggle: automatically start a new round
                      when the previous round ends
       DisableSW    - toggle: disable super weapons from the
                      random ammo crates

   wiring:
       - wire a button to "NewGame" and press it once to
         register all teams (the master finds every client
         chip in the signal group)
       - set "RoundTime" with a constant or a numpad
       - set "RoundDelay" with a constant or a numpad
       - toggle "AutoRound" on for continuous play
       - press "NewRound" to start the first round

   message display:
       - spawn the messenger chip
         (wired_worms_v12_messenger.txt) somewhere. it shows
         all game messages (team found, round start/end,
         hits...) in your chat. wire 1  or a button  to its
         "Active" input to enable it.

------------------------------------------------------------
5. controls

   driving the worm is done from the adv pod.
   - mouse : aim / steer the head + weapon
   - mouse1: charge and fire the selected weapon
   - 1 - 8 : select a weapon group
     (keys 1-4 = rockets, incarnations, explosives, guns...)
   - M1 + holding mouse1 charges the shot, letting go fires

   weapon groups on the numpad / keyboard:
       1: Rockets          5: Grenades
       2: Mines            6: Bows / sling
       3: Explosives       7: Close combat
       4: Guns             8: the "special" weapons
   (exact layout depends on the loaded wormsdata.txt)

------------------------------------------------------------
6. extra tools / things included

   the pack also contains some helper gadgets:
       - worms jumppad       (worms jumppad.txt)
       - worms teleporter    (worms teleporter.txt)
       - Exploding Barrel    (Exploding Barrel.txt)
       - LandMine            (LandMine.txt)

   and three example maps (load from advdupe2 -> "maps"):
       - ww_eday
       - ww_mountaintop
       - ww_ramps

   saved dupes included:
       - create data             = writes worm data
       - wired_worms_12_master   = the round master
       - wired_worms_12_client   = example worm
       - wired_worms_12_jumppad  = example jumppad
       - wired_worms_12_addonpack = everything in one lot

   enjoy!