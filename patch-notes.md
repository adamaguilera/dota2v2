# DOTA2v2 Patch Notes
v3.2: roshan, new heroes and bug fixes
- roshan is back on 3v3 and 4v4 maps, respawns every 4-6 minutes
- roshan now drops his banner from the 2nd kill and refresher shard on every kill from the 3rd
- roshan armor 20 -> 30
- roshan now roars at the team that killed him last
- added largo and bex
- neutral items updated to the current dota version
- new loading screen
- shops updated to the current dota version
- pog bkb works again, default bkb removed
- bkb recipe 500g -> 150g (3050g total)
- tome of knowledge is buyable again at 4 minutes
- first buyback is always ready, after that the cooldown is 5m and doubles each time
- deficit team buyback cooldown starts at 1m and doubles each time
- deficit gold and xp bonuses now stack for each missing player
- deficit gold bonus when solo 40% -> 80%
- bigger team shares less gold in uneven games: 60% -> 45% with 3 players, 35% with 4 (not in 3v4)
- denied creeps no longer give shared gold
- neutral bonus xp now scales with the creep, big camps give more and small camps give less
- fixed river runes stacking up when nobody takes them
- can no longer teleport into areas you get stuck in (high ground is still fair game)
- blocked off stuck spots around the edge of all maps
- can no longer see enemy items until you have seen the hero, then only what they last had
- fixed gg votes counting players who left
- fixed errors when a player disconnects
- removed shrines and unfinished items

## Future ideas
- Data logging
    - Track damage values and recreate post game summary
- 1v1 map
- chickenhandler detection
- force all random mode
- cheap aoe damage item for creeps
- 3v3 ALL RANDOM map
- pog basic gear
- travel boots changes

## Previous Patches
v3.1: 7.38 update
- fixed crash on loading
- increase pog creep gold multiplier from 1.25 -> 1.4
- decrease pog exp multiplier from 1.85 -> 1.4
- increased strategy time from 0 to 20 seconds to make facets selectable
- added kez and ringmaster

v3.0: 7.34 update
- fixed issues from crashing
- removed rosh and shrines from 3v3 and 4v4 maps

v2.3.3: muerta
- added muerta to each game pick screen
- decrease creep gold multiplier 1.30 -> 1.25
- decrease neutral gold multiplier 1.46 -> 1.40

v2.3.2: patch
- fix gg actually, now only works in global chat
- creeps dont immediately upgrade to megas (a single racks will set them to upgraded now)
- increased scaling of upgraded and megas 
- upgraded additional damage per min -> 1
- upgraded additional health per min -> 8
- megas additional damage per min -> 3
- megas additional health per min -> 30
- shared gold decreased 66 -> 60
- missed gold increased from 20 -> 25
- runes spawn every 2 minutes per chickenhandlers suggestion

v2.3.1: fix gg
- fix gg

v2.3: bkb rework
- bkb now crafted with
- cloak, sange and recipe total cost 3050g
- bkb recipe now 500g
- bkb grants 25% magic resistance, 20 strength, 20% status resistance and 35% hp regen / lifesteal amp
- bkb active now strong dispels and doubles item passives
- bkb can still be cast while disabled
- fixed bug where pog deficit not given if dead while teammate disconnects

v2.2.2: bkb revert
- bkb strength 18 -> 10
- bkb magic resistance active 40% -> 35%

v2.2.1: bkb and gamerule changes
- bkb cooldown reduced to 60s
- bkb can now be cast while stunned
- bkb magic resistance increased 30% -> 40%
- bkb recipe cost reduced from 1400 -> 1250 (3850 total)
- bkb gives strength 18, damage 24
- bkb active now doubles stats
- tp scroll cost 25g -> 35g
- gg'ing modifier now shows when dead
- observer ward cast range 400 -> 350
- increased hero ban by 10 (before pick phase)
- decreased max live ban count by 6
- randoming gives you 200 extra gold
- neutral creeps base experience 18 -> 13
- neutral creep gold multiplier 1.5 -> 1.46
- hero select penalty -2g/s -> -50g/s *icon still shows -2g
- hero select penalty time 5s -> 10s
- pog regen effects now stack and refresh duration
- neutral rune drop chance 20% -> 18%

