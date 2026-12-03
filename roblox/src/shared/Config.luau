--[[
	Config - numbers and names shared by the server and every player.
	Asset ids (pictures, sounds) are filled in once Brent uploads them to
	Roblox; until then the game uses Roblox materials and no custom sounds.
]]

local Config = {}

Config.TILE = 8 -- studs per map tile
Config.WALL_H = 14 -- room height
Config.GRACE = 20 -- seconds before the host comes out (Giggly)
Config.GRACE_SPOOKY = 12

Config.WALK = 12
-- framed posters on the inside walls (art/posters/game/<building>-1/-2.png,
-- uploaded as images)
Config.POSTERS = {
	perFloor = 4,
	-- ids checked on Roblox's API, 9 Oct
	party = { 111553083684562, 119424732995004 }, gummy = { 115568376298735, 82815502789449 },
	hospital = { 72475844112277, 79143848642024 }, school = { 100386883839957, 72873164572941 },
	carnival = { 70766362873938, 107865265809184 }, aquarium = { 133479300783870, 83278498617999 },
}
-- the Lobby's tile pictures (uploaded images; 0 = the emoji until then)
Config.UI_ICONS = { -- art/ui-icons/*.png (ids checked on Roblox's API, 9 Oct)
	quick = 130312324808720, solo = 111604455080937, party = 132394341105577, characters = 91602978926313,
	shop = 121270726908728, quests = 124036731444475, plushies = 83371177246486, invite = 135623826629543,
	join = 93585865196369, emote = 138133123294708, photo = 107867066033525, help = 75310601818446,
	-- the second set (art/ui-icons, ids checked on Roblox's API 10 Oct): the game's buttons, the skills, the emotes
	run = 123414688985710, say = 127157120335346, clue = 83915461496640, change = 73228299415374,
	look = 119689028196381, map = 74497490089362,
	["skill-tinker"] = 125253090151263, ["skill-shadow"] = 122833619672235, ["skill-brainy"] = 88694764071896,
	["skill-muscle"] = 111012437636051, ["skill-glow"] = 79995490435238, ["skill-patch"] = 124927699659337,
	["skill-echo"] = 104667451078873, ["skill-bramble"] = 111735284994326,
	-- 4 Nov: the new characters' (checked on Roblox: images, Brent's uploads)
	["skill-nutmeg"] = 130558478857131, ["skill-cloud"] = 121339475435162, ["skill-clone"] = 73709798548335,
	["skill-harmony"] = 85934320538971, ["skill-elfy"] = 83245423049053, ["skill-holly"] = 123270261720358,
	["emote-wave"] = 91108624177477, ["emote-point"] = 119927036397486, ["emote-cheer"] = 87893385946810,
	["emote-laugh"] = 100088092280645, ["emote-dance1"] = 102728279626825, ["emote-dance2"] = 133487841239662,
	["emote-dance3"] = 106045742443407, ["emote-stop"] = 129902482804856,
}
-- the clean look for menus (Brent's yes to art/ui-mockups/menus-v2.png):
-- text stays a normal size instead of growing to fill its box
Config.UI_TEXT = { title = 36, body = 26 }
-- trying a remade character in Studio only (STYLE_UPGRADE.md part B): the
-- plain character uses this model instead when it is in ServerStorage/Characters,
-- e.g. { Tinker = "TinkerToon" }. With TRY_MODEL_FOR_OWNER the owner also
-- plays it in the live game; other players never see it.
-- 10 Oct: every remade toon (TOON_WORKFLOW.md), by the model it replaces; one
-- that is not imported yet simply leaves the old model playing
-- 16 Oct: empty - the switch-over is done, every toon has its real name
Config.STUDIO_TRY_MODEL = {}
Config.TRY_MODEL_FOR_OWNER = true
-- Studio testing: play the plain characters whatever skin your save wears
-- (Brent's Patch kept coming up as the Halloween Nurse, 10 Oct)
Config.STUDIO_NO_SKINS = false -- 16 Oct: off to test the skins (true = Studio plays plain characters)
-- party map voting: the leader can Start once everyone has voted, or this
-- many seconds after the last player joined (10 Oct, Brent)
Config.VOTE_WINDOW = 30
-- models that get Brainy's spinning beanie propeller built on (Propeller.luau):
-- the toon model lost its thin one. After the switch-over (BrainyToon renamed
-- Brainy) this becomes { Brainy = true }. lift: up or down, in head widths.
-- (the old Brainy has none either - 10 Oct photo; Space Cadet Brainy gets his once switched over)
Config.PROPELLER = { Brainy = true, BrainyToon = true, BrainySpaceToon = true }
Config.PROPELLER_LIFT = 0
-- Glow's headband antenna, built from parts on these models (4 Nov, Brent:
-- Stable Fast 3D lost it) - each in its outfit's colors (shared/Propeller)
Config.ANTENNA = {
	Glow = { stem = Color3.fromRGB(110, 200, 70), ball = Color3.fromRGB(255, 232, 90), glow = true },
	GlowCandy = { stem = Color3.fromRGB(240, 120, 170), ball = Color3.fromRGB(255, 205, 225) },
	GlowHarvest = { stem = Color3.fromRGB(120, 72, 40), ball = Color3.fromRGB(250, 140, 40), glow = true },
}
-- crisp toon faces from the approved pictures (Faces.luau, tools/make_face.py):
-- id = the uploaded art/faces/<name>-face.png (0 = not uploaded yet). The
-- toon and the name it gets at its switch-over share the entry.
local echoFace = { id = 135489459825461, top = 0.1641, left = 0, size = 0.5363 } -- art/faces/echo-face.png
-- (only the toon names for now: "Echo" in Party House is still the OLD model
-- until the switch-over, and the face landed on its head - 10 Oct)
-- (10 Oct: off - a face laid ON the head is hidden by the imported head's
-- SurfaceAppearance; the sharp face now lives IN each model's texture,
-- tools/paint_toon.py face_corner. Kept for reference, unused.)
Config.FACES = {}
local _ = echoFace
-- if a face lands mirrored left-right or upside-down on the head, flip these
Config.FACE_FLIP_U = false
Config.FACE_FLIP_V = false
-- the look of each building: base light (ambient), a color tint, and for
-- everyone richer colors, a soft glow on lights and a light haze. A Spooky
-- game keeps `spooky` of the ambient light (darker). Tune freely.
local function rgb(r, g, b)
	return Color3.fromRGB(r, g, b)
end
Config.LOOK = {
	saturation = 0.15, contrast = 0.08, brightness = 0.02,
	bloom = { Intensity = 0.45, Size = 24, Threshold = 1.1 },
	haze = { Density = 0.2, Haze = 0.6 },
	spooky = 0.6,
	themes = {
		party = { ambient = rgb(92, 78, 104), outdoor = rgb(110, 95, 125), tint = rgb(255, 240, 225) },
		gummy = { ambient = rgb(105, 85, 110), outdoor = rgb(125, 100, 130), tint = rgb(255, 236, 246) },
		hospital = { ambient = rgb(80, 92, 90), outdoor = rgb(95, 110, 108), tint = rgb(236, 252, 245) },
		school = { ambient = rgb(95, 85, 80), outdoor = rgb(115, 102, 96), tint = rgb(255, 244, 226) },
		carnival = { ambient = rgb(100, 78, 88), outdoor = rgb(120, 92, 105), tint = rgb(255, 236, 222) },
		aquarium = { ambient = rgb(70, 90, 115), outdoor = rgb(85, 108, 135), tint = rgb(226, 240, 255) },
		xmas = { ambient = rgb(95, 90, 115), outdoor = rgb(120, 125, 150), tint = rgb(240, 246, 255) }, -- Candy Cane Lane
		claus = { ambient = rgb(100, 82, 88), outdoor = rgb(120, 125, 150), tint = rgb(255, 238, 225) }, -- Claus Manor (5 Nov)
	},
	lobby = { ambient = rgb(85, 76, 100), outdoor = rgb(125, 115, 145), tint = rgb(255, 242, 230) },
}
-- the 3D character previews: a model that still looks too small or too big
-- next to its plain character gets a size here (1.15 = 15% bigger)
Config.PREVIEW_SCALE = { ShadowGhost = 1.15 }
-- Roblox's own animation packs (free for any game; every id checked on
-- Roblox's public API 9 Oct). Each character and host walks, runs, idles,
-- jumps and climbs in its own style. Swap a name below to try another pack.
Config.ANIM = {
	packs = {
		ninja = { idle = 656117400, idle2 = 656118341, walk = 656121766, run = 656118852, jump = 656117878, fall = 656115606, climb = 656114359 },
		robot = { idle = 616088211, idle2 = 616089559, walk = 616095330, run = 616091570, jump = 616090535, fall = 616087089, climb = 616086039 },
		zombie = { idle = 616158929, idle2 = 616160636, walk = 616168032, run = 616163682, jump = 616161997, fall = 616157476, climb = 616156119 },
		superhero = { idle = 616111295, idle2 = 616113536, walk = 616122287, run = 616117076, jump = 616115533, fall = 616108001, climb = 616104706 },
		stylish = { idle = 616136790, idle2 = 616138447, walk = 616146177, run = 616140816, jump = 616139451, fall = 616134815, climb = 616133594 },
		toy = { idle = 782841498, idle2 = 782845736, walk = 782843345, run = 782842708, jump = 782847020, fall = 782846423, climb = 782843869 },
		bubbly = { idle = 910004836, idle2 = 910009958, walk = 910034870, run = 910025107, jump = 910016857, fall = 910001910, climb = 909997997 },
		cartoony = { idle = 742637544, idle2 = 742638445, walk = 742640026, run = 742638842, jump = 742637942, fall = 742637151, climb = 742636889 },
		mage = { idle = 707742142, idle2 = 707855907, walk = 707897309, run = 707861613, jump = 707853694, fall = 707829716, climb = 707826056 },
		elder = { idle = 845397899, idle2 = 845400520, walk = 845403856, run = 845386501, jump = 845398858, fall = 845396048, climb = 845392038 },
		werewolf = { idle = 1083195517, idle2 = 1083214717, walk = 1083178339, run = 1083216690, jump = 1083218792, fall = 1083189019, climb = 1083182000 },
		knight = { idle = 657595757, idle2 = 657568135, walk = 657552124, run = 657564596, jump = 658409194, fall = 657600338, climb = 658360781 },
		vampire = { idle = 1083445855, idle2 = 1083450166, walk = 1083473930, run = 1083462077, jump = 1083455352, fall = 1083443587, climb = 1083439238 },
		pirate = { idle = 750781874, idle2 = 750782770, walk = 750785693, run = 750783738, jump = 750782230, fall = 750780242, climb = 750779899 },
		astronaut = { idle = 891621366, idle2 = 891633237, walk = 891667138, run = 891636393, jump = 891627522, fall = 891617961, climb = 891609353 },
		levitation = { idle = 616006778, idle2 = 616008087, walk = 616013216, run = 616010382, jump = 616008936, fall = 616005863, climb = 616003713 },
	},
	-- the kids (their skins use the same pack unless listed under model)
	skill = { tinker = "robot", shadow = "ninja", brainy = "mage", muscle = "superhero", glow = "bubbly", patch = "cartoony", echo = "stylish", bramble = "toy", nutmeg = "bubbly", cloud = "levitation", holly = "cartoony", clone = "astronaut", harmony = "bubbly", elfy = "toy",
		juliette = "toy", gillian = "ninja", vivienne = "cartoony", charlotte = "bubbly" }, -- (21 Nov) the four girls
	model = { MuscleMummy = "zombie" }, -- (a "...Toon" test model walks like its character)
	-- models saved in a T-pose whose pack idle swings the arms behind the back
	-- (Echo, 9 Oct): they keep the pack's walk and run but stand in Roblox's
	-- plain idle
	plainIdle = { Echo = true, EchoStar = true },
	plain = { idle = 507766388, idle2 = 507766666 },
	-- a character or host (by skill id or host kind) whose pack run looks odd
	-- uses Roblox's plain run instead: the Ninja run holds the arms behind the
	-- back without moving them (Shadow, 9 Oct); the Mage run is like it
	-- (by skill id, or by model name for one skin. Halloween Patch had it on
	-- 16 Oct for the long arms of her squeezed rig; 2 Nov, re-imported 5x
	-- bigger, she bounced in it - back to Patch's cartoony run)
	plainRun = { shadow = true, brainy = true },
	run = 507767714, -- Roblox's plain R15 run
	-- the hosts (7 Nov, Brent: the werewolf run's wide lunge stretched Gummy
	-- Bear Man's toon legs into spikes at the knees - he walks like a zombie)
	host = { pumpkin = "zombie", gummy = "zombie", robot = "robot", caretaker = "elder", clownbear = "toy", anglerfish = "levitation", gobbler = "zombie", crumbles = "zombie", mrclaus = "zombie", mrsclaus = "elder" },
	-- hosts that play no body animation and glide (16 Oct: the Robot toon is a
	-- lamp on wheels - a walk animation tied it in knots)
	hostStill = { robot = true },
}
Config.CAGE_WALK = 5 -- a caged kid can shuffle round inside the cage (no jumping)
Config.RUN = 20
Config.STAMINA_DRAIN = 22 -- per second while running
Config.STAMINA_REGEN = 15 -- per second otherwise

Config.HOST = {
	patrol = 9, -- 17 Oct: 9 (was 8)
	search = 11, -- 17 Oct: 11 (was 10)
	hunt = { giggly = 12, spooky = 14 },
	sight = { giggly = 32, spooky = 40 },
	shadowSight = 14, -- how close it must be to see Shadow
	catch = 4.5,
	lostAfter = 5, -- seconds out of sight before it gives up (17 Oct: 5, was 4)
}

-- Difficulty: chosen before the host comes out. timer = seconds to escape
-- before the lights go out and the host goes into a frenzy. bonus multiplies
-- the escape reward.
Config.DIFFICULTY_ORDER = { "easy", "normal", "hard", "nightmare" }
-- 17 Oct (Brent: "it's becoming a bit easy"): every difficulty one notch
-- harder - less head start, less time, a faster host that sees a little
-- further and grabs from a little further, one clue fewer on Easy. Was:
-- easy 30/600/13/26/4/5, normal 20/480/14/32/4.5/3, hard 12/360/16/40/5/2,
-- nightmare 6/300/17/48/5.5/1 (grace/timer/hunt/sight/catch/clues)
-- decoys / search: extra trick balloons and extra (mostly empty) search spots
-- on top of the floor's 3 and 11 (17 Oct, Brent: Nightmare too easy).
-- peek: the chance the host looks into a hiding spot it walks past (once
-- every 4 s each); ladderHalf: the ladder's run / stamina / hold / cooldown
-- bonuses count half; staminaDrain / staminaRegen: instead of
-- Config.STAMINA_DRAIN / STAMINA_REGEN
Config.DIFFICULTY = {
	easy = { name = "Easy", decoys = 0, search = 0, grace = 25, timer = 540, hunt = 13.5, sight = 28, catch = 4.25, clues = 4, bonus = 1 },
	normal = { name = "Normal", decoys = 1, search = 2, grace = 15, timer = 420, hunt = 14.5, sight = 34, catch = 4.75, clues = 3, bonus = 1.5 },
	-- 3 Nov (Brent, the Balance table: Hard won 68% of 47 games, Nightmare 67% of
	-- 21 - aims 35% and 20%): half the step up for everyone (was hunt 16.5 /
	-- 17.5, sight 42 / 50, timer 330 / 270, Nightmare peek 0.3), the other half
	-- by the party's level (DIFFICULTY_LEVEL)
	hard = { name = "Hard", code = 4, decoys = 2, search = 3, peek = 0.15, grace = 10, timer = 315, hunt = 17, sight = 44, catch = 5.25, clues = 2, bonus = 2 },
	nightmare = { name = "Nightmare", code = 4, decoys = 3, search = 5, peek = 0.35, ladderHalf = true, staminaDrain = 26, staminaRegen = 12, grace = 5, timer = 255, hunt = 18, sight = 52, catch = 5.75, clues = 1, bonus = 3 },
}
-- code: how many colors the door code has (4 Nov, Brent: 4 on Hard and
-- Nightmare, 3 otherwise - the code-reading skills learn 3 of the 4)
-- harder for experienced parties (3 Nov, Brent chose "B"): added in full when
-- the party's average character level is 20, nothing at level 1, in between
-- in step (Main's diffFor; the level is each player's chosen character's)
Config.DIFFICULTY_LEVEL = {
	hard = { hunt = 0.5, sight = 2, timer = -15 },
	nightmare = { hunt = 0.5, sight = 3, timer = -15, peek = 0.05 },
}

-- clues cost points earned in this game: the team's 1st, 2nd, 3rd+ clue
-- (Brainy pays half). Points from a game are scaled by POINT_SCALE.
Config.CLUE_COSTS = { 10, 20, 30 }
Config.POINT_SCALE = 0.67
-- (7 Nov, Brent) the Escape Crew community: its members earn `COMMUNITY_BONUS`
-- more points. nil = no community yet (the bonus and the Lobby's line are off)
Config.COMMUNITY_ID = nil
Config.COMMUNITY_NAME = "Escape Crew Club"
Config.COMMUNITY_BONUS = 0.1
-- reset one character's skill ladder (the Robux price is set on the
-- Developer Product in Creator Hub; the Lobby button reads it from there)
Config.RESET_POINTS = 800
-- after a ladder change: each character's next reset is free, once (the
-- save remembers it per change name; nil = no free resets)
Config.FREE_RESET = "stealth-17oct" -- 17 Oct (Brent): one more free reset each, after the stealth picks shrank (was "ladder-10oct")
-- seconds before the same player can crawl through a vent again
Config.VENT_REUSE = 2.5
-- the heartbeat that speeds up near the host (off: only the breathing tells)
Config.HEARTBEAT = false
-- host skills; cooldowns by difficulty
Config.HOST_SKILLS = {
	-- Pumpkin: a pumpkin thrown in a slow arc; a hit knocks you down
	throw = { min = 8, range = 45, flight = 1.2, radius = 4, knock = 2,
		cooldown = { easy = 20, normal = 15, hard = 12, nightmare = 9 } },
	-- Gummy Bear Man: sticky puddles (stuck for a moment); never many, never by doors
	gummy = { max = 4, melt = 40, stick = 3, clear = 2,
		cooldown = { easy = 14, normal = 10, hard = 8, nightmare = 6 } },
	-- Robot: the room he is in goes dark (light still spills in from next door)
	blackout = { seconds = 8, cooldown = { easy = 40, normal = 30, hard = 25, nightmare = 20 } },
	-- the Caretaker: padlocks a doorway near a kid he can see, on the far side
	-- of them (never a locked door, the exit or the host's door); Tinker picks it
	lockup = { seconds = 6, near = 3, cooldown = { easy = 30, normal = 22, hard = 18, nightmare = 14 } },
	-- the Clown Bear: jack-in-the-boxes on random checked spots when the floor
	-- starts; one springs when a kid comes near (not sneaking or hidden) and
	-- tells him where they are; it winds back up in the same place; Tinker
	-- winds one down for good (hold)
	jackbox = { count = { easy = 3, normal = 4, hard = 5, nightmare = 6 }, near = 6, rearm = 30, wind = 2, show = 3 },
	-- the Anglerfish Keeper: while he patrols he leaves fake presents (at most
	-- max, each lasts `last` s); open one and it tells him where you are.
	-- Brainy and Glow can pop a fake safely.
	fakegift = { max = 3, last = 60, show = 3, clear = 4, cooldown = { easy = 35, normal = 25, hard = 20, nightmare = 15 } },
	-- Crumbles the Gingerbread Giant (Christmas, 4 Nov): crumb patches as he
	-- walks (at most `max`, each lasts `last` s, `clear` tiles apart); a kid
	-- who steps on one crunches it and he hears where (Shadow sneaking and
	-- crawling kids step softly)
	crumbs = { max = 5, last = 45, clear = 2, cooldown = { easy = 14, normal = 10, hard = 8, nightmare = 6 } },
	-- Claus Manor (5 Nov, CLAUS_MANOR.md). Mr Claus's Lump of Coal: thrown like
	-- the Pumpkin's (a slow arc you can see coming); a kid it hits runs at
	-- `slowMult` speed for `slow` seconds (no knock-down)
	coal = { min = 8, range = 45, flight = 1.2, radius = 4, slow = 2, slowMult = 0.5,
		cooldown = { easy = 20, normal = 15, hard = 12, nightmare = 9 } },
	-- Mrs Claus's Naughty List: a kid she sees goes on the list - for `seconds`
	-- both Clauses are told where that kid is, every `every` seconds
	naughty = { seconds = 6, every = 1, cooldown = { easy = 30, normal = 22, hard = 18, nightmare = 14 } },
}
-- the hosts: the model in ServerStorage/Characters and the skill. Each game
-- picks one: half the time the building's own, otherwise one of the others.
Config.HOSTS = {
	pumpkin = { model = "Host", name = "the Pumpkin Host", skill = "throw", tint = Color3.fromRGB(240, 120, 20) },
	gummy = { model = "HostGummy", name = "Gummy Bear Man", skill = "gummy", tint = Color3.fromRGB(230, 40, 80) },
	robot = { model = "HostRobot", name = "the Robot", skill = "blackout", tint = Color3.fromRGB(150, 160, 170) },
	caretaker = { model = "HostCaretaker", name = "the Caretaker", skill = "lockup", tint = Color3.fromRGB(120, 160, 120) },
	clownbear = { model = "HostClownBear", name = "the Clown Bear", skill = "jackbox", tint = Color3.fromRGB(240, 150, 170) },
	-- the Aquarium's host (hidden = true would keep a host out of the random
	-- picks); lure = a glowing lure on a stalk above his head (Meshy lost the
	-- model's own)
	anglerfish = { model = "HostAnglerfish", name = "the Anglerfish Keeper", skill = "fakegift", tint = Color3.fromRGB(60, 110, 130), lure = true },
	-- the Harvest Barn's host (Thanksgiving): only in the barn, always there
	gobbler = { model = "HostGobbler", name = "the Gobbler", tint = Color3.fromRGB(126, 72, 40), hidden = true },
	-- Candy Cane Lane's host (Christmas, 4 Nov): only there, always there
	crumbles = { model = "HostCrumbles", name = "Crumbles the Gingerbread Giant", skill = "crumbs", tint = Color3.fromRGB(176, 108, 58), hidden = true },
	-- Claus Manor's hosts (Christmas, 5 Nov): only there (Config.FLOOR_HOSTS)
	mrclaus = { model = "HostMrClaus", name = "Mr Claus", skill = "coal", tint = Color3.fromRGB(176, 30, 40), hidden = true },
	mrsclaus = { model = "HostMrsClaus", name = "Mrs Claus", skill = "naughty", tint = Color3.fromRGB(120, 40, 90), hidden = true },
}
-- a building whose floors have their own hosts (5 Nov): a list is two hosts
-- at once (the second runs alongside the first)
Config.FLOOR_HOSTS = { clausmanor = { [1] = "mrclaus", [2] = "mrsclaus", [3] = { "mrclaus", "mrsclaus" } } }
Config.BUILDING_HOST = { partyhouse = "pumpkin", gummy = "gummy", hospital = "robot", school = "caretaker", carnival = "clownbear", aquarium = "anglerfish", harvestbarn = "gobbler", candycanelane = "crumbles", clausmanor = "mrclaus" }
-- the "escaped all floors" badge counts these buildings' floors (its badge says 9 floors)
Config.ALL_FLOORS_BUILDINGS = { partyhouse = true, gummy = true, hospital = true }
Config.CLUES = 3

Config.COLORS = { "red", "blue", "yellow", "green" }
Config.COLOR3 = {
	red = Color3.fromRGB(255, 77, 94),
	blue = Color3.fromRGB(61, 139, 255),
	yellow = Color3.fromRGB(255, 210, 63),
	green = Color3.fromRGB(70, 209, 96),
}
-- a picture for each colour, so colour-blind players can read the code too
Config.COLOR_SHAPE = { red = "\u{2764}\u{FE0F}", blue = "\u{1F4A7}", yellow = "\u{2B50}", green = "\u{1F340}" }

-- badges: create each in Creator Hub (Escape Crew -> Badges), then put its id
-- here; 0 = not made yet (skipped)
Config.BADGES = {
	firstEscape = 4113829508606477, -- Escaped! (first escape)
	partyhouse = 52874019824656, -- escaped the Party House's top floor (Attic)
	gummy = 4415169378717199, -- escaped the Gummy Bounce House's top floor (Jelly Vault)
	hospital = 3323093080758728, -- escaped the Hospital's top floor (Labs)
	school = 1104557368847767, -- Top of the Class: escaped the Midnight School's top floor (Clock Tower)
	allFloors = 1673377768038318, -- escaped all 9 floors
	carnival = 1457721020150782, -- Star of the Show: escaped the Carnival's top floor (Funhouse)
	aquarium = 2071235778459400, -- Making a Splash: escaped the Aquarium's top floor (Rooftop Pools)
	basement = 3470854860514085, -- Down in the Dark: escaped the Party House's Secret Basement
	corn = 1601997395414164, -- Candy Corn Collector: found the Halloween season's goal of candy corns
	turkey = 3884844105524558, -- Turkey Wrangler: caught Config.ROUNDUP.goal runaway turkeys (Thanksgiving, 16 Oct)
	tower = 2702531171107423, -- Tower Climber: reached the top in a Tower Run
	rescuer = 4200883843590712, -- Hero of the Crew: freed 10 friends from the cage
	untouched = 1991556459225776, -- Untouchable: escaped without being caught
	nightmare = 1282994468042939, -- Nightmare Escaper: escaped on Nightmare
	plushies = 4046817833899589, -- Plushie Collector: found every lost plushie
	cane = 2401445065578683, -- Candy Cane Collector: found the Christmas goal of candy canes (3 Nov; checked on Roblox's API: enabled)
	speedrun = 1031448786880546, -- Speedrunner: beat the Weekly Speedrun Challenge (3 Dec; checked on Roblox's API: "Speed runner", enabled, Escape Crew)
}

-- (22 Nov, Brent) the Weekly Speedrun Challenge (shared/Speedrun.luau): one
-- floor a week; escape it on Hard or Nightmare within `par` seconds (counted
-- like the results screen's time) for `points` once a week and BADGES.speedrun.
-- Par is about two thirds of each difficulty's timer (Hard 315 s, Nightmare
-- 255 s); tune it from the Lobby's Balance panel (average winning time)
Config.SPEEDRUN = { par = { hard = 210, nightmare = 180 }, points = 100 }

-- the collectibles book: one lost plushie hidden on every floor (by map id).
-- Each player finds their own; found ones fill the Lobby's Plushie Book.
Config.PLUSHIE_POINTS = 25

-- invite a friend: when a brand-new player arrives through your invite you
-- both get this (an inviter who is away gets it on their next visit), for
-- up to `max` friends each
Config.INVITE_REWARD = { points = 100, boost = "shield", max = 10 }
Config.PLUSHIES = {
	{ map = "partyhouse", name = "Sprinkles the Party Bunny", animal = "bunny", color = Color3.fromRGB(255, 160, 200) },
	{ map = "partyhouse_2", name = "Snooze the Pajama Bear", animal = "bear", color = Color3.fromRGB(140, 190, 240) },
	{ map = "partyhouse_3", name = "Dusty the Attic Mouse", animal = "mouse", color = Color3.fromRGB(170, 165, 175) },
	{ map = "partyhouse_b", name = "Glimmer the Basement Owl", animal = "owl", color = Color3.fromRGB(150, 110, 200) },
	{ map = "gummy", name = "Bouncy the Gummy Bear", animal = "bear", color = Color3.fromRGB(240, 80, 90) },
	{ map = "gummy_2", name = "Fudge the Candy Pig", animal = "pig", color = Color3.fromRGB(250, 170, 190) },
	{ map = "gummy_3", name = "Wobble the Jelly Frog", animal = "frog", color = Color3.fromRGB(150, 220, 70) },
	{ map = "hospital", name = "Sunny the Get-Well Bear", animal = "bear", color = Color3.fromRGB(255, 220, 100) },
	{ map = "hospital_2", name = "Nibbles the Nurse Bunny", animal = "bunny", color = Color3.fromRGB(170, 230, 210) },
	{ map = "hospital_3", name = "Beaker the Lab Mouse", animal = "mouse", color = Color3.fromRGB(245, 245, 245) },
	{ map = "school", name = "Scribbles the Class Cat", animal = "cat", color = Color3.fromRGB(245, 160, 70) },
	{ map = "school_2", name = "Professor Hoot", animal = "owl", color = Color3.fromRGB(160, 115, 75) },
	{ map = "school_3", name = "Tick-Tock the Clock Cat", animal = "cat", color = Color3.fromRGB(70, 65, 80) },
	{ map = "carnival", name = "Ringo the Ring-Toss Pup", animal = "dog", color = Color3.fromRGB(215, 175, 120) },
	{ map = "carnival_2", name = "Juggles the Circus Penguin", animal = "penguin", color = Color3.fromRGB(50, 55, 75) },
	{ map = "carnival_3", name = "Giggles the Funhouse Duck", animal = "duck", color = Color3.fromRGB(255, 215, 60) },
	{ map = "aquarium", name = "Bubbles the Octopus", animal = "octopus", color = Color3.fromRGB(190, 120, 230) },
	{ map = "aquarium_2", name = "Inky the Deep Sea Octopus", animal = "octopus", color = Color3.fromRGB(60, 110, 200) },
	{ map = "aquarium_3", name = "Splash the Pool Penguin", animal = "penguin", color = Color3.fromRGB(40, 90, 130) },
}
Config.PLUSHIE_ICON = { bear = "\u{1F9F8}", bunny = "\u{1F430}", mouse = "\u{1F42D}", owl = "\u{1F989}", pig = "\u{1F437}", frog = "\u{1F438}",
	cat = "\u{1F431}", dog = "\u{1F436}", penguin = "\u{1F427}", duck = "\u{1F986}", octopus = "\u{1F419}" }

Config.SKILLS = {
	{ id = "tinker", name = "Tinker", icon = "\u{1F527}", say = "Picks locks", color = Color3.fromRGB(242, 140, 40) },
	{ id = "shadow", name = "Shadow", icon = "\u{1F319}", say = "Sneaks unseen", color = Color3.fromRGB(138, 107, 209) },
	{ id = "brainy", name = "Brainy", icon = "\u{1F9E0}", say = "Cracks codes", color = Color3.fromRGB(79, 179, 232) },
	{ id = "muscle", name = "Muscle", icon = "\u{1F4AA}", say = "Shoves heavy things", color = Color3.fromRGB(232, 80, 91) },
	{ id = "glow", name = "Glow", icon = "\u{1F4A1}", say = "Lights up secrets", color = Color3.fromRGB(184, 224, 90) },
	{ id = "patch", name = "Patch", icon = "\u{1F497}", say = "Shields and rescues", color = Color3.fromRGB(255, 179, 199) },
	{ id = "echo", name = "Echo", icon = "\u{1F3A7}", say = "Throws a noise", color = Color3.fromRGB(255, 210, 63) },
	{ id = "bramble", name = "Bramble", icon = "\u{1F33F}", say = "Talks to plants", color = Color3.fromRGB(143, 209, 106) },
}

-- seconds Patch's shield on herself lasts (shields she gives friends last
-- until a grab) - 10 Oct, Brent: a solo Patch was shielded all the time
Config.SELF_SHIELD = 30
Config.COOLDOWN = { shadow = 20, patch = 45, echo = 25, muscle = 25, glow = 30, tinker = 40, brainy = 60, bramble = 30, nutmeg = 25, cloud = 35, holly = 30, clone = 90, harmony = 30, elfy = 35,
	juliette = 30, gillian = 20, vivienne = 60, charlotte = 40 } -- (21 Nov) the four girls
-- Harmony (4 Nov, NEW_CHARACTERS.md). Music Box (floor job): a music box in the
-- room you start in plays the door code for Harmony (hold E `listen` s). In
-- Tune (always on): friends within `tune` studs of her get their stamina back
-- `tuneRegen` times as fast. Lullaby: the host within `range` studs walks at
-- `slow` of his speed for `seconds`. Chorus (10): every friend's recharge -5 s.
-- Encore (20): its own button, once a game - the whole floor, `encore` s.
-- 5 Nov (Brent): as she sings, she and every friend inside the circle run
-- `run` times as fast for `runTime` s (Dance Steps, 17: +2 s)
Config.HARMONY = { listen = 3, tune = 12, tuneRegen = 1.5, range = 25, slow = 0.5, seconds = 6, chorus = 5, encore = 8, run = 1.1, runTime = 3, -- run: 10% (5 Nov, Brent)
	encoreStamina = 30, crescendoStop = 2, crescendoRun = 1.15 } -- (5 Nov, Brent) Encore +30% stamina; Crescendo 2 s stop, 15% burst
-- Clone (4 Nov, NEW_CHARACTERS.md). Copycat (90 s, the longest - it brings a
-- whole skill): copies the button of the nearest friend within `reach` studs (two
-- with Copy Two); alone, one is picked at random. Each copy is its own button with the
-- friend's recharge. Look-alike (always on): the host hesitates `lookAlike` s
-- before grabbing him
Config.CLONE_COPY = { reach = 20, lookAlike = 1 }
-- Holly (4 Nov, Brent; free). Peppermint Trail (always on): losing her, the host
-- gives up at once. Peppermint Slide: a patch `radius` studs round where she
-- stands for `patch` seconds - the host slips `slipStun` s (once a patch; Holly
-- Trap at 10: caught `trapStun` s; Candy Storm at 20: `stormRadius`). Holly
-- Hedge (20): its own button, once a game - a hedge across the nearest doorway
-- for `hedge` seconds the host can't get past (kids squeeze through)
Config.HOLLY = { radius = 4, stormRadius = 8, patch = 20, slipStun = 2, trapStun = 3, hedge = 10 }
-- Cloud (4 Nov, NEW_CHARACTERS.md). Fog: a cloud `radius` studs round for `fog`
-- seconds - anyone inside is hidden from the host's eyes (it loses track, as at
-- a hiding spot). Storm Cloud (level 20): thrown up to `throw` studs where you
-- tap; a host it covers stops `stormStop` s (once a fog); friends within
-- `stormNear` of her get `stormStamina`% stamina and run `stormSpeed` times as
-- fast for `stormSpeedTime` s. Silver Lining (10): friends leaving her fog run
-- `liningSpeed` for `liningTime` s. Float Up: `spots` high shelves a floor with
-- a cloud mark - only Cloud reaches them (hold `floatHold` s): a free clue, or
-- `spotPoints` points for everyone
Config.CLOUD = { edge = 1, fog = 8, radius = 5, throw = 60, stormStop = 3, stormStamina = 25, stormSpeed = 1.1, stormSpeedTime = 5, stormNear = 16, stormCool = 50, -- stormCool: 7 Nov (Brent) Storm Cloud's own recharge
	liningSpeed = 1.05, liningTime = 3, spots = 2, floatHold = 1.5, spotPoints = 10 }
-- Nutmeg, the Christmas reindeer (3 Nov, NEW_CHARACTERS.md): Good Nose shows
-- drawers and boxes holding a key or a Confetti Cannon within `nose` studs (her
-- screen only); Sleigh Dash runs `dashMult` times as fast for `dash` seconds and
-- pulls the nearest friend within `pull` studs along. Level 10 Jingle Dash: a
-- host within `jingleRange` freezes `jingleStun` s after each dash; level 20
-- Jingle Bells: its own button, once a game, the host freezes `bells` s, anywhere
Config.NUTMEG = { nose = 20, dash = 2, -- dash: 4 Nov (Brent) +0.5 s (was 1.5)
	 dashMult = 2, pull = 12, jingleRange = 20, jingleStun = 2, bells = 7, snowSense = 5 }
-- characters you unlock (3 Nov): earned with a season's item in its shop
-- (`price` of it), by escaping `escapes` times in all (4 Nov), or a Game
-- Pass (`pass`, 0 = not on sale yet). The original 8 are free for everyone;
-- the owner can gift any of these (the Lobby's Gift panel).
Config.CHARACTER_UNLOCK = {
	nutmeg = { season = "christmas", price = 400, pass = 2069971851 }, -- pass checked on Roblox 4 Nov: "Nutmeg", 399 Robux, for sale
	-- 4 Nov (Brent): earned by playing, or a 149 Robux Game Pass
	cloud = { escapes = 10, pass = 2070906828 }, -- passes checked on Roblox 4 Nov: name, 149 Robux, for sale
	clone = { escapes = 25, pass = 2066906385 },
	harmony = { escapes = 40, pass = 2072624265 },
	holly = { season = "christmas", price = 150, escapes = 50, pass = 2067446371 },
	-- 5 Nov (Brent): limited edition - only by opening `presents` real presents
	-- yourself in Claus Manor (Config.PRESENT_HUNT.goal); no pass, no shop price
	elfy = { presents = 150, limited = true },
	-- 21 Nov (Brent): the four girls - earned by escaping, or a 499 Robux Game
	-- Pass each
	juliette = { escapes = 60, pass = 2093561634 }, -- checked on Roblox 21 Nov: "Juliette", 499 Robux, for sale
	gillian = { escapes = 75, pass = 2093699406 }, -- checked on Roblox 21 Nov: "Gillian", 499 Robux, for sale
	vivienne = { escapes = 90, pass = 2094533470 }, -- checked on Roblox 21 Nov: "Vivienne", 499 Robux, for sale
	charlotte = { escapes = 110, pass = 2093615447 }, -- checked on Roblox 21 Nov: "Charlotte", 499 Robux, for sale
}
-- skills version 2 (SKILLS_V2.md): every character has a button
Config.ECHO_BURST = { mult = 1.05, seconds = 3 } -- Echo runs faster for a moment after a noise
Config.VINES = { seconds = 6, slow = 0.28, reach = 2 } -- Bramble: the host wades through them (kids don't)
Config.CLONE = { seconds = 4, run = 28 } -- Shadow's clone: how long the host chases it, how far it runs
Config.THINK_SECONDS = 15 -- Brainy's Think!: how long the lit-up step stays (ladder steps add to it)
Config.ROCKET_BOOTS = { mult = 1.2, seconds = 5 } -- Tinker's level-20 Rocket Boots: a run after each Toolkit
Config.IRON_LUNGS_REGEN = 2 -- Muscle's level-10 Iron Lungs: stamina refills this many times as fast
Config.MOUSE = { seconds = 5, run = 30 } -- Tinker's wind-up mouse
Config.POUND = { range = 10, stun = 2 } -- Muscle's Ground Pound
-- Glow's lamp (5 Nov, Brent: 20 s, was 60; anyone within `near` studs gets
-- `stamina`% once)
Config.NIGHT_LIGHT = { seconds = 20, range = 30, near = 20, stamina = 50 }
-- Patch's Jailbreak (5 Nov): within `reach` studs of the cage, `hold` s to open it
Config.JAILBREAK = { reach = 100, hold = 1 } -- reach: 7 Nov (Brent), was 35
-- Patch's Medic Run (level 20; 7 Nov, Brent - was 10% faster near a friend):
-- every friend she frees from the cage leaves with a Party Shield, and she and
-- they run `speed` times as fast for `seconds`
Config.MEDIC_RUN = { speed = 1.2, seconds = 6 }
-- the ladder's run after your own button (7 Nov): this much faster
Config.BUTTON_BURST = 1.1
-- Bramble's Vine Swing (5 Nov; 7 Nov, Brent: aimed): to the doorway she aims
-- at (within `cone` of the camera's aim) up to `tiles` tiles away, `speed`
-- times as fast; friends within `near` studs come along. The vine she swung
-- on lies on the floor `trail` s: the host walks at `trailSlow` on it
Config.VINE_SWING = { tiles = 10, speed = 3, near = 8, cone = 0.75, trail = 5, trailSlow = 0.6 }
-- guard rails: a skill stun is at most `max` s (1 s on Nightmare) and the
-- host can't be stunned by a skill again for `gap` s after one ends
Config.SKILL_STUN = { max = 2, nightmare = 1, gap = 8 }
-- Glow's Flare: her light reaches `mult` times as far (at most 60 studs) for
-- `seconds`. While it lasts, Glow and every friend who comes within `range`
-- studs get `stamina`% stamina back and run `speed` faster for `speedTime` s (once each)
-- 16 Oct (Brent): +25% stamina (was 6) for Glow and every friend within range
-- 2 Nov (Brent, buff): +30% stamina (was 25), the faster run 6 s (was 3)
Config.GLOW_FLARE = { seconds = 8, mult = 2.2, range = 16, stamina = 30, speed = 1.05, speedTime = 6,
	-- level 20 Beacon: the whole team, anywhere on the floor, at the moment she flares
	-- (16 Oct: +50%, was 25; 2 Nov: the run 8 s, was 5 - longer than the Flare's)
	beacon = { stamina = 50, speed = 1.05, speedTime = 8 } }
-- Echo's noise: seconds the host goes to it and ignores the kids it can see
Config.ECHO_LURE = 5
-- Elfy (5 Nov, CLAUS_MANOR.md): Workshop Helper (5 Nov, Brent - replaces Elf
-- Hands): friends within `helpNear` studs get their skill buttons back
-- `help` faster (0.15 = 15%). Wind-up Toy: a toy marches `march` studs a second straight
-- ahead for `toy` s; every `every` s each host within `hear` studs goes after
-- it. Marching Band (10): `band` s longer, heard from `bandHear`. Wrapped Up
-- (10): Elfy hides in a present for `wrapped` s as he sets it down. Toy
-- Parade (20, once a game): three toys at once. Workshop Rush (20, once a
-- game): every friend's skill button is ready again at once
-- (5 Nov, Brent) a host reaching a toy is stunned `toyStun` s (Toy Parade's
-- `paradeStun`); Workshop Rush also gives everyone `rushStamina`% stamina
-- (7 Nov, Brent) Wrapped Up: the toy first runs `wrappedMarch` studs a second
-- for `wrappedDash` s (about 30 studs) so the host is led away from the present
-- (7 Nov, Brent: caught right after) every toy dashes `dashMarch` studs/s for
-- `dash` s first, then marches at `march` (was 6)
Config.ELFY = { dash = 1.2, dashMarch = 18, wrappedDash = 1.5, wrappedMarch = 20, help = 0.15, helpNear = 20, toy = 6, march = 8, every = 1, hear = 45, band = 3, bandHear = 90, wrapped = 5, toyStun = 1, paradeStun = 2, rushStamina = 25 }
-- (21 Nov, NEW_CHARACTERS_SKILLS_3.md) the four girls.
-- Juliette. Shell Up: tucked in her shell `shell` s (the ladder adds) - the host
-- can't see or grab her and walks through her; she can't move (Rolling Shell,
-- 10: creeps at `rolling` of walking speed). Slow and Steady: her stamina
-- drains `steady` as fast. Shell Toss (20): the button again within
-- `tossWindow` s after the shell throws it up to `tossRange` studs - a host
-- within `tossHit` studs of its path is dizzy `tossStun` s, and the recharge is
-- `tossCool` s longer. Curtain Call (20): friends within `curtain` studs tuck in too
Config.JULIETTE = { shell = 4, rolling = 0.3, steady = 0.75, tossWindow = 3, tossRange = 40, tossHit = 4.5, tossStun = 2, tossCool = 15, curtain = 6, getaway = 1, giveUp = 60 } -- getaway: s safe after the shell opens (21 Nov)
-- Gillian. Juke: `dashMult` speed for `dash` s (the ladder adds) - nothing can
-- grab her and she slips through the host - then `afterMult` for `after` s
-- (Afterburner, 10: `afterburn` s more). Spin Move (20): passing within `spin`
-- studs of the host dizzies him `spinStun` s. Relay (20): friends within
-- `relay` studs get the run after it too. Eagle Eyes: trick balloons look gray to her
Config.GILLIAN = { dash = 0.6, dashMult = 2, afterMult = 1.3, after = 2, afterburn = 2, spin = 5, spinStun = 1, relay = 12 }
-- Vivienne. Cheer!: every friend within `range` studs (the ladder adds; Big
-- Cheer, 10: `big` more, and `bigStamina`% stamina) gets their skill back at
-- once - never another Vivienne. Pep Talk (20): they and she run `pep` faster
-- for `pepTime` s. Cozy Hider: the host never peeks into her hiding spot (Cozy
-- Crew, 20: nor any within `crew` studs of her)
Config.VIVIENNE = { range = 16, big = 8, bigStamina = 50, pep = 1.15, pepTime = 3, crew = 24, selfRun = 1.2, selfTime = 5 } -- self*: no friend near, she cheers herself (21 Nov)
-- Charlotte. Lookout: the whole crew sees the host through walls `seconds` s
-- (the ladder adds; `diffMult` on Hard / Nightmare; Long Watch, 20: twice as
-- long; Lookout Run, 10: every free kid `runMult` faster `runTime` s). Never
-- Give Up: the last kid still free (2+ kids) runs `lastStand` faster. Early
-- Warning (20): the host within `warnTiles` tiles - a ping and `warnRun`
-- faster for `warnTime` s, at most once every `warnEvery` s
Config.CHARLOTTE = { seconds = 6, diffMult = { hard = 0.67, nightmare = 0.5 }, runMult = 1.1, runTime = 3, lastStand = 1.15, warnTiles = 5, warnRun = 1.15, warnTime = 3, warnEvery = 20 }
-- Shell Toss and Spin Move dizzy the host at most once every this many s
-- between them (on top of SKILL_STUN's own guard rails)
Config.GIRL_STUN_GAP = 15
-- Echo's Sharp Ears (4 Nov): within this many studs Echo sees the host through walls
Config.ECHO_EARS = 30
-- room sounds, quiet and looped (Roblox's licensed Pro Sound Effects library)
Config.AMBIENT = {
	hum = 9112812234, -- Landing Craft Interior, Constant Hum (boilers, generators)
	factory = 9112796599, -- Industrial Ambience, Foundry (conveyors, factory)
	fire = 9112780462, -- Fireplace, Crackly, Constant (parlour, library)
	wind = 9118747853, -- Interior Wind, Semi Arctic Howl (attic)
	beep = 9113084761, -- Alarm Beep, Console, Constant (wards, x-ray)
	tick = 9114071134, -- Dial Switch, Sharp Ticking (clock room)
	drip = 9120607471, -- Water Trickle, Dripping (bathrooms, laundry, the sticky archive)
	bubble = 9112752575, -- Bubbles Dribble, Small Bloops (chocolate river, jelly)
	buzz = 9112823813, -- Light Bulb Buzz (hospital corridors, TVs)
}
-- Halloween dressing in every room (orange / purple bunting, paper bats)
Config.HALLOWEEN = true -- 16 Oct: the season decorations switch (Seasons.decor: Halloween's in October, Thanksgiving's in November)
-- the coach for new players: tips during their first games
Config.COACH_GAMES = 2
-- Muscle's Barricade: crates beside doorways (crates per floor), how close he
-- must be (studs), how long it stands, how long the host is stuck smashing it
Config.BARRICADE = { crates = 6, reach = 16, stands = 10, hold = 4 }

-- what each skill does, and how you use it, for the character select screen
-- each character's skills, one part per skill (4 Nov, Brent: shown by
-- shared/SkillCard with a tag - kind: passive = ALWAYS ON, hold = HOLD E
-- (or `key`) at something in the house, press = PRESS R, the skill button)
Config.SKILL_INFO = {
	tinker = { parts = {
		{ kind = "hold", name = "Pick Locks", text = "Opens the locked doors inside the house (the Store Room too) - no key hunt. Once a game, picks the big door's keypad to learn one color of the code.", key = "F" },
		{ kind = "press", name = "Toolkit", text = "The next lock or keypad picks in an instant." },
	} },
	shadow = { parts = {
		{ kind = "passive", name = "Hard to Spot", text = "The host has a harder time spotting Shadow than anyone." },
		{ kind = "press", name = "Sneak", text = "For a few seconds the host can't see or grab Shadow." },
	} },
	brainy = { parts = {
		{ kind = "hold", name = "Read the Invitation", text = "Reads the twisty party invitation (behind the first locked door) and works out the door code." },
		{ kind = "passive", name = "Clever Buyer", text = "Clues cost Brainy half as many points." },
		{ kind = "press", name = "Think!", text = "Lights up the next thing to do, for free." },
	} },
	muscle = { parts = {
		{ kind = "hold", name = "Shove Junk", text = "Clears junk heaped in blocked doorways (and the Junk Closet's bonus present), quietly." },
		{ kind = "press", name = "Barricade", text = "Next to a \u{1F4AA} crate: slides it into a doorway - friends squeeze through, the host has to smash it." },
	} },
	glow = { parts = {
		{ kind = "passive", name = "Glow Light", text = "Her light brightens dark rooms." },
		{ kind = "hold", name = "Secret Paint", text = "Lights up the painted wall (behind the first locked door) that shows the door code." },
		{ kind = "press", name = "Flare", text = "For 8 seconds her light reaches more than twice as far, and she and every friend who comes near get 30% of their stamina back and run 5% faster for 6 seconds." },
	} },
	patch = { parts = {
		{ kind = "passive", name = "Cheer Up", text = "Friends near Patch get half their stamina back (once every 10 seconds each)." },
		{ kind = "hold", name = "Rescue", text = "Frees every caged friend at once, faster than anyone." },
		{ kind = "press", name = "Shield", text = "Gives the nearest friend without one a Party Shield (it lasts until a grab). If nobody near needs one, Patch shields herself for 30 seconds." },
	} },
	echo = { parts = {
		{ kind = "passive", name = "Sharp Ears", text = "Hears the host's footsteps: when he is close, Echo sees him through the walls." },
		{ kind = "press", name = "Noise", text = "Tap where to throw a noise - the host goes to look there, and Echo runs 5% faster for 3 seconds." },
	} },
	elfy = { parts = {
		{ kind = "passive", name = "Workshop Helper", text = "Friends near Elfy get their skills back 15% faster." },
		{ kind = "press", name = "Wind-up Toy", text = "Sets down a wind-up toy soldier that marches off jingling for 6 seconds - the host goes after the noise, and trips over it (1 second)." },
	} },
	-- (21 Nov) the four girls
	juliette = { parts = {
		{ kind = "passive", name = "Slow and Steady", text = "Her stamina drains 25% slower." },
		{ kind = "press", name = "Shell Up", text = "She tucks into her turtle shell for 4 seconds wherever she is - the host can't see or grab her and walks right past, but she can't move." },
	} },
	gillian = { parts = {
		{ kind = "passive", name = "Eagle Eyes", text = "Trick balloons look gray to her - she never pops a fake." },
		{ kind = "press", name = "Juke", text = "A burst of double speed: for a moment nothing can grab her, even running straight through the host - then she runs 30% faster for 2 seconds." },
	} },
	vivienne = { parts = {
		{ kind = "passive", name = "Cozy Hider", text = "The host never peeks into the hiding spot she's in." },
		{ kind = "press", name = "Cheer!", text = "Every friend near her gets their skill back at once (not another Vivienne). With no friend near, she cheers herself: full stamina and 20% faster for 5 seconds." },
	} },
	charlotte = { parts = {
		{ kind = "passive", name = "Never Give Up", text = "When she's the last kid still free, she runs 15% faster." },
		{ kind = "press", name = "Lookout", text = "The whole crew sees the host through the walls for 6 seconds (less on Hard and Nightmare)." },
	} },
	harmony = { parts = {
		{ kind = "hold", name = "Music Box", text = "The music box behind the first locked door plays the door code - only Harmony hears it." },
		{ kind = "passive", name = "In Tune", text = "Friends near her get their stamina back faster." },
		{ kind = "press", name = "Lullaby", text = "The host near her walks at half speed for 6 seconds - and she and friends inside the circle run 10% faster for 3 seconds." },
	} },
	clone = { parts = {
		{ kind = "passive", name = "Look-alike", text = "The host stops for a second before grabbing Clone - is it really him?" },
		{ kind = "press", name = "Copycat", text = "Copies the skill of the nearest friend - it becomes a second button for Clone (V), recharging like the friend's. With no friend near, one is picked at random." },
	} },
	holly = { parts = {
		{ kind = "passive", name = "Peppermint Trail", text = "A minty scent throws the host off - when he loses sight of Holly, he gives up at once." },
		{ kind = "press", name = "Peppermint Slide", text = "Scatters peppermints where she stands - the host slips and spins on them. Lead him over them." },
	} },
	cloud = { parts = {
		{ kind = "hold", name = "Float Up", text = "Floats up to the high shelves with a little cloud on the wall - a free clue or points for everyone up there." },
		{ kind = "press", name = "Fog", text = "A fog cloud for 8 seconds - anyone inside is hidden from the host, who loses track of them." },
	} },
	nutmeg = { parts = {
		{ kind = "passive", name = "Good Nose", text = "Drawers and boxes nearby that hold a key or a Confetti Cannon sparkle through the walls - only Nutmeg sees it." },
		{ kind = "press", name = "Sleigh Dash", text = "A burst of double speed - stand near a friend to pull them along." },
	} },
	bramble = { parts = {
		{ kind = "hold", name = "Talk to Plants", text = "The big plant (in a room open from the start) whispers the door code to Bramble." },
		{ kind = "press", name = "Vines", text = "Stand in a doorway: vines grow across it - the host wades through slowly, kids walk straight through." },
	} },
}

Config.PHRASES = {
	"Over here!", "I found something!", "Key found!", "Help me!",
	"Need Tinker!", "Need Brainy!", "Hide!", "Run!",
	"It is coming!", "The door is open!", "Use your skill!", "Pop the balloons!",
	"Nice one!", "Thank you!", "Ha ha ha!", "I want cake!",
}
-- these also drop a pin where you stand, seen by the whole team through
-- walls for PING_SECONDS
Config.PING_PHRASES = { ["Over here!"] = true, ["I found something!"] = true, ["Key found!"] = true, ["Help me!"] = true, ["Need Tinker!"] = true, ["Need Brainy!"] = true }
Config.PING_SECONDS = 6

-- the seasons (11 Oct 2026, SEASONAL_EVENTS.md): each comes back every year
-- by itself (shared/Seasons.luau works out the dates, US Eastern midnight).
-- While a season runs, `perFloor` of its `item` hide on every floor, each
-- `points` for whoever picks it up; `goal` found in all earns BADGES[badge].
-- Its shop in the Lobby (boosts, and skins priced in the item - a skin's
-- `corn = 100` / `feather = 150`) stays open `shopDays` after it ends.
-- `bundles`: the item sold for Robux - Developer Products (Creator Hub ->
-- Monetization -> Developer Products; 0 = not on sale). Bought ones only
-- spend: they never count toward the badge or the community meter.
-- `gift`: the owner's gift buttons (to spend, not toward the badge).
Config.SEASONS = {
	{
		id = "halloween", name = "Candy Corn Hunt", shopName = "Candy Shop", item = "corn",
		one = "candy corn", many = "candy corns", icon = "\u{1F383}",
		from = { 10, 1 }, to = { 11, 1 }, shopDays = 7,
		perFloor = 6, points = 3, goal = 50, near = 4, badge = "corn", badgeName = "Candy Corn Collector", look = "Halloween",
		shop = { candy = 9, energy = 8, clue = 12, headstart = 15, shield = 18, freeze = 23 },
		gift = { 25, 100 },
	},
	{
		-- starts the moment Halloween ends (Brent, 10 Oct); the Turkey Roundup,
		-- the Gobbler and the Feast Meter come with the Thanksgiving build
		id = "thanksgiving", name = "Feather Hunt", shopName = "Feather Shop", item = "feather",
		-- icon: the leaf in messages (3 Nov, Brent) - Roblox doesn't draw the feather emoji
		one = "golden feather", many = "golden feathers", icon = "\u{1F342}",
		from = { 11, 1 }, to = { 12, 1 }, shopDays = 7,
		-- no badge for feathers: Thanksgiving's badge is for turkeys (Config.ROUNDUP).
		-- share: a feather found counts for everyone in the party (Brent, 11 Oct)
		perFloor = 6, points = 3, near = 4, look = "Thanksgiving", share = true,
		shop = { candy = 9, energy = 8, clue = 12, headstart = 15, shield = 18, freeze = 23 },
		-- the Feather Shop's Thanksgiving boosts (Brent, 11 Oct): the same
		-- boosts with Thanksgiving names and pictures (image: an uploaded
		-- picture's id, 0 = the emoji); bought ones land in the bag as the
		-- regular boost
		looks = {
			candy = { name = "Pumpkin Pie", icon = "\u{1F967}", image = 72898927371668 },
			shield = { name = "Pie Tin Shield", icon = "\u{1F6E1}", image = 124494590099278 },
			clue = { name = "Corn Maze Map", icon = "\u{1F5FA}", image = 125545308401539 },
			energy = { name = "Apple Cider", icon = "\u{1F34E}", image = 131306139454693 },
			headstart = { name = "Turkey Trot", icon = "\u{1F983}", image = 136250158458958 },
			freeze = { name = "Cranberry Ice Pop", icon = "\u{1F9CA}", image = 135524207766765 },
		},
		gift = { 25, 100 },
		bundles = { { amount = 50, product = 3719001731 }, { amount = 150, product = 3719001840 } }, -- 99 / 249 Robux (16 Oct)
	},
	{
		-- Christmas (Brent, 3 Nov): candy canes, 1 Dec to 1 Jan (the shop open
		-- a week more). Nutmeg the reindeer costs 400 candy canes (or a 399
		-- Robux Game Pass) once she's built. There is no candy cane emoji:
		-- the tree stands in for it in words, SEASON_IMAGES.cane once uploaded.
		-- The badge: Candy Cane Collector for 50 found (BADGES.cane)
		id = "christmas", name = "Candy Cane Hunt", shopName = "Christmas Shop", item = "cane",
		one = "candy cane", many = "candy canes", icon = "\u{1F384}",
		from = { 12, 1 }, to = { 1, 1 }, shopDays = 7,
		perFloor = 6, points = 3, goal = 50, near = 4, badge = "cane", badgeName = "Candy Cane Collector", look = "Christmas", share = true,
		shop = { candy = 9, energy = 8, clue = 12, headstart = 15, shield = 18, freeze = 23 },
		-- 3 Nov (Brent): the six boosts keep their own names and pictures; the
		-- event adds two boosts of its own (Progress.BOOSTS), only for candy canes
		newBoosts = { { id = "giftbox", price = 20 }, { id = "thermos", price = 25 } },
		gift = { 25, 100 },
		-- 50 and 150 candy canes for Robux: Developer Products to make (0 = not on sale)
		bundles = { { amount = 50, product = 3728099519 }, { amount = 150, product = 3728099593 } }, -- 99 / 249 Robux (3 Nov, Brent)
	},
}
-- Studio only: pretend it is this date for the seasons ({ 2026, 11, 5 } tries
-- Thanksgiving's Feather Hunt and shop; nil = today)
-- Christmas's own boosts (3 Nov): Gift Box Hideout hides you in a present for
-- `seconds`; the Cocoa Thermos fills the stamina of friends within `reach`
Config.GIFTBOX = { seconds = 10 }
Config.THERMOS = { reach = 24 }
Config.STUDIO_SEASON_DATE = nil -- 3 Dec: today's date (was { 2026, 11, 10 } to try Thanksgiving)
-- the Turkey Roundup (Thanksgiving, the Harvest Barn - Brent, 11 Oct):
-- `turkeys` runaway turkeys run from any kid closer than `flee` studs, at
-- `speed` (walking is Config.WALK, running Config.RUN - cornering them
-- together works best); within `catch` studs one is caught (`points`). The
-- barn doors swing open once every one is caught. `goal` caught in all earns
-- BADGES.turkey. The turkey is ServerStorage/Characters/Turkey (plain Import
-- 3D, no Avatar Setup), else a built one. `share`: a turkey caught counts
-- for everyone in the party (decision 6, asked 11 Oct)
-- the runaway turkey saved to Roblox (16 Oct, turkey-toon.glb): the barn and
-- the Lobby load it by id when ServerStorage/Characters has no `Turkey`
Config.TURKEY_ASSET = 72652828731875
Config.ROUNDUP = { turkeys = 8, flee = 16, catch = 4, speed = 15, height = 3.2, points = 5, goal = 50, share = true }
-- the Present Hunt (Claus Manor, Christmas - Brent 5 Nov, CLAUS_MANOR.md): on
-- each floor `real[floor]` presents and `decoys[floor]` decoys look the same;
-- hold `hold` s to open one. A real one counts (and `points`); once all are
-- open the big door swings open (no keys, no code). A decoy lets out a Toy Elf
-- who runs from kids (`flee` studs, `speed`) jingling every `jingle` s for
-- `elfTime` s - each jingle tells the Clauses where he is; tag him (within
-- `catch`) to stop him (`elfPoints`). Elfy (the limited character) for `goal`
-- real presents opened yourself during Christmas (no party share)
Config.PRESENT_HUNT = { real = { 6, 8, 10 }, decoys = { 3, 4, 5 }, hold = 1.5, points = 5, elfTime = 8, jingle = 1.5,
	flee = 14, speed = 13, catch = 4, elfPoints = 2, elfHeight = 2.6, goal = 150 }
-- the Feast Meter (Thanksgiving, Brent 11 Oct): every runaway turkey caught
-- in every server adds up (shared/FeastMeter.luau). Each stage reached gives
-- every player who took part in catching a turkey this season its reward
-- once, in the Lobby (late joiners too, once they have): points, a boost in
-- the bag, or the season's item to spend (not toward a badge); `feast` sets
-- the feast table in the Lobby (FEAST_TABLE_AT: its middle). `say`: how the
-- Lobby names the reward. Thresholds: check after the first week (the
-- Balance table). Brent, 11 Oct.
Config.FEAST = {
	thanksgiving = {
		stages = {
			{ at = 250, points = 100, say = "100 points" },
			{ at = 1000, boost = "freeze", points = 200, say = "a free Frozen Pop and 200 points" },
			{ at = 3000, feathers = 25, feast = true, say = "25 golden feathers - and the feast table is set in the Lobby!" },
		},
	},
}
Config.FEAST_TABLE_AT = Vector3.new(-46, 0, 52)
-- Studio only: pretend the Feast Meter is at this total (3000 sets the feast
-- table); nil = the real total
Config.STUDIO_FEAST_TOTAL = nil
-- the owner's gift buttons for points (Lobby)
Config.GIFT_POINTS = { 500, 2000 }
-- the pictures of each season's item (0 = its emoji); the candy corn is the
-- Candy Corn boost's picture
Config.SEASON_IMAGES = { corn = 122983417837830, feather = 139087553903886, cane = 75466128880854 } -- feather: art/roblox-store/feather-512.png (16 Oct); cane: cane-icon-512.png (4 Nov)

-- icons for things you pick up
-- what hides on each floor: these always, plus one of `extra`, each in a
-- random present or search spot (any look; never one holding a key)
Config.LOOT = { always = { "candy", "shield" }, extra = { "energy", "clue", "freeze" } }
Config.ITEM_ICONS = { candy = "\u{1F36C}", shield = "\u{1F6E1}", balloon = "\u{1F388}" }

-- the two places in the experience: players arrive in the Lobby; a party is
-- sent to its own private server of the Party House. Found by name at run
-- time, so no ids need copying.
Config.LOBBY_PLACE = "Lobby"
Config.GAME_PLACE = "Party House"
-- the two places' ids (Creator Hub), so each script can tell it is in the right one
Config.PLACE_IDS = { lobby = 115501124890066, game = 110069561824739 }
Config.VOTE_SECONDS = 10
-- the end-of-game results wait for a choice (3 Nov, Brent): `idle` seconds
-- with nobody choosing, then everyone to the lobby; once someone chooses to
-- play on, the rest have `others` seconds, then they go to the lobby
Config.END_WAIT = { idle = 180, others = 45 }
-- the host waits until everyone has chosen a character, or this many seconds
Config.PICK_WAIT = 120
Config.ARRIVE_WAIT = 45 -- the first game waits this long at most for the rest of the party to arrive
-- a party in the Lobby closes if it has not started after this many seconds
Config.PARTY_HOLD = 180
-- which floor a Studio Play test builds (there is no Lobby teleport in Studio)
Config.STUDIO_MAP = "gummy" -- 6 Nov: the Robot test in the Gummy Bounce House (was clausmanor: Claus Manor (_2, _3 for its upper floors; candycanelane = Candy Cane Lane); partyhouse(_2, _3, _b = the secret Basement), gummy(_2, _3), hospital(_2, _3), school(_2, _3), carnival(_2, _3), aquarium(_2, _3)
-- the Lobby's house model turns this many degrees to face the lawn (try 0 if it shows its back)
Config.LOBBY_HOUSE_TURN = 180
-- testing in Studio: force a host ("pumpkin", "gummy", "robot", "caretaker", "clownbear", "anglerfish"); nil = random
Config.STUDIO_HOST = "robot" -- 6 Nov: the Robot test (set back to nil when done)
-- 4 Nov (Brent: the Robot got stuck in rooms): a host drawn shorter than the
-- usual 12 studs (rooms are 14 tall), by its model name
Config.HOST_HEIGHTS = { HostRobot = 11 }
-- characters' skin without the bumpy normal map (smoother faces); false to keep it
Config.FLAT_CHARACTER_SKIN = true
Config.MAX_PARTY = 6

-- Robux prices for boosts: the Developer Product id for each boost, created in
-- Creator Hub -> Escape Crew -> Monetization -> Developer Products. 0 = not on
-- sale for Robux (points only). Every boost can always be bought with points.
Config.ROBUX_PRODUCTS = {
	candy = 3716922790, -- 25 Robux
	shield = 3716924173, -- 60
	clue = 3716923841, -- 40
	energy = 3716924026, -- Second Wind, 25
	headstart = 3716924113, -- 50
	freeze = 3716936312, -- Frozen Pop, 50
	reset = 3716924568, -- resets one character's skill ladder (price in Creator Hub)
}

-- Characters saved to Roblox (Studio: right-click the character in
-- ServerStorage/Characters -> Save to Roblox), name -> model asset id. The
-- Lobby shows these in 3D; the Party House uses them for any character not
-- imported there. 0 = not saved yet.
Config.CHARACTER_ASSETS = {
	Glow = 93327081212167, -- 16 Oct: Avatar Setup redone (was 101230306547454, 105479199903450, 74307875851069)
	Patch = 134219247129487, -- 16 Oct: the toon re-saved after the paint fixes (switch-over; was 82716883621716)
	Muscle = 130534216338914, -- 16 Oct: the toon (switch-over; was 95343724720766, before 116831403539618)
	Tinker = 78501763696161, -- 16 Oct: the toon (switch-over; was 115806881502179)
	Shadow = 100728281135913, -- 16 Oct: the toon, re-saved without the hood eyes (was 127121007468275, 85123632229176)
	Brainy = 87704425550431, -- 16 Oct: the toon (switch-over; was 96432127418740)
	Echo = 88227116066224, -- 11 Oct: the remade toon, headphones on her ears (EchoToon saved; before: 138682489420791 neck headphones, 139525446217656)
	Bramble = 82084067369494, -- 16 Oct: the toon (switch-over; was 115700894998579)
	Host = 78111751248797, -- 16 Oct: the toon (was 135742994182895)
	HostGummy = 116416098972830, -- 16 Oct: the toon (was 106903651525041)
	HostRobot = 119385437872877, -- 16 Oct: the toon (was 95188395596101)
	HostCaretaker = 73241443458594, -- 16 Oct: the toon (was 97512217825851)
	HostClownBear = 133235893605671, -- 16 Oct: the toon (was 139812870283621)
	HostAnglerfish = 74543464155605, -- 16 Oct: the toon (was 100510711229549)
	HostGobbler = 95540375773828, -- 16 Oct: the Harvest Barn's host (Thanksgiving)
	-- skins (Config.SKINS: the model names)
	TinkerPumpkin = 109267063359948, -- 16 Oct: the toon (switch-over; was 107525785066601)
	ShadowGhost = 101692193915974, -- 16 Oct: the toon (was 104153912502548)
	BrambleAutumn = 80420392958646, -- 16 Oct: the toon (was 90429061895312)
	PatchHalloween = 96684425993638, -- 2 Nov: re-imported 5x bigger (was 82418054128738, 79353755988190, 133530858867825, 108839284344455)
	EchoStar = 114691261070478, -- 16 Oct: the toon, headphones on her ears (was 78905373095211)
	BrainySpace = 116325623350674, -- 16 Oct: the toon (was 110376512028941)
	GlowCandy = 112507047824940, -- 16 Oct: the toon (switch-over; was 99155956475141)
	MuscleSnow = 116588219809929, -- 16 Oct: the toon (was 109339323825822)
	MuscleMummy = 109676849849034, -- 16 Oct: the toon (Roblox's filter shows its name as ###; was 121243831267156)
	-- the Thanksgiving skins (16 Oct; their Config.SKINS entries come with their Game Passes)
	PatchPie = 139357223306899,
	BrainyChef = 82544604458512, -- 2 Nov: the arms-out toon (chef-brainy-arms-toon-x5.glb)
	BrambleAcorn = 135841043095619, -- 2 Nov
	Nutmeg = 119497536712339, -- 4 Nov: Nutmeg, the Christmas reindeer (checked on Roblox: Model, Brent's upload)
	Cloud = 85591900941622, -- 4 Nov: Cloud, the arms-out toon (checked on Roblox: Model, Brent's upload)
	Holly = 72564808468304, -- 4 Nov: Holly, hair cleaned (checked on Roblox: Model 'Holly', Brent's upload)
	Clone = 117482183355972, -- 4 Nov: Clone, hair cleaned (checked on Roblox: Model 'Clone', Brent's upload)
	Harmony = 84493995501378, -- 4 Nov: Harmony (checked on Roblox: Model 'Harmony', Brent's upload)
	CloudAutumn = 75463289700234, -- 5 Nov: Autumn Breeze Cloud (checked on Roblox: Model 'CloudAutumn', Brent's upload)
	HarmonyPie = 127157616419679, -- 5 Nov: Pumpkin Pie Harmony (checked on Roblox: Model 'HarmonyPie', Brent's upload)
	HostCrumbles = 91451706955885, -- 5 Nov: Crumbles, Candy Cane Lane's host (checked on Roblox: Model 'Crumbles', Brent's upload)
	HostMrClaus = 130635679312254, -- 5 Nov: Mr Claus, Claus Manor (checked on Roblox: Model 'HostMrClaus', Brent's upload)
	HostMrsClaus = 92544233290407, -- 5 Nov: Mrs Claus, Claus Manor (checked on Roblox: Model 'HostMrsClaus', Brent's upload)
	Elfy = 137385510164350, -- 5 Nov: Elfy, the limited Christmas character (checked on Roblox: Model 'Elfy', Brent's upload)
	Juliette = 81440887581798, -- 21 Nov: Juliette (checked on Roblox: Model 'Juliette', Brent's upload)
	Charlotte = 115793552897612, -- 21 Nov: Charlotte (checked on Roblox: Model 'Charlotte', Brent's upload)
	Vivienne = 79540513995724, -- 21 Nov: Vivienne (checked on Roblox: Model 'Vivienne', Brent's upload)
	Gillian = 125819059672898, -- 21 Nov: Gillian (checked on Roblox: Model 'Gillian', Brent's upload)
	PatchSkater = 85745496736470, -- 5 Nov: Ice Skater Patch (checked on Roblox: Model 'PatchSkater', Brent's upload)
	BrainyGingerbread = 78207892363161, -- 5 Nov: Gingerbread Brainy (checked on Roblox: Model 'BrainyGingerbread', Brent's upload)
	ToyElf = 137802129295979, -- 5 Nov: the Toy Elf in Claus Manor (checked on Roblox: Model 'ToyElf', Brent's upload)
	ShadowSilentNight = 77927722211304, -- 5 Nov: Silent Night Shadow (checked on Roblox: Model 'ShadowSilentNight', Brent's upload)
	GlowTwinkle = 99378436384952, -- 5 Nov: Twinkle Lights Glow (checked on Roblox: Model 'GlowTinkle' - saved with that spelling, Brent's upload)
	TinkerToymaker = 134408108781470, -- 5 Nov: Toy Maker Tinker (checked on Roblox: Model 'TinkerToyMaker', Brent's upload)
	MuscleSweater = 91184977563726, -- 5 Nov: Holiday Sweater Muscle (checked on Roblox: Model 'MuscleSweater', Brent's upload)
	EchoJingle = 97602416714516, -- 5 Nov: Jingle Bell Echo (checked on Roblox: Model 'EchoJingle', Brent's upload)
	BrambleEvergreen = 122988096493064, -- 5 Nov: Evergreen Bramble (checked on Roblox: Model 'BrambleEvergreen', Brent's upload)
	NutmegSnowflake = 123422279329361, -- 5 Nov: Snowflake Nutmeg (checked on Roblox: Model 'NutmegSnowflake', Brent's upload)
	HarmonyCarol = 96481822832671, -- 6 Nov: Carol Singer Harmony (checked on Roblox: Model 'HarmonyCarol', Brent's upload)
	HollySugarplum = 138314408857182, -- 6 Nov: Sugar Plum Holly (checked on Roblox: Model 'HollySugarPlum', Brent's upload)
	CloneNutcracker = 73672189618458, -- 6 Nov: Nutcracker Clone (checked on Roblox: Model 'CloneNutcracker', Brent's upload)
	CloudSnow = 101394414280783, -- 5 Nov: First Snow Cloud (checked on Roblox: Model 'CloudSnow', Brent's upload)
	HostYeti = 138655463727624, -- 5 Nov: Frostfoot the Yeti, Frostpeak Lodge's host (New Year's; checked on Roblox: Model 'FrostFoot', Brent's upload)
	CloneGala = 137284317587849, -- 5 Nov: Harvest Gala Clone (checked on Roblox: Model, Brent's upload)
	HollyCranberry = 139043771129248, -- 5 Nov: Cranberry Spice Holly (checked on Roblox: Model 'HollyCranberry', Brent's upload)
	ShadowGobble = 82744663331421, -- 3 Nov
	GlowHarvest = 132385404072757, -- 3 Nov
	TinkerScarecrow = 115702745306476, -- 3 Nov
	MuscleGridiron = 87093382338552, -- 4 Nov: chest repainted (jersey, not skin; checked on Roblox: Model, Brent's upload; was 96695387987558)
	EchoDJ = 118068209877496, -- 3 Nov
	EchoCocoa = 113810829598769, -- 3 Nov
}

-- Boost pictures: the Image asset id of each uploaded boost icon
-- (art/roblox-store/boost-*-512.png). 0 = show the emoji instead.
Config.BOOST_IMAGES = {
	candy = 122983417837830,
	shield = 121621852449445,
	clue = 123355295075279,
	energy = 101843924821215, -- Second Wind
	headstart = 109500734027827,
	freeze = 77471024527802,
	reset = 137033892267668,
	giftbox = 118313533121966, -- Christmas's Gift Box Hideout (4 Nov, Brent's upload)
	thermos = 113277712985873, -- Christmas's Cocoa Thermos (4 Nov)
}

-- filled in after uploading: { title = "rbxassetid://...", scare = "rbxassetid://...", ... }
Config.IMAGES = {}
-- map screen pictures (Lobby): buildings and floors
Config.MAP_IMAGES = {
	["building-partyhouse"] = 90366125862515,
	["building-gummy"] = 117537443847515,
	["building-hospital"] = 92023239477557,
	partyhouse = 72796482527577, -- Ground
	partyhouse_2 = 74153444335342, -- Bedrooms
	partyhouse_3 = 96483386228074, -- Attic
	gummy = 106384940484821, -- Bounce Hall
	gummy_2 = 85279894455333, -- Candy Factory
	gummy_3 = 113575969259861, -- Jelly Vault
	hospital = 92023239477557,
	hospital_2 = 93751751639136, -- Wards
	hospital_3 = 70614819830022, -- Labs
	["building-school"] = 108429364285668,
	school = 86527371561332, -- Ground Floor
	school_2 = 83786060551446, -- Classrooms
	school_3 = 111098812594935, -- Clock Tower
	["building-carnival"] = 116987880187331,
	carnival = 139473943447483, -- The Midway
	carnival_2 = 128885533879458, -- The Big Top
	carnival_3 = 102152843956658, -- The Funhouse
	["building-aquarium"] = 112735362765924,
	["building-harvestbarn"] = 114769245234832, -- 16 Oct: the Harvest Barn (Thanksgiving)
	["building-clausmanor"] = 96494729698283, -- 5 Nov: Claus Manor (checked on Roblox: Brent's upload)
	clausmanor = 113374683726016, -- The Toy Workshop
	clausmanor_2 = 111807048166045, -- The Cookie Kitchen
	clausmanor_3 = 88724892712443, -- The Sleigh Loft
	["building-candycanelane"] = 102715187877075, -- 5 Nov: Candy Cane Lane (Christmas; checked on Roblox: Brent's upload)
	aquarium = 91974787928356, -- Main Hall
	aquarium_2 = 75069384210834, -- Deep Sea
	aquarium_3 = 111966719661004, -- Rooftop Pools
	partyhouse_b = 103210033418692, -- the Secret Basement (remade 8 Oct: no bottles)
}
-- character portraits (face with a skill badge) by skill id
Config.PORTRAITS = {
	tinker = 91349731911904,
	shadow = 102479346958097,
	patch = 91991148472934, -- 10 Oct: the new blonde toon Patch (was 81417443811968)
	muscle = 124426472579046,
	glow = 74862458851440,
	echo = 78989824967295,
	bramble = 127007527181153,
	nutmeg = 114076866248414, -- 4 Nov (art/roblox-store/portraits/Nutmeg-512.png)
	cloud = 128519524784824, -- 4 Nov (Cloud-512.png, one upload for both places; checked on Roblox)
	holly = 127667366689511, -- 4 Nov (Holly-512.png, one upload for both places; checked on Roblox)
	clone = 92508398113695, -- 4 Nov (Clone-512.png, one upload for both places; checked on Roblox)
	harmony = 110743510829503, -- 4 Nov (Harmony-512.png, one upload for both places; checked on Roblox)
	elfy = 126090240267338, -- 5 Nov (Elfy-512.png, one upload for both places; checked on Roblox)
	-- 21 Nov: the four girls (<Name>-512.png, one upload for both places; checked on Roblox: Images, Brent's uploads)
	juliette = 77221649040699,
	gillian = 129623461617995,
	vivienne = 81652255924574,
	charlotte = 132239853706925,
	brainy = 123589958200522,
}
-- the same portraits uploaded for the Party House place
Config.PORTRAITS_GAME = {
	tinker = 81932514363214,
	shadow = 105545933114977,
	patch = 91991148472934, -- 10 Oct: the new blonde toon Patch, one upload for both places (was 86747214933789)
	muscle = 110255384055800,
	glow = 100607581544171,
	echo = 73829813302256,
	bramble = 79169071934599,
	nutmeg = 114076866248414, -- 4 Nov: the same upload serves both places
	cloud = 128519524784824, -- 4 Nov (Cloud-512.png, one upload for both places; checked on Roblox)
	holly = 127667366689511, -- 4 Nov (Holly-512.png, one upload for both places; checked on Roblox)
	clone = 92508398113695, -- 4 Nov (Clone-512.png, one upload for both places; checked on Roblox)
	harmony = 110743510829503, -- 4 Nov (Harmony-512.png, one upload for both places; checked on Roblox)
	elfy = 126090240267338, -- 5 Nov (Elfy-512.png, one upload for both places; checked on Roblox)
	-- 21 Nov: the four girls (<Name>-512.png, one upload for both places; checked on Roblox: Images, Brent's uploads)
	juliette = 77221649040699,
	gillian = 129623461617995,
	vivienne = 81652255924574,
	charlotte = 132239853706925,
	brainy = 96437377458580,
}
-- daily login rewards: day 1-7 of an unbroken streak (then round again);
-- miss a day and it starts again at day 1. Roblox Premium members get
-- PREMIUM_DAILY_MULT times the points.
Config.DAILY = {
	{ points = 20 },
	{ points = 30 },
	{ points = 40, boost = "candy" },
	{ points = 50 },
	{ points = 60, boost = "energy" },
	{ points = 80 },
	{ points = 120, boost = "freeze" },
}
Config.PREMIUM_DAILY_MULT = 2
-- background music: audio asset ids (Creator Store or your own uploads).
-- Each list is shuffled; players set the volume with the music button.
Config.MUSIC = {
	lobby = {
		{ id = 76200647114315, name = "Go up - yeah!" },
		{ id = 110219102405339, name = "Turn me up right" },
		{ id = 104532983177380, name = "Run it like a crown" },
		{ id = 81622815713100, name = "Sweet but violent" },
		{ id = 114943415877728, name = "Shadow self" },
	},
	game = {
		{ id = 103218912557232, name = "Transmission" },
		{ id = 118449494725489, name = "Dead Frequency" },
		{ id = 123797473965749, name = "Sweet but violent" },
		{ id = 91340190574155, name = "Null Reckoning" },
		{ id = 127026458726333, name = "Override" },
		{ id = 129518539620106, name = "Teeth in" },
		{ id = 136562208725905, name = "I am the monster (Remastered)" },
		{ id = 124336285623807, name = "Hollow Veil" },
		{ id = 118983463747469, name = "Unknown Caller" },
		{ id = 133823482307151, name = "Misprint" },
		{ id = 73347892612875, name = "Make One" },
		-- 2 Nov (Brent; all five checked on Roblox: audio, his uploads)
		{ id = 97196964435183, name = "The Part That Moves" },
		{ id = 119831240319698, name = "The Arrival" },
		{ id = 93118592964850, name = "The Building That Breathes" },
		{ id = 119379869899615, name = "Red Ink" },
		{ id = 74901900452356, name = "No Second Rescue" },
	},
}
-- shown under the music button with the song's name
Config.MUSIC_ARTIST = "When Bears and Lions Attack"
-- where the Lobby house model's windows are, as fractions of its width (from
-- the middle) and height, for the host's peeks
-- (x across from the middle, y up from the ground) as parts of the house's
-- width and height. Re-measured 7 Oct: faces showed about a third too high
-- (the model's box is taller than the house you see), so y is scaled down.
-- Each face is put on the house's own front, found by a ray.
Config.LOBBY_HOUSE_WINDOWS = { { -0.2, 0.53 }, { 0.07, 0.51 }, { 0.3, 0.52 }, { -0.28, 0.27 }, { 0.29, 0.27 } }
-- studs the Lobby house comes forward towards the lawn
Config.LOBBY_HOUSE_FORWARD = 6
-- the owner's 🪟 Windows button in the Lobby (set the window faces by
-- clicking); off once they are saved - turn on to set them again
Config.WINDOW_SETUP = false
-- studs the Lobby house sits down into the ground, and degrees its front tips
-- down (the model's front stood lifted, 7 Oct)
Config.LOBBY_HOUSE_SINK = 1
Config.LOBBY_HOUSE_TILT = 5
-- seconds between the host's peeks, and how long the face stays
Config.LOBBY_PEEK_GAP = { 18, 40 }
Config.LOBBY_PEEK_SECONDS = 2.5
-- Sounds: Roblox's licensed sound library (ProSoundEffects, free to use).
-- Swap any id for another from Studio's Toolbox -> Audio.
Config.SOUNDS = {
	pop = 9113263649, -- Balloon Pop 3
	hide = 9113837941, -- Cloth Rustle 5
	unhide = 9120839599, -- Wood Door Creak Squeak 11
	pick = 9117185722, -- Padlock Open Lock Pick
	unlock = 9116324156, -- Lock Unlock Door 10
	shove = 9114154737, -- Door Slides 7
	light = 9116395089, -- Magic Glows chiming hits 4
	reveal = 9116418035, -- Magic Tone Falling Shimmer 3
	plant = 9114518077, -- Foliage Movement 1
	present = 9126073001, -- Synth Sparkle bell ding
	candy = 9113959343, -- Crack Egg Crunchy 11
	energy = 9114172109, -- Drinking gulping 6 (Second Wind)
	bounce = 9113380196, -- Beach Ball 11
	bell = 9113421646, -- Bell Rings 1
	bonk = 9113484620, -- Body Hit 4
	throw = 9126229255, -- Whoosh by fast
	beep = 9119717523, -- Switch click
	wrong = 9113085764, -- Alarm Buzzer 5
	cage = 9114885296, -- Jail Cell Door 7
	rescue = 9114885622, -- Jail Cell Door 13
	escape = 9112766176, -- Crowd Cheer And Applause 1
	roar = 9113980480, -- Giant monster roar growl 2
	giggle = 9114571545, -- Ghost giggle 9
	sneak = 9126229255, -- Whoosh by fast
	heal = 9116395085, -- Magic chiming hits 5
	noise = 9120675895, -- Whistle calling 4
	breath = 9113983944, -- Deep monster breathing 1 (loops on the host)
	heart = 9119882039, -- Synth Whomps 38 (a heartbeat thump)
	-- (10 Oct sound audit: pickups no longer pop like balloons)
	collect = 9126073318, -- Synth Sparkle Tone High Pitch Bell Tone Ding (an item picked up)
	eat = 9114224859, -- Eating Chips 1 (Candy Corn eaten; cut to 1 s)
	squeak = 9120222027, -- Toy Squeak 1 (a plushie found)
	shieldHit = 9119075376, -- Shield Impacts 13 (a Party Shield blocks a grab)
	dizzy = 9113496949, -- Body Hit Comic 2 (the host stunned, stars)
}
-- the longest a sound plays, in seconds (some library sounds are long)
Config.SOUND_MAX = { hide = 1.6, unhide = 1.5, escape = 5, cage = 2.5, rescue = 2, shove = 1.6, wrong = 1.2,
	eat = 1, shieldHit = 1, energy = 1.6 }

-- play with a friend: +10% of the points from a game when a Roblox friend
-- plays it with you
Config.FRIEND_BONUS = 0.1
-- ladder upgrades that show one colour of the code at the start: one colour a
-- game however many players have one; on Nightmare too only if this is true
Config.CODE_COLOUR_ON_NIGHTMARE = false
-- Tower Run: one game climbs every floor of a building. timeMult: the climb's
-- one timer is this many times a floor's; bonus: extra points (a share of
-- everything earned) for reaching the top; grace: seconds before the host
-- comes out on the floors after the first
Config.TOWER = { timeMult = 2.5, bonus = 0.25, grace = 8 }
-- Studio Play as a Tower Run (from floor 1 of STUDIO_MAP's building)
Config.STUDIO_TOWER = false
-- the chocolate river: wading slows kids (and the host); the bridge does not
Config.WADE = { kid = 0.5, host = 0.6 }
-- the laundry chute: a one-way slide from the Laundry / Linen Room to a far
-- room on the same side of the locked doors (seconds in the chute)
Config.CHUTE = { seconds = 1.2, reuse = 6 }
-- the Jelly Vault's vault door: hold E on the wheel, then a treasure inside
-- gives everyone points and the team a free clue
Config.VAULT = { hold = 4, points = { 25, 50 } }
-- windows with a moonlit view on the outer walls (at most this many a room)
Config.WINDOWS = { perRoom = 2 }
-- a player who drops out of a game can rejoin it from the Lobby for this long
Config.REJOIN_SECONDS = 600
-- daily quests: 3 a day from this list, points paid when done.
-- kind = what the game counts; goal = how many; points = the reward
Config.QUESTS = {
	{ id = "escape2", kind = "escape", goal = 2, points = 60, text = "Escape 2 floors" },
	{ id = "escapeHard", kind = "escapeHard", goal = 1, points = 80, text = "Escape on Hard or Nightmare" },
	{ id = "rescue", kind = "rescue", goal = 1, points = 50, text = "Free a friend from the cage" },
	{ id = "keys3", kind = "key", goal = 3, points = 40, text = "Find 3 keys or Confetti Cannons" },
	{ id = "balloons5", kind = "balloon", goal = 5, points = 40, text = "Pop 5 real clue balloons" },
	{ id = "search10", kind = "search", goal = 10, points = 30, text = "Search 10 drawers, boxes or coats" },
	{ id = "games3", kind = "play", goal = 3, points = 40, text = "Play 3 games" },
	{ id = "skill5", kind = "skill", goal = 5, points = 40, text = "Use your character's skill 5 times" },
	{ id = "hide3", kind = "hide", goal = 3, points = 30, text = "Hide 3 times" },
	{ id = "vents3", kind = "vent", goal = 3, points = 30, text = "Crawl through 3 vents" },
	{ id = "door", kind = "door", goal = 1, points = 40, text = "Open the big exit door" },
	{ id = "present", kind = "present", goal = 1, points = 40, text = "Open a bonus present" },
}
-- weekly quests: 3 a week (from Monday), bigger goals, more points and a
-- boost (into the player's bag) for each one finished
Config.WEEKLY_QUESTS = {
	{ id = "w_escape8", kind = "escape", goal = 8, points = 250, boost = "freeze", text = "Escape 8 floors" },
	{ id = "w_nightmare5", kind = "escapeNightmare", goal = 5, points = 400, boost = "freeze", text = "Escape on Nightmare 5 times" },
	{ id = "w_rescue7", kind = "rescue", goal = 7, points = 260, boost = "shield", text = "Free 7 friends from the cage" },
	{ id = "w_keys12", kind = "key", goal = 12, points = 180, boost = "clue", text = "Find 12 keys or Confetti Cannons" },
	{ id = "w_balloons20", kind = "balloon", goal = 20, points = 180, boost = "candy", text = "Pop 20 real clue balloons" },
	{ id = "w_games15", kind = "play", goal = 15, points = 200, boost = "energy", text = "Play 15 games" },
	{ id = "w_skill30", kind = "skill", goal = 30, points = 180, boost = "candy", text = "Use your character's skill 30 times" },
	{ id = "w_door9", kind = "door", goal = 9, points = 250, boost = "headstart", text = "Open the big exit door 9 times" },
	{ id = "w_present7", kind = "present", goal = 7, points = 280, boost = "clue", text = "Open 7 bonus presents" },
	{ id = "w_vents15", kind = "vent", goal = 15, points = 150, boost = "energy", text = "Crawl through 15 vents" },
}
-- "Your daily reward is ready" (Roblox experience notifications; players 13+
-- who said yes). messageId: the notification string's asset id from Creator
-- Hub -> Engagement -> Notifications (0 = off). secret: the name of the
-- Creator Hub secret that holds the Open Cloud API key. hours: how long
-- after a daily reward is claimed the reminder is sent.
Config.NOTIFY = { messageId = "148e62f6-efd3-e349-bd48-3614612744c7", secret = "notifications", hours = 22 }
-- character skins for Robux (each one a Game Pass; 0 = not on sale yet, so
-- not shown). model = the model's name in Party House
-- ServerStorage/Characters (or in CHARACTER_ASSETS once saved to Roblox).
Config.SKINS = {
	-- season = (3 Dec, Brent) a Game Pass skin of a holiday: on sale only while
	-- that season's shop is open; owners keep it all year
	{ id = "tinker_pumpkin", skill = "tinker", name = "Pumpkin Patch Tinker", model = "TinkerPumpkin", pass = 2019380267, season = "halloween" },
	{ id = "shadow_ghost", skill = "shadow", name = "Ghostly Shadow", model = "ShadowGhost", pass = 2019074273, season = "halloween" },
	{ id = "glow_candy", skill = "glow", name = "Candy Glow", model = "GlowCandy", pass = 2019554271, season = "halloween" }, -- 3 Dec, Brent
	{ id = "patch_halloween", skill = "patch", name = "Halloween Nurse Patch", model = "PatchHalloween", pass = 2019356268, season = "halloween" },
	{ id = "brainy_space", skill = "brainy", name = "Space Cadet Brainy", model = "BrainySpace", pass = 2019890265 },
	{ id = "muscle_snow", skill = "muscle", name = "Snow Day Muscle", model = "MuscleSnow", pass = 2018270268, season = "christmas" }, -- 3 Dec, Brent
	{ id = "echo_star", skill = "echo", name = "Starlight Echo", model = "EchoStar", pass = 2017922280 },
	{ id = "bramble_autumn", skill = "bramble", name = "Autumn Leaf Bramble", model = "BrambleAutumn", pass = 2018084266, season = "thanksgiving" }, -- 3 Dec, Brent
	-- not sold for Robux: bought in the Candy Shop for `corn` candy corns on
	-- hand (Halloween), kept for good. hidden = not shown until its model is
	-- saved (CHARACTER_ASSETS.MuscleMummy)
	{ id = "muscle_mummy", skill = "muscle", name = "Muscle Mummy", model = "MuscleMummy", corn = 100, icon = 74900057639675 }, -- icon: art/roblox-store/passes/skin-muscle-mummy.png (Lobby upload)
	-- the Thanksgiving skins (2 Nov; pass ids checked on Roblox's API 2 Nov: 99 Robux, for sale): 150 golden feathers in the Feather Shop
	-- during Thanksgiving, or the Game Pass (99 Robux) any time once `pass`
	-- has its id. hidden = its model is not saved to Roblox yet (take it off
	-- with the id in CHARACTER_ASSETS). Pictures: art/roblox-store/passes/
	{ id = "patch_pie", skill = "patch", name = "Pie Baker Patch", model = "PatchPie", feather = 150, pass = 2064623004 },
	{ id = "brainy_chef", skill = "brainy", name = "Chef Brainy", model = "BrainyChef", feather = 150, pass = 2064790665 },
	{ id = "shadow_gobble", skill = "shadow", name = "Gobble Shadow", model = "ShadowGobble", feather = 150, pass = 2064623010 },
	{ id = "glow_harvest", skill = "glow", name = "Harvest Glow", model = "GlowHarvest", feather = 150, pass = 2064736794 },
	{ id = "tinker_scarecrow", skill = "tinker", name = "Scarecrow Tinker", model = "TinkerScarecrow", feather = 150, pass = 2064586887 },
	{ id = "muscle_gridiron", skill = "muscle", name = "Gridiron Muscle", model = "MuscleGridiron", feather = 150, pass = 2064732949 },
	{ id = "echo_dj", skill = "echo", name = "Feast DJ Echo", model = "EchoDJ", feather = 150, pass = 2064403446 },
	{ id = "echo_cocoa", skill = "echo", name = "Cozy Cocoa Echo", model = "EchoCocoa", feather = 150, pass = 2064569161 },
	{ id = "bramble_acorn", skill = "bramble", name = "Acorn Bramble", model = "BrambleAcorn", feather = 150, pass = 2064942592 },
	-- 4 Nov (Brent): the new characters' Thanksgiving skins - hidden until
	-- their models are saved (CHARACTER_ASSETS) and passes made (pass = 0)
	{ id = "holly_cranberry", skill = "holly", name = "Cranberry Spice Holly", model = "HollyCranberry", feather = 150, pass = 2070338137 }, -- 5 Nov: live (pass checked on Roblox: 99 Robux, for sale)
	{ id = "cloud_autumn", skill = "cloud", name = "Autumn Breeze Cloud", model = "CloudAutumn", feather = 150, pass = 2070452002 }, -- 5 Nov: live (pass checked: 99 Robux, for sale)
	{ id = "clone_gala", skill = "clone", name = "Harvest Gala Clone", model = "CloneGala", feather = 150, pass = 2070612915 }, -- 5 Nov: live (pass and model checked on Roblox)
	{ id = "harmony_pie", skill = "harmony", name = "Pumpkin Pie Harmony", model = "HarmonyPie", feather = 150, pass = 2070930914 }, -- 5 Nov: live (pass and model checked on Roblox)
	-- the Christmas skins (5 Nov, Brent: CHRISTMAS_SKINS_WORKFLOW.md): 150
	-- candy canes in the Christmas Shop during the event, or a 99-Robux Game
	-- Pass any time once `pass` has its id. hidden until the model is saved
	-- (CHARACTER_ASSETS) - take `hidden` off then. Elfy has no Christmas skin.
	-- `from` (6 Nov, Brent): not in the Lobby's Shop or Skins window before
	-- that date ({ year, month, day }, Eastern) - owned ones always show
	{ id = "patch_skater", skill = "patch", name = "Ice Skater Patch", model = "PatchSkater", cane = 150, pass = 2074868887, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "brainy_gingerbread", skill = "brainy", name = "Gingerbread Brainy", model = "BrainyGingerbread", cane = 150, pass = 2075018871, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "shadow_silentnight", skill = "shadow", name = "Silent Night Shadow", model = "ShadowSilentNight", cane = 150, pass = 2075480856, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "glow_twinkle", skill = "glow", name = "Twinkle Lights Glow", model = "GlowTwinkle", cane = 150, pass = 2074280891, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "tinker_toymaker", skill = "tinker", name = "Toy Maker Tinker", model = "TinkerToymaker", cane = 150, pass = 2076230845, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "muscle_sweater", skill = "muscle", name = "Holiday Sweater Muscle", model = "MuscleSweater", cane = 150, pass = 2075498873, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "echo_jingle", skill = "echo", name = "Jingle Bell Echo", model = "EchoJingle", cane = 150, pass = 2074310910, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "bramble_evergreen", skill = "bramble", name = "Evergreen Bramble", model = "BrambleEvergreen", cane = 150, pass = 2074628876, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "nutmeg_snowflake", skill = "nutmeg", name = "Snowflake Nutmeg", model = "NutmegSnowflake", cane = 150, pass = 2074700910, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "cloud_snow", skill = "cloud", name = "First Snow Cloud", model = "CloudSnow", cane = 150, pass = 2075918891, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "holly_sugarplum", skill = "holly", name = "Sugar Plum Holly", model = "HollySugarplum", cane = 150, pass = 2074616887, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "clone_nutcracker", skill = "clone", name = "Nutcracker Clone", model = "CloneNutcracker", cane = 150, pass = 2074256857, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
	{ id = "harmony_carol", skill = "harmony", name = "Carol Singer Harmony", model = "HarmonyCarol", cane = 150, pass = 2075378885, from = { 2026, 12, 1 } }, -- 6 Nov: pass checked on Roblox (99 Robux, for sale)
}
-- every Thanksgiving skin's Game Pass price (Managed pricing off - PASSES.md);
-- the Skins window's Robux button shows it (the Shop reads each pass's price)
Config.SKIN_PASS_ROBUX = 99
-- the owner can try every skin in Studio without buying it
Config.SKINS_FREE_IN_STUDIO = true
-- the experience's owner can wear every skin in the live game too (owning a
-- game does not count as owning its Game Passes)
Config.SKINS_FREE_FOR_OWNER = true

-- characters still being made (3 Nov): each joins Config.SKILLS once its
-- model is saved to Roblox (CHARACTER_ASSETS[name] above 0) - or in Studio
-- while STUDIO_NEW_CHARACTERS is on (its model in Party House
-- ServerStorage/Characters). `unlock`: bought or earned first
-- (CHARACTER_UNLOCK); everyone else's are free as before
Config.STUDIO_NEW_CHARACTERS = true
Config.NEW_SKILLS = {
	-- release: when she goes on sale (1 Dec 2026, midnight US Eastern = 05:00
	-- UTC, as the Christmas shop opens); until then she shows locked, "arrives
	-- Dec 1", and only the owner and friends the owner gifts her to play her
	{ id = "nutmeg", name = "Nutmeg", icon = "\u{1F514}", say = "Sniffs out keys", color = Color3.fromRGB(196, 120, 60), unlock = true, release = 1796101200 },
	-- Cloud (4 Nov): free like the first eight; live once her model is saved
	{ id = "cloud", name = "Cloud", icon = "\u{2601}", say = "Hides the crew in fog", color = Color3.fromRGB(150, 200, 255) },
	-- Holly (4 Nov): free; live once her model is saved
	{ id = "holly", name = "Holly", icon = "\u{1F36C}", say = "Peppermint trap-setter", color = Color3.fromRGB(220, 60, 70) },
	-- Clone (4 Nov): free; live once his model is saved
	{ id = "clone", name = "Clone", icon = "\u{1F465}", say = "Copies a friend's skill", color = Color3.fromRGB(40, 170, 170) },
	-- Harmony (4 Nov): free; live once her model is saved
	{ id = "harmony", name = "Harmony", icon = "\u{1F3B5}", say = "Sings the host slow", color = Color3.fromRGB(180, 140, 230) },
	-- Elfy (5 Nov, Brent): limited edition - won only by opening presents in
	-- Claus Manor during Christmas (CHARACTER_UNLOCK.elfy); live once his model is saved
	{ id = "elfy", name = "Elfy", icon = "\u{1F9DD}", say = "Wind-up toy maker", color = Color3.fromRGB(60, 160, 80), unlock = true, release = 1796101200 },
	-- the four girls (21 Nov, Brent): unlocked by escapes or a Game Pass
	-- (CHARACTER_UNLOCK); live once each model is saved
	{ id = "juliette", name = "Juliette", icon = "\u{1F422}", say = "Hides in her shell", color = Color3.fromRGB(80, 170, 70), unlock = true },
	{ id = "gillian", name = "Gillian", icon = "\u{1F45F}", say = "Jukes past the host", color = Color3.fromRGB(130, 120, 240), unlock = true },
	{ id = "vivienne", name = "Vivienne", icon = "\u{1F4E3}", say = "Cheers skills back", color = Color3.fromRGB(255, 160, 200), unlock = true },
	{ id = "charlotte", name = "Charlotte", icon = "\u{1F440}", say = "Spots the host", color = Color3.fromRGB(230, 190, 60), unlock = true },
}
do
	local studio = game:GetService("RunService"):IsStudio()
	for _, sk in ipairs(Config.NEW_SKILLS) do
		-- 4 Nov (Brent): in as soon as the model is saved - before `release` she
		-- shows locked ("arrives Dec 1") except to the owner and anyone gifted her
		if (Config.CHARACTER_ASSETS[sk.name] or 0) > 0 or (studio and Config.STUDIO_NEW_CHARACTERS) then
			table.insert(Config.SKILLS, sk)
		end
	end
end

return Config