v2.1: item rework and gg improvements 
- bkb rework:
- bkb still gives 10 strength 24 damage
- recipe changed from 2450 -> 1400
- bkb full cost now 4000
- bkb active applies basic display
- bkb active gives 50% status resistance and 30% magic resistance
- bkb duration 10/9/8/7s
- bkb also makes you quite large
- ward rework:
- observer wards restock 300s -> 140s
- observer wards duration 4m -> 3m
- observer cast range 500 -> 400
- fixed observer / sentry wards tooltip
- sentry stock time from 120s -> 80s
- sentry cost 25g -> 10g
- sentry wards start stocked with 1
- sentry ward max stock 10 -> 6
- sentry ward cast range 500 -> 600
- sentry ward duration 5m -> 3m
- other minor changes:
- tp scroll cost 60g -> 25g
- tp scroll cd 40s -> 45s
- tp scroll max distance from building reduced 800 -> 500
- gg'ing will add a modifier so you can see if you are a quitter

v2.0: GG out nerds
- if all members in a team type gg in all chat, they will concede
- bkb more viable, recipe cost 1450 -> 2450
- primal beast not always added to pick screen

v1.4.1: bug fix
- fixed bug where debug settings was enabled

v1.4: primal beast update
- Added primal beast, the hero will always appear in select screen
- changed AA name back to AA
- changed observer ward stock time from 150s -> 300s
- observer max stock 4 -> 2
- sentry stock time from 70s -> 120s
- midas no longer shares gold
- pog creep health scaling decreased from 24 -> 20
- pog 4v4 health scaling decreased from 18 -> 15
- pog run heal base increased from 40 -> 50
- increase neutral creep gold multiplier from 1.32 -> 1.5
- increased neutral creep xp multiplier from 15 -> 18
- increased neutral creep xp scaling from 1 -> 2

v1.3.7: bottle / deficit changes
- increased max bottle charges back to 3
- added 2 additional random bans over time
- fixed issue with player disconnect not causing modifier to show up
- increased deficit creep damage scaling from 1.45 to 1.5
- increased deficit creep health scaling from 20 to 22 
- decreased respawn timer for deficit team by 70%
- deficit gold multiplier reduced from 1.5 to 1.4 (addon description was inaccurate lul)
- deficit experience multiplier increased from 1.5 to 1.8

v1.3.6: bug fixes, tome changes
- fixed neutral items past tier 1 not spawning
- tome of knowledge base XP increased from 400 to 600
- tome of knowledge now buyable at 4 minutes (previously 2m)

v1.3.5: bug fixes, ward nerfs and skylighter nerfs
- fixed map minimap render on 2v2 map
- after ban stage, a random hero choice is periodically banned to help those struggling choose :)
- observer wards initial stock from 2 to 1
- observer wards restock time from 135 to 150
- observer wards duration reduced from 360 to 240
- sentry wards cost reduced from 50 to 25
- sentry wards initial stock set to 0
- sentry ward duration reduced from 420 to 300
- tome of knowledge cost reduced from 200 to 150
- reduced cost of TP scroll from 100 to 60
- increased cost of bots recipe from 1500 to 2000
- bottle now has 2 MAX charges

v1.3.4: bug fix
- added 30s delay to players disconnect

v1.3.3: xp changes, player deficit and QOL changes
- Increased creep XP multiplier to 1.85
- Increased outpost XP to 600XP
- Decreased neutral gold multiplier to 1.32
- Player deficit (less players than other team) now works on player disconnect
- Player deficit multipliers now dependent on amount of players less team has than other team
- Player deficit now has a modifier to show players they are getting a buff
- Shrine initial CD now 120s done
- Increased roshan bounty to 1000 - 2000
- Increased roshan XP from 800 -> 1000
- Decreased roshan respawn range from 240s -> 360s to 220s -> 320s
- Shared gold nerfed 80% -> 66%
- Missed gold buffed 12% -> 20%
- Respawn reduction from 65% -> 72%
- Glyph CD now 200s
- Runes spawn every 3 minutes instead of 2
- POG Runes no longer player global sound
- Witless shacko now a tier 4 (previously tier 3)
- Tier 4's now spawn at 16 minutes
- Tier 5's now spawn at 22 minutes

v1.3.2: xp / gold / outpost changes
- Decreased hero kill multiplier to 1.15
- Decreased creep gold multiplier to 1.32
- Decreased creep XP multiplier to 1.80
- Neutral creep XP multiplier now 2.25
- Outposts are invulnerable for first 5 minutes
- Outposts now grant 500XP every 5 minutes
- Decreased cooldown on TP scroll to 50s
- Decreased travel boots recipe to 1500
- Increased shrine cooldown to 180s
- Increased passive XP (40XP for each level behind max every 30s)
- Increased Roshan bounty to 800 - 1500 (before multiplier)
- Increased Roshan XP to 800 (before multiplier)
- Added more ward spots
- Added new path to top lane jungle for both teams
- Reduce respawn timer now 65% (previously 82%)
- Reduced max respawn timer to 60
- Glyph cd now 240s

## Previous Patches
v1.3.1: map bug
- fixed shrine bug

v1.3: general improvements
- gameplay improvements
    - Increased XP multiplier to 2.05
    - Added passive XP to players with lower level than highest level player (30XP every 15s)
    - Each outpost now grant 250 XP at the end of every minute
- map improvements (3v3 / 4v4)
    - Moved shrine next to first tower
    - Fixed creeps not aggroing ancient
    - Fixed shrines not being targetable after destroying tower
    - Improved player exclusion zone
    - Roshan respawn now 4 minutes - 6 minutes
    - added trees to midlane
- neutral items
    - removed phoenix ash, mango tree and gem neutral item (while they are bugged)
    - decreased max tier 1 neutral items to 2
- Fixes to tome
    - Initial restock delay to 4 minutes
    - Restocks every 2 minutes 
    - Reduced base XP to 400
    - Increase additional XP per tome use to 300
    - Price increased to 200
- Increased penalty time to 5s before random


v1.21: github
- Added code to github

v1.2: roshan / shop fix
- fixed roshan aggroing forever, will act normally
- fixed secret shop
- removed rune attacks (for now ?)
- moved first tower closer to mid lane

v1.1: mapfix

v1.0: Major release 3v3 jungle map
- New 3v3 map with the following features:
    - Roshan, outposts and a shrine
    - added player restricted areas to stop cliff camping on edge of map
    - honestly too many I can think the map is just better
- 4v4 will now use jungle map
- made changes to runes so they only last 30 seconds

v0.8: comestic map change
- Increased size of map to improve look of edge paning

v0.7: 4v4 scaling changes
- Removed 4v4 gold scaling
- Decreased shared gold percent
- Decreased missed gold percent
- Decreased 4v4 xp scaling

v0.6: neutral buff, shared missed gold
- Increased neutral and lane gold
- Increase neutral experience by 15 with minor scaling based on gametime 
- Rune armor increased to 5, magic res decreased to 80% and health decreased to 80
- Added shared missed gold from missed last hits at 25% bounty

v0.5: quick scaling fix
- Slightly decreased damage scaling on creeps in 4v4
- Decreased team deficit damage
- Siege now spawns at 8 minutes
- Minor tweeks to neutrals
- Increased shared gold to 82%

v0.4: Bug fix
- Fixed 4v4 damage scaling bug
- Fixed mana regen on rune
- Regen rune now gives 40+4.2% hp and 24+3.2% mana
- Decrease lane rune spawn to 10%
- Increased jungle rune spawn to 20%
- Increased 4v4 gold/xp scaling

v0.3: Neutral items 
- Neutral items are now better aligned with 
game mechanics 
- Every 5 minutes the next tier is droppable 
- Droprates are 20%, 15%, 12%, 8%, 5% for 
the five items in each tier 
- Neutral items include previously removed 
ones so be sure to check at the start of the 
game which you can find!
- Decreased max penalty time to 10s

v0.2: Rune changes
- Changed mechanics of regen rune from last hits
- Regen runes from last hits will now have 100 health
100% magic resistance, 4 armor and the unit that destroys this
now receives the buff instead of automatically getting it
from a last hit
- Increased odds of rune drop to 18% in jungle
(12% in lane)
- Buffed base hp regen from rune to 34
- Dramatically decreased volume of regen rune, it was loud...
- Adjusted shard stock to account for pregame timer

v0.1 - shard / siege
- Made shard stock at 7 min 
- Added siege creeps spawns at 10 min 
- Made creep scaling linear (previously percent based) 
- Increased creep damage scaling 
- Decreased creep health scaling 
- Buffed regen rune mana heal base to 12 
- Changed bounty rune calculations (number inaccurate in chat though) 
- Fixed bug where double damage rune didn't spawn 
- Removed shield blaster (lol) 