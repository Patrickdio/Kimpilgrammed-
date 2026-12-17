local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "GERMAN SCIENCE IS THE BEST",
   LoadingTitle = "Ratatata",
   LoadingSubtitle = "by Kimmy",
   ConfigurationSaving = {Enabled = false}
})

-- Services
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- BEGIN GENERATED REFERENCE DATA (tools/embed_reference.py)
local ReferenceData = {
    ["Arrows"] = {
        path = "ReplicatedStorage.Arrows",
        entries = {
            ["Arrow"] = {["Part"] = 1},
            ["Cerulean Drill"] = {["MeshPart"] = 1},
            ["Corrosive Arrow"] = {["Part"] = 1},
            ["Explosive Arrow"] = {["Part"] = 1},
            ["Fire Arrow"] = {["Part"] = 1},
            ["Flare Arrow"] = {["Part"] = 1},
            ["Fracturing Arrow"] = {["Part"] = 1},
            ["Grapple Arrow"] = {["Part"] = 1},
            ["Heavy Arrow"] = {["Part"] = 1},
            ["Ice Arrow"] = {["Part"] = 1},
            ["Magma Slime Arrow"] = {["Part"] = 1},
            ["Pink Slime Arrow"] = {["Part"] = 1},
            ["Scrap Arrow"] = {["Part"] = 1},
            ["Shock Arrow"] = {["Part"] = 1},
            ["Silver Arrow"] = {["Part"] = 1},
            ["Slime Arrow"] = {["Part"] = 1},
            ["Sludge Arrow"] = {["Part"] = 1},
            ["Sludge Bomb Arrow"] = {["Part"] = 1},
            ["Splitting Arrow"] = {["Part"] = 1},
        },
    },
    ["Accessories"] = {
        path = "ReplicatedStorage.Accessories",
        entries = {
            ["Acute Lens"] = {["MeshPart"] = 1},
            ["Adrenaline Ring"] = {["MeshPart"] = 1},
            ["Aggressive Alchemical Amulet"] = {["MeshPart"] = 1},
            ["Ammo Box"] = {["MeshPart"] = 1},
            ["Amulet of Alleviation"] = {["MeshPart"] = 1},
            ["Anima Fang"] = {["MeshPart"] = 1},
            ["Assassin Whetstone"] = {["MeshPart"] = 1},
            ["Attention Amulet"] = {["MeshPart"] = 1},
            ["Augmented Gel Quiver"] = {["MeshPart"] = 1},
            ["Azure Needle Talisman"] = {["MeshPart"] = 1},
            ["Azurebloom Bracelets"] = {["MeshPart"] = 1},
            ["Bandaid"] = {["MeshPart"] = 1},
            ["Battle Quiver"] = {["MeshPart"] = 1},
            ["Bear Clover"] = {["MeshPart"] = 1},
            ["Berserk Glove"] = {["MeshPart"] = 1},
            ["Black Belt"] = {["MeshPart"] = 1},
            ["Blood Chalice"] = {["MeshPart"] = 1},
            ["Bloody Tear"] = {["MeshPart"] = 1},
            ["Blue Needle Talisman"] = {["MeshPart"] = 1},
            ["Bouncy Bullets"] = {["MeshPart"] = 1},
            ["Bouncy Ring"] = {["MeshPart"] = 1},
            ["Brass Anklet"] = {["MeshPart"] = 1},
            ["Brilliant Cape"] = {["Part"] = 1},
            ["Cactus Fruit"] = {["UnionOperation"] = 1},
            ["Catalytic Coin"] = {["MeshPart"] = 1},
            ["Caustic Fang"] = {["MeshPart"] = 1},
            ["Celestial Ring"] = {["MeshPart"] = 1},
            ["Challenge Medal"] = {["MeshPart"] = 1},
            ["Chaos Brand"] = {["MeshPart"] = 1},
            ["Cloud Boots"] = {["MeshPart"] = 1},
            ["Cloud Glove"] = {["MeshPart"] = 1},
            ["Cloud Pendant"] = {["MeshPart"] = 1},
            ["Clouded Eyeglass"] = {["MeshPart"] = 1},
            ["Combo Glove"] = {["MeshPart"] = 1},
            ["Combustion Engine"] = {["MeshPart"] = 1},
            ["Compound Agent"] = {["MeshPart"] = 1},
            ["Congrat's Amulet"] = {["MeshPart"] = 1},
            ["Copper Gauntlet"] = {["MeshPart"] = 1},
            ["Copper Ring"] = {["MeshPart"] = 1},
            ["Corroded Scalpel"] = {["MeshPart"] = 1},
            ["Cosmic Conch"] = {["MeshPart"] = 1},
            ["Crazy Bullets"] = {["MeshPart"] = 1},
            ["Crimson Whetstone"] = {["MeshPart"] = 1},
            ["Cruel Caestus"] = {["MeshPart"] = 1},
            ["Curious Charcoal"] = {["MeshPart"] = 1},
            ["Cursed Doll"] = {["MeshPart"] = 1},
            ["Dagger Sheath"] = {["MeshPart"] = 1},
            ["Dancer's Necklace"] = {["MeshPart"] = 1},
            ["Decisive Glove"] = {["MeshPart"] = 1},
            ["Decoy Doll"] = {["MeshPart"] = 1},
            ["Delicate Bowstring"] = {["MeshPart"] = 1},
            ["Delicate Egg"] = {["MeshPart"] = 1},
            ["Demetal Bullets"] = {["MeshPart"] = 1},
            ["Diamond Ring"] = {["MeshPart"] = 1},
            ["Draining Stake"] = {["MeshPart"] = 1},
            ["Duelist's Glove"] = {["MeshPart"] = 1},
            ["Duelist's Ring"] = {["MeshPart"] = 1},
            ["Duplicitous Perfume"] = {["MeshPart"] = 1},
            ["Egg Shell"] = {["MeshPart"] = 1},
            ["Eggie Drone"] = {["Model"] = 1},
            ["Ego Gland"] = {["MeshPart"] = 1},
            ["Elemental Quiver"] = {["MeshPart"] = 1},
            ["Elite Gibberish"] = {["MeshPart"] = 1},
            ["Elite Shield"] = {["MeshPart"] = 1},
            ["Emerald Pendant"] = {["MeshPart"] = 1},
            ["Enlightened Gills"] = {["Model"] = 1},
            ["Entangler Vortex"] = {["MeshPart"] = 1},
            ["Ergonomic Glove"] = {["MeshPart"] = 1},
            ["Evil Flow"] = {["MeshPart"] = 1},
            ["Evil Mana Squid"] = {["Part"] = 1},
            ["Eyepatch"] = {["Part"] = 1},
            ["Fairy Figure"] = {["MeshPart"] = 1},
            ["Festering Soapstone"] = {["MeshPart"] = 1},
            ["Fetid Crabspawn"] = {["MeshPart"] = 1},
            ["Fiber Glass"] = {["MeshPart"] = 1},
            ["Fiery Stone"] = {["MeshPart"] = 1},
            ["Flameheart Amulet"] = {["MeshPart"] = 1},
            ["Foley Cloak"] = {["MeshPart"] = 1},
            ["Fragile Whetstone"] = {["MeshPart"] = 1},
            ["Freezeflame Gauntlet"] = {["MeshPart"] = 1},
            ["Frog Leg"] = {["MeshPart"] = 1},
            ["Frost Cone"] = {["MeshPart"] = 1},
            ["Frozen Gem"] = {["MeshPart"] = 1},
            ["Frying Pan"] = {["MeshPart"] = 1},
            ["Fused Tempest"] = {["MeshPart"] = 1},
            ["Gavel Ring"] = {["MeshPart"] = 1},
            ["Gel Quiver"] = {["MeshPart"] = 1},
            ["Gel Shield"] = {["MeshPart"] = 1},
            ["Glacial Belt"] = {["MeshPart"] = 1},
            ["Gold Ring"] = {["MeshPart"] = 1},
            ["Gorgon Talon"] = {["MeshPart"] = 1},
            ["Green Balloon"] = {["Part"] = 1},
            ["Gunpowder"] = {["MeshPart"] = 1},
            ["Hardboiled Shell"] = {["MeshPart"] = 1},
            ["Harmed Energy"] = {["MeshPart"] = 1},
            ["Heart of Gold"] = {["MeshPart"] = 1},
            ["Heart of Love"] = {["MeshPart"] = 1},
            ["Highway Cloak"] = {["MeshPart"] = 1},
            ["Hive Charm"] = {["MeshPart"] = 1},
            ["Hoplite's Brace"] = {["MeshPart"] = 1},
            ["Icy Tear"] = {["MeshPart"] = 1},
            ["Idol of Solitude"] = {["MeshPart"] = 1},
            ["Illustrious Charm"] = {["MeshPart"] = 1},
            ["Iron Fist"] = {["MeshPart"] = 1},
            ["Kai Blessing"] = {["Part"] = 1},
            ["Kai Wraps"] = {["MeshPart"] = 1},
            ["Keen Lens"] = {["MeshPart"] = 1},
            ["Kendo Beads"] = {["MeshPart"] = 1},
            ["Keris Charm"] = {["MeshPart"] = 1},
            ["Knight Talisman"] = {["MeshPart"] = 1},
            ["Kolis Charm"] = {["MeshPart"] = 1},
            ["Lantern"] = {["Model"] = 1},
            ["Lead Lasso"] = {["MeshPart"] = 1},
            ["Lighthouse Charm"] = {["MeshPart"] = 1},
            ["Lightning Rod"] = {["Part"] = 1},
            ["Magic Token"] = {["MeshPart"] = 1},
            ["Magnetic Oath"] = {["MeshPart"] = 1},
            ["Malady Medal"] = {["MeshPart"] = 1},
            ["Mana Cuff"] = {["MeshPart"] = 1},
            ["Mana Dissonance"] = {["MeshPart"] = 1},
            ["Mana Feather"] = {["MeshPart"] = 1},
            ["Mana Flint"] = {["MeshPart"] = 1},
            ["Mana Flux"] = {["MeshPart"] = 1},
            ["Mana Harmonizer"] = {["MeshPart"] = 1},
            ["Mana Heart"] = {["MeshPart"] = 1},
            ["Mana Powder"] = {["MeshPart"] = 1},
            ["Mana Squid"] = {["Part"] = 1},
            ["Martial Kata"] = {["MeshPart"] = 1},
            ["Mechanical Fishing Line"] = {["MeshPart"] = 1},
            ["Megaton Pendant"] = {["MeshPart"] = 1},
            ["Midas Bullets"] = {["MeshPart"] = 1},
            ["Mini Squid"] = {["Part"] = 1},
            ["Mini Urchin"] = {["MeshPart"] = 1},
            ["Minion Merger"] = {["MeshPart"] = 1},
            ["Mirror Shield"] = {["MeshPart"] = 1},
            ["Mithril Bracelet"] = {["MeshPart"] = 1},
            ["Mondo Ring"] = {["MeshPart"] = 1},
            ["Monk Beads"] = {["MeshPart"] = 1},
            ["Mysterious Charm"] = {["MeshPart"] = 1},
            ["Nazar"] = {["MeshPart"] = 1},
            ["Nerd Glasses"] = {["Part"] = 1},
            ["Nimble Lens"] = {["MeshPart"] = 1},
            ["Nimbus Pendant"] = {["MeshPart"] = 1},
            ["Oni Fang"] = {["MeshPart"] = 1},
            ["Order Cloak"] = {["Model"] = 1},
            ["Outlaw Glasses"] = {["Part"] = 1},
            ["Overflow Scalpel"] = {["MeshPart"] = 1},
            ["Parry Manual"] = {["MeshPart"] = 1},
            ["Payback Brace"] = {["MeshPart"] = 1},
            ["Piercing Bullets"] = {["MeshPart"] = 1},
            ["Pink Gel Cartridge"] = {["MeshPart"] = 1},
            ["Pirate Bracelet"] = {["MeshPart"] = 1},
            ["Pirate Earrings"] = {["MeshPart"] = 1},
            ["Pistol Pop Pellets"] = {["MeshPart"] = 1},
            ["Polarity Shield"] = {["MeshPart"] = 1},
            ["Power Bracelet"] = {["MeshPart"] = 1},
            ["Power Glove"] = {["MeshPart"] = 1},
            ["Power Locket"] = {["MeshPart"] = 1},
            ["Primal Seal"] = {["MeshPart"] = 1},
            ["Pro's Glove"] = {["MeshPart"] = 1},
            ["Pro's Ring"] = {["MeshPart"] = 1},
            ["Pumpkaestus"] = {["UnionOperation"] = 1},
            ["Purebloom Soapstone"] = {["MeshPart"] = 1},
            ["Pureheart"] = {["MeshPart"] = 1},
            ["Pushy Glove"] = {["MeshPart"] = 1},
            ["Quick Powder"] = {["MeshPart"] = 1},
            ["Quickloader"] = {["MeshPart"] = 1},
            ["Rallying Warhorn"] = {["Model"] = 1},
            ["Ranger Emblem"] = {["MeshPart"] = 1},
            ["Red Aglet"] = {["MeshPart"] = 1},
            ["Red Needle Talisman"] = {["MeshPart"] = 1},
            ["Repugnant Lure"] = {["MeshPart"] = 1},
            ["Resonant Amulet"] = {["MeshPart"] = 1},
            ["Retaliatory Quiver"] = {["MeshPart"] = 1},
            ["Rotten Trowel"] = {["MeshPart"] = 1},
            ["Royal Amulet"] = {["MeshPart"] = 1},
            ["Royal Antenna"] = {["MeshPart"] = 1},
            ["Rubber Band"] = {["MeshPart"] = 1},
            ["Ruby Pendant"] = {["MeshPart"] = 1},
            ["Runner Boots"] = {["MeshPart"] = 1},
            ["Rusty Spoon"] = {["MeshPart"] = 1},
            ["Sacred Stone"] = {["MeshPart"] = 1},
            ["Sandpod Antenna"] = {["MeshPart"] = 1},
            ["Sanguine Ring"] = {["MeshPart"] = 1},
            ["Scented Necklace"] = {["MeshPart"] = 1},
            ["Scrap Shield"] = {["MeshPart"] = 1},
            ["Scrounger Gloves"] = {["MeshPart"] = 1},
            ["Sea Breeze Amulet"] = {["MeshPart"] = 1},
            ["Shades"] = {["Part"] = 1},
            ["Sharktooth Necklace"] = {["MeshPart"] = 1},
            ["Shiver Stone"] = {["MeshPart"] = 1},
            ["Shock Bullets"] = {["MeshPart"] = 1},
            ["Shutter Shades"] = {["Part"] = 1},
            ["Sick Tricks Sash"] = {["MeshPart"] = 1},
            ["Sidearm"] = {["MeshPart"] = 1},
            ["Silent Powder"] = {["MeshPart"] = 1},
            ["Silver Bullets"] = {["MeshPart"] = 1},
            ["Silver Ring"] = {["MeshPart"] = 1},
            ["Smoke Bomb"] = {["MeshPart"] = 1},
            ["Sneaky Bandana"] = {["Part"] = 1},
            ["Sniper Lens"] = {["MeshPart"] = 1},
            ["Sniper Scope"] = {["MeshPart"] = 1},
            ["Snowstep Boots"] = {["MeshPart"] = 1},
            ["Soul Fragment"] = {["Part"] = 1},
            ["Spark Scale"] = {["MeshPart"] = 1},
            ["Spore Essence"] = {["Part"] = 1},
            ["Spritely Rose"] = {["MeshPart"] = 1},
            ["Stained Glass Shield"] = {["MeshPart"] = 1},
            ["Stalwart Whetstone"] = {["MeshPart"] = 1},
            ["Stilts"] = {["Part"] = 1},
            ["Stoic Bowstring"] = {["MeshPart"] = 1},
            ["Storm Boots"] = {["MeshPart"] = 1},
            ["Strike Bracelet"] = {["MeshPart"] = 1},
            ["Summon Flint"] = {["MeshPart"] = 1},
            ["Sun Medallion"] = {["MeshPart"] = 1},
            ["Super Runner Boots"] = {["Part"] = 1},
            ["Supercritical Battery"] = {["MeshPart"] = 1},
            ["Swarm Ring"] = {["MeshPart"] = 1},
            ["Switchback Charm"] = {["MeshPart"] = 1},
            ["Tectonic Trudged Treads"] = {["MeshPart"] = 1},
            ["Thief Earrings"] = {["MeshPart"] = 1},
            ["Thief King Cloak"] = {["MeshPart"] = 1},
            ["Thief Pendant"] = {["MeshPart"] = 1},
            ["Thorn Ring"] = {["MeshPart"] = 1},
            ["Titan Brace"] = {["MeshPart"] = 1},
            ["Trenchcoat"] = {["Part"] = 1},
            ["Triage Band"] = {["MeshPart"] = 1},
            ["Twisted Technique"] = {["Part"] = 1},
            ["Unharmed Energy"] = {["MeshPart"] = 1},
            ["Venom Bullets"] = {["MeshPart"] = 1},
            ["Vim Kit"] = {["MeshPart"] = 1},
            ["Viper Fang"] = {["MeshPart"] = 1},
            ["Vision Goggles"] = {["Part"] = 1},
            ["Voiceless Mask"] = {["Model"] = 1},
            ["Volatile Oil"] = {["MeshPart"] = 1},
            ["Vord Wraps"] = {["Part"] = 1},
            ["Warrior Brace"] = {["MeshPart"] = 1},
            ["Warrior Emblem"] = {["MeshPart"] = 1},
            ["Wayward Chime"] = {["MeshPart"] = 1},
            ["Weak Armor Wax"] = {["MeshPart"] = 1},
            ["Wicker Wreath"] = {["MeshPart"] = 1},
            ["Windman's Cloak"] = {["Model"] = 1},
            ["Winter Scarf"] = {["Part"] = 1},
            ["Wise Eyeglass"] = {["MeshPart"] = 1},
            ["Wooden Caestus"] = {["MeshPart"] = 1},
            ["Workshop Quiver"] = {["MeshPart"] = 1},
            ["Yellow Aglet"] = {["MeshPart"] = 1},
        },
    },
    ["Armors"] = {
        path = "ReplicatedStorage.Armors",
        entries = {
            ["Archer"] = {["Folder"] = 1},
            ["Artillery Officer"] = {["Folder"] = 1},
            ["Assassin"] = {["Folder"] = 1},
            ["Bandit"] = {["Folder"] = 1},
            ["Blue Toga"] = {["Folder"] = 1},
            ["Boiler"] = {["Folder"] = 1},
            ["Butler"] = {["Folder"] = 1},
            ["Cardinal"] = {["Folder"] = 1},
            ["Chaos Cultist"] = {["Folder"] = 1},
            ["Clerick Robes"] = {["Folder"] = 1},
            ["Clever"] = {["Folder"] = 1},
            ["Copper Mech"] = {["Folder"] = 1},
            ["Default"] = {["Folder"] = 1},
            ["Definite Article"] = {["Folder"] = 1},
            ["Diver"] = {["Folder"] = 1},
            ["Elite Knight"] = {["Folder"] = 1},
            ["Ephemeral"] = {["Folder"] = 1},
            ["Expert"] = {["Folder"] = 1},
            ["Familiar Clothes"] = {["Folder"] = 1},
            ["Fight Knight"] = {["Folder"] = 1},
            ["Flame Mage"] = {["Folder"] = 1},
            ["Frost Coat"] = {["Folder"] = 1},
            ["Green Toga"] = {["Folder"] = 1},
            ["Gunslinger"] = {["Folder"] = 1},
            ["Husk"] = {["Folder"] = 1},
            ["Kai Warrior"] = {["Folder"] = 1},
            ["Kiramisu Robes"] = {["Folder"] = 1},
            ["Knight"] = {["Folder"] = 1},
            ["Leather Mage"] = {["Folder"] = 1},
            ["Leather Ranger"] = {["Folder"] = 1},
            ["Liar"] = {["Folder"] = 1},
            ["Malachite Knight"] = {["Folder"] = 1},
            ["Maliketh"] = {["Folder"] = 1},
            ["Martial Kai Gi"] = {["Folder"] = 1},
            ["Mercenary"] = {["Folder"] = 1},
            ["Mime"] = {["Folder"] = 1},
            ["Muk Ranger"] = {["Folder"] = 1},
            ["Nice"] = {["Folder"] = 1},
            ["Night Count"] = {["Folder"] = 1},
            ["Overseer"] = {["Folder"] = 1},
            ["Patchwork"] = {["Folder"] = 1},
            ["Pirate Captain"] = {["Folder"] = 1},
            ["Pit Fighter"] = {["Folder"] = 1},
            ["Prophet"] = {["Folder"] = 1},
            ["Pumpkin Costume"] = {["Folder"] = 1},
            ["Ragged"] = {["Folder"] = 1},
            ["Recital"] = {["Folder"] = 1},
            ["Red Mist"] = {["Folder"] = 1},
            ["Red Toga"] = {["Folder"] = 1},
            ["Rockwondo Robes"] = {["Folder"] = 1},
            ["Rogue"] = {["Folder"] = 1},
            ["Sailor"] = {["Folder"] = 1},
            ["Scarecrow"] = {["Folder"] = 1},
            ["Shadow"] = {["Folder"] = 1},
            ["Showstopper"] = {["Folder"] = 1},
            ["Smart"] = {["Folder"] = 1},
            ["Smart2"] = {["Folder"] = 1},
            ["Snow Wanderer"] = {["Folder"] = 1},
            ["Sorrow"] = {["Folder"] = 1},
            ["Suit"] = {["Folder"] = 1},
            ["Sunbreaker"] = {["Folder"] = 1},
            ["Thief"] = {["Folder"] = 1},
            ["Trashcan"] = {["Folder"] = 1},
            ["Tuxedo"] = {["Folder"] = 1},
            ["Unfinished Tapestry"] = {["Folder"] = 1},
            ["Viking"] = {["Folder"] = 1},
            ["Viridian Brawler"] = {["Folder"] = 1},
            ["Wanderer"] = {["Folder"] = 1},
            ["Witch"] = {["Folder"] = 1},
            ["Workshop"] = {["Folder"] = 1},
        },
    },
    ["Helmets"] = {
        path = "ReplicatedStorage.Helmets",
        entries = {
            ["Angler Hat"] = {["Accessory"] = 1},
            ["Applehead"] = {["Accessory"] = 1},
            ["Archer Hat"] = {["Accessory"] = 1},
            ["Archmage Cap"] = {["Hat"] = 1},
            ["Artist's Mandorla"] = {["Accessory"] = 1},
            ["Badb's Fez"] = {["Accessory"] = 1},
            ["Baghead"] = {["Accessory"] = 1},
            ["Bandana"] = {["Accessory"] = 1},
            ["Bell Saint's Mask"] = {["Accessory"] = 1},
            ["Beret"] = {["Accessory"] = 1},
            ["Braincoral Visage"] = {["Accessory"] = 1},
            ["Carnival Cap"] = {["Accessory"] = 1},
            ["Charred Helmet"] = {["Accessory"] = 1},
            ["Chef Hat"] = {["Accessory"] = 1},
            ["Clerick Hat"] = {["Accessory"] = 1},
            ["Clockhead"] = {["Accessory"] = 1},
            ["Coppervision"] = {["Accessory"] = 1},
            ["Cowboy Hat"] = {["Accessory"] = 1},
            ["Cuphead"] = {["Accessory"] = 1},
            ["Dante"] = {["Accessory"] = 1},
            ["Desert King Helmet"] = {["Accessory"] = 1},
            ["Diver Hood"] = {["Hat"] = 1},
            ["Diving Helmet"] = {["Hat"] = 1},
            ["Doubt"] = {["Accessory"] = 1},
            ["Durag"] = {["Hat"] = 1},
            ["Ean Headdress"] = {["Accessory"] = 1},
            ["Elite Helmet"] = {["Accessory"] = 1},
            ["Empyrean Helmet"] = {["Accessory"] = 1},
            ["Fallman's Mask"] = {["Accessory"] = 1},
            ["Familiar Hair"] = {["Accessory"] = 1},
            ["Fedora"] = {["Accessory"] = 1},
            ["Firewall Guardian"] = {["Accessory"] = 1},
            ["Frost Knight Helm"] = {["Accessory"] = 1},
            ["Golden Knight Helmet"] = {["Hat"] = 1},
            ["Harrowing Marrow"] = {["Accessory"] = 1},
            ["Head of the Democan"] = {["Accessory"] = 1},
            ["Horned Helmet"] = {["Accessory"] = 1},
            ["Ice Crown"] = {["Accessory"] = 1},
            ["Indicator"] = {["Accessory"] = 1},
            ["Jester Cap"] = {["Accessory"] = 1},
            ["Jolly Hat"] = {["Accessory"] = 1},
            ["Knight Helmet"] = {["Hat"] = 1},
            ["Leather Wizard Hat"] = {["Accessory"] = 1},
            ["Legend's Cauldron"] = {["Accessory"] = 1},
            ["Lightless Cavalier"] = {["Accessory"] = 1},
            ["Magic Fire Cap"] = {["Accessory"] = 1},
            ["Malachite Mantle"] = {["Accessory"] = 1},
            ["Maliketh Helmet"] = {["Accessory"] = 1},
            ["Martial Headband"] = {["Accessory"] = 1},
            ["Mining Helmet"] = {["Accessory"] = 1},
            ["Mithril Viking Helmet"] = {["Accessory"] = 1},
            ["Muk Chrysalid"] = {["Accessory"] = 1},
            ["Mummy Wraps"] = {["Accessory"] = 1},
            ["Mushroom Cap"] = {["Accessory"] = 1},
            ["Night Cap"] = {["Accessory"] = 1},
            ["Ninja Mask"] = {["Accessory"] = 1},
            ["Oval Lostmask"] = {["Accessory"] = 1},
            ["Overseer Mask"] = {["Accessory"] = 1},
            ["Party Hat"] = {["Accessory"] = 1},
            ["Pawn"] = {["Accessory"] = 1},
            ["Pigmask"] = {["Accessory"] = 1},
            ["Pilgrim Hat"] = {["Accessory"] = 1},
            ["Pirate Hat"] = {["Accessory"] = 1},
            ["Pooch Hat"] = {["Accessory"] = 1},
            ["Prism Crown"] = {["Accessory"] = 1},
            ["Pumpkinhead"] = {["Accessory"] = 1},
            ["Red Fish Mosaic"] = {["Accessory"] = 1},
            ["Rogue Hood"] = {["Accessory"] = 1},
            ["Royal Crown"] = {["Accessory"] = 1},
            ["Sailor Hat"] = {["Accessory"] = 1},
            ["Sand Warrior"] = {["Accessory"] = 1},
            ["Sandpod Crown"] = {["Accessory"] = 1},
            ["Sandpod Helmet"] = {["Accessory"] = 1},
            ["Scarecrow Hat"] = {["Accessory"] = 1},
            ["Slimehead"] = {["Accessory"] = 1},
            ["Snow Mask"] = {["Accessory"] = 1},
            ["Snow Wanderer Hood"] = {["Accessory"] = 1},
            ["Straw Hat"] = {["Accessory"] = 1},
            ["Teapot"] = {["Accessory"] = 1},
            ["Tektite Helmet"] = {["Accessory"] = 1},
            ["The Bulwark"] = {["Accessory"] = 1},
            ["Thief Crown"] = {["Accessory"] = 1},
            ["Top Hat"] = {["Accessory"] = 1},
            ["Traffic Cone"] = {["Hat"] = 1},
            ["Trash Lid"] = {["Accessory"] = 1},
            ["Treepiece"] = {["Accessory"] = 1},
            ["Triangle Lostmask"] = {["Accessory"] = 1},
            ["Tuba"] = {["Accessory"] = 1},
            ["Verdant Hood"] = {["Accessory"] = 1},
            ["Viking Helmet"] = {["Hat"] = 1},
            ["Warrior's Crown"] = {["Accessory"] = 1},
            ["Whirlphones"] = {["Accessory"] = 1},
            ["Witch Hat"] = {["Accessory"] = 1},
        },
    },
    ["Materials"] = {
        path = "ReplicatedStorage.Materials",
        entries = {
            ["Abyssal Marrow"] = {["MeshPart"] = 1},
            ["Alga Trout"] = {["MeshPart"] = 1},
            ["Ancient Gear"] = {["MeshPart"] = 1},
            ["Anglerfish"] = {["MeshPart"] = 1},
            ["Apple"] = {["Part"] = 1},
            ["Arcane Essence"] = {["MeshPart"] = 1},
            ["Arch Energy"] = {["MeshPart"] = 1},
            ["Arctic Tuna"] = {["MeshPart"] = 1},
            ["Blabbermouth"] = {["MeshPart"] = 1},
            ["Black Amber Shard"] = {["MeshPart"] = 1},
            ["Black Pearl"] = {["MeshPart"] = 1},
            ["Black Slime"] = {["MeshPart"] = 1},
            ["Blood Gem"] = {["MeshPart"] = 1},
            ["Blue Berry"] = {["Part"] = 1},
            ["Blue Keycard"] = {["MeshPart"] = 1},
            ["Blue Slime"] = {["MeshPart"] = 1},
            ["Brass"] = {["Part"] = 1},
            ["Breakfast Teabag"] = {["MeshPart"] = 1},
            ["Broken Lever Piece"] = {["Part"] = 1},
            ["Bronze"] = {["Part"] = 1},
            ["Bud Carapace"] = {["MeshPart"] = 1},
            ["Candy"] = {["MeshPart"] = 1},
            ["Cannoned Salmon"] = {["MeshPart"] = 1},
            ["Catacombs Key"] = {["MeshPart"] = 1},
            ["Catfish"] = {["MeshPart"] = 1},
            ["Chaos Essence"] = {["MeshPart"] = 1},
            ["Charm Gem"] = {["MeshPart"] = 1},
            ["Cheese Coin"] = {["MeshPart"] = 1},
            ["Choccy Bean"] = {["Part"] = 1},
            ["Chromite"] = {["Part"] = 1},
            ["Ciel Dust"] = {["MeshPart"] = 1},
            ["Cloth"] = {["Part"] = 1},
            ["Coconut"] = {["Part"] = 1},
            ["Coiled Hokra"] = {["MeshPart"] = 1},
            ["Converging Shards"] = {["MeshPart"] = 1},
            ["Copper"] = {["Part"] = 1},
            ["Cosmic Calf"] = {["MeshPart"] = 1},
            ["Cube"] = {["Part"] = 1},
            ["Daedalus Chip"] = {["MeshPart"] = 1},
            ["Dark Gem"] = {["MeshPart"] = 1},
            ["Darksteel"] = {["Part"] = 1},
            ["Deepwell Jellyfish"] = {["MeshPart"] = 1},
            ["Demetal"] = {["Part"] = 1},
            ["Diamond"] = {["Part"] = 1},
            ["Eangran Feather"] = {["MeshPart"] = 1},
            ["Earthen Rites"] = {["MeshPart"] = 1},
            ["Emerald"] = {["Part"] = 1},
            ["Entropy Needle"] = {["MeshPart"] = 1},
            ["Explosive Gem"] = {["MeshPart"] = 1},
            ["Fire Gem"] = {["MeshPart"] = 1},
            ["Flounder"] = {["MeshPart"] = 1},
            ["Foul Patch"] = {["MeshPart"] = 1},
            ["Fringemetal"] = {["Part"] = 1},
            ["Frost Gem"] = {["MeshPart"] = 1},
            ["Frozen Fish"] = {["MeshPart"] = 1},
            ["Garden Jellyfish"] = {["MeshPart"] = 1},
            ["Gelatinous Sludge"] = {["MeshPart"] = 1},
            ["Gemini Eye"] = {["MeshPart"] = 1},
            ["Glacial Spine"] = {["MeshPart"] = 1},
            ["Gold Dust"] = {["MeshPart"] = 1},
            ["Grease Glob"] = {["MeshPart"] = 1},
            ["Great Redfeather"] = {["MeshPart"] = 1},
            ["Green Keycard"] = {["MeshPart"] = 1},
            ["Green Slime"] = {["MeshPart"] = 1},
            ["Green Teabag"] = {["MeshPart"] = 1},
            ["Hallowed Silver"] = {["MeshPart"] = 1},
            ["Holographic Schematics"] = {["MeshPart"] = 1},
            ["Hysteria Lump"] = {["MeshPart"] = 1},
            ["Icarus Chip"] = {["MeshPart"] = 1},
            ["Iridescent Shard"] = {["MeshPart"] = 1},
            ["Iron"] = {["Part"] = 1},
            ["Iron Coin"] = {["MeshPart"] = 1},
            ["Jewelfish"] = {["MeshPart"] = 1},
            ["Koi"] = {["MeshPart"] = 1},
            ["Lance Fragment"] = {["MeshPart"] = 1},
            ["Legion Key"] = {["MeshPart"] = 1},
            ["Lemon"] = {["UnionOperation"] = 1},
            ["Lifesalt"] = {["Part"] = 1},
            ["Light Gem"] = {["MeshPart"] = 1},
            ["Lightning Gem"] = {["MeshPart"] = 1},
            ["Lilicod"] = {["MeshPart"] = 1},
            ["Lime"] = {["UnionOperation"] = 1},
            ["Lingering Reagent"] = {["MeshPart"] = 1},
            ["Lionworm Hide"] = {["MeshPart"] = 1},
            ["Lost Wax"] = {["MeshPart"] = 1},
            ["Luan Reed"] = {["MeshPart"] = 1},
            ["Magma Scale"] = {["MeshPart"] = 1},
            ["Magma Slime"] = {["MeshPart"] = 1},
            ["Magnetic Eye"] = {["MeshPart"] = 1},
            ["Malachite"] = {["Part"] = 1},
            ["Member's Keycard"] = {["MeshPart"] = 1},
            ["Millennium Module"] = {["MeshPart"] = 1},
            ["Mimic Wax"] = {["MeshPart"] = 1},
            ["Mithril"] = {["Part"] = 1},
            ["Mudfish"] = {["MeshPart"] = 1},
            ["Muk Chitin"] = {["MeshPart"] = 1},
            ["Murk Tusk"] = {["MeshPart"] = 1},
            ["Muted Tulip"] = {["MeshPart"] = 1},
            ["Novacrystal"] = {["Part"] = 1},
            ["Onyx"] = {["Part"] = 1},
            ["Orange"] = {["Part"] = 1},
            ["Oyster"] = {["MeshPart"] = 1},
            ["Painted Carp"] = {["MeshPart"] = 1},
            ["Paper Scrap"] = {["MeshPart"] = 1},
            ["Pearl"] = {["MeshPart"] = 1},
            ["Pebble Core"] = {["MeshPart"] = 1},
            ["Pink Ship Lure"] = {["Part"] = 1},
            ["Pink Slime"] = {["MeshPart"] = 1},
            ["Plum"] = {["Part"] = 1},
            ["Polar Fur"] = {["Part"] = 1},
            ["Poseidi"] = {["MeshPart"] = 1},
            ["Prairie Rose"] = {["MeshPart"] = 1},
            ["Pufferfish"] = {["MeshPart"] = 1},
            ["Pure Essence"] = {["MeshPart"] = 1},
            ["Purebloom"] = {["MeshPart"] = 1},
            ["Radiant Trout"] = {["MeshPart"] = 1},
            ["Rage Berry"] = {["Part"] = 1},
            ["Raspberry"] = {["Part"] = 1},
            ["Rat Token"] = {["MeshPart"] = 1},
            ["Raw Meat"] = {["MeshPart"] = 1},
            ["Red Berry"] = {["Part"] = 1},
            ["Red Keycard"] = {["MeshPart"] = 1},
            ["Rockolio"] = {["MeshPart"] = 1},
            ["Ruby"] = {["Part"] = 1},
            ["Rusty Key"] = {["MeshPart"] = 1},
            ["Salmon"] = {["MeshPart"] = 1},
            ["Salt Eel"] = {["MeshPart"] = 1},
            ["Sand Sac"] = {["MeshPart"] = 1},
            ["Sapphire"] = {["Part"] = 1},
            ["Scrap Metal"] = {["Part"] = 1},
            ["Sea Bass"] = {["MeshPart"] = 1},
            ["Secret Spore"] = {["Part"] = 1},
            ["Sewer Cheese"] = {["MeshPart"] = 1},
            ["Ship Cannon"] = {["Part"] = 1},
            ["Ship Propeller"] = {["Part"] = 1},
            ["Ship Thruster"] = {["Part"] = 1},
            ["Shrimp"] = {["MeshPart"] = 1},
            ["Silver"] = {["Part"] = 1},
            ["Sinister Fruit"] = {["Part"] = 1},
            ["Sky Mark"] = {["MeshPart"] = 1},
            ["Spectral Essence"] = {["MeshPart"] = 1},
            ["Speeding Ticket"] = {["MeshPart"] = 1},
            ["Splash Powder"] = {["MeshPart"] = 1},
            ["Squid"] = {["MeshPart"] = 1},
            ["Starfish"] = {["MeshPart"] = 1},
            ["Starshore Schematics"] = {["MeshPart"] = 1},
            ["Starswept Treasure"] = {["MeshPart"] = 1},
            ["Steeped Scale"] = {["MeshPart"] = 1},
            ["Stone"] = {["Part"] = 1},
            ["Stoneflower"] = {["MeshPart"] = 1},
            ["Storm Chitin"] = {["MeshPart"] = 1},
            ["Straw"] = {["Part"] = 1},
            ["Sugar"] = {["MeshPart"] = 1},
            ["Sulfur"] = {["Part"] = 1},
            ["Sunbell"] = {["MeshPart"] = 1},
            ["Sunken Tapestry"] = {["MeshPart"] = 1},
            ["Swamp Apple"] = {["Part"] = 1},
            ["Tangerini Larynx"] = {["MeshPart"] = 1},
            ["The Bradan"] = {["MeshPart"] = 1},
            ["Thornking"] = {["MeshPart"] = 1},
            ["Tin"] = {["Part"] = 1},
            ["Titanium"] = {["Part"] = 1},
            ["Unrefined Tektite"] = {["MeshPart"] = 1},
            ["Venom Gland"] = {["MeshPart"] = 1},
            ["Viking Horn Fragment"] = {["Part"] = 1},
            ["Warped Steel"] = {["MeshPart"] = 1},
            ["Whirlrubber"] = {["Part"] = 1},
            ["Wood"] = {["Part"] = 1},
            ["Yellow Jelly"] = {["MeshPart"] = 1},
            ["Yoke"] = {["MeshPart"] = 1},
            ["Zinc"] = {["Part"] = 1},
        },
    },
    ["Tools"] = {
        path = "ReplicatedStorage.Tools",
        entries = {
            [".50 Cal"] = {["Tool"] = 1},
            ["A Very Old Sword"] = {["Tool"] = 1},
            ["Acrid Longbow"] = {["Tool"] = 1},
            ["Advanced Rod"] = {["Tool"] = 1},
            ["Air Gun"] = {["Tool"] = 1},
            ["Anchor"] = {["Tool"] = 1},
            ["Another Gunner"] = {["Tool"] = 1},
            ["Arcane Musket"] = {["Tool"] = 1},
            ["Archaxe"] = {["Tool"] = 1},
            ["Ardorblade"] = {["Tool"] = 1},
            ["Avenger Axe"] = {["Tool"] = 1},
            ["Azure Pinwheel"] = {["Tool"] = 1},
            ["Azure Rocket"] = {["Tool"] = 1},
            ["Bag of Gems"] = {["Tool"] = 1},
            ["Banjo"] = {["Tool"] = 1},
            ["Bear Flute"] = {["Tool"] = 1},
            ["Bear Vuvuzela"] = {["Tool"] = 1},
            ["Bell Saint's Chime"] = {["Tool"] = 1},
            ["Berried Cleaver"] = {["Tool"] = 1},
            ["Bigfish Gauntlet"] = {["Tool"] = 1},
            ["Black Blade"] = {["Tool"] = 1},
            ["Black Ice"] = {["Tool"] = 1},
            ["Black Stiletto"] = {["Tool"] = 1},
            ["Blacksword"] = {["Tool"] = 1},
            ["Blade of Pilgrammed"] = {["Tool"] = 1},
            ["Blaster"] = {["Tool"] = 1},
            ["Blizzard Greataxe"] = {["Tool"] = 1},
            ["Blizzard Greatbow"] = {["Tool"] = 1},
            ["Blood Claw"] = {["Tool"] = 1},
            ["Blood Vial"] = {["Tool"] = 1},
            ["Bloodtwin"] = {["Tool"] = 1},
            ["Blowpipe"] = {["Tool"] = 1},
            ["Blunderbuss"] = {["Tool"] = 1},
            ["Bone Claws"] = {["Tool"] = 1},
            ["Bosca"] = {["Tool"] = 1},
            ["Boulder Beholder"] = {["Tool"] = 1},
            ["Boulderblades"] = {["Tool"] = 1},
            ["Brain Barrier"] = {["Tool"] = 1},
            ["Brain Brawl"] = {["Tool"] = 1},
            ["Brass Bow"] = {["Tool"] = 1},
            ["Broken Greatsword"] = {["Tool"] = 1},
            ["Bronze Greatsword"] = {["Tool"] = 1},
            ["Bronze Pickaxe"] = {["Tool"] = 1},
            ["Bronze Sword"] = {["Tool"] = 1},
            ["Bundle of Faux Wax"] = {["Tool"] = 1},
            ["Bundle of Tempered Calx"] = {["Tool"] = 1},
            ["Burger Basher"] = {["Tool"] = 1},
            ["Buster Sword"] = {["Tool"] = 1},
            ["Cannon"] = {["Tool"] = 1},
            ["Captain's Whistle"] = {["Tool"] = 1},
            ["Catatome"] = {["Tool"] = 1},
            ["Ceremonial Greatblade"] = {["Tool"] = 1},
            ["Champion's Bow"] = {["Tool"] = 1},
            ["Champion's Gladius"] = {["Tool"] = 1},
            ["Chaos Recorder"] = {["Tool"] = 1},
            ["Chromatic Greatsword"] = {["Tool"] = 1},
            ["Clerick Tome"] = {["Tool"] = 1},
            ["Clever Tome"] = {["Tool"] = 1},
            ["Coffinhilt"] = {["Tool"] = 1},
            ["Coffinlock"] = {["Tool"] = 1},
            ["Compass"] = {["Tool"] = 1},
            ["Cool Wrench"] = {["Tool"] = 1},
            ["Copper Crystal"] = {["Tool"] = 1},
            ["Crabhand"] = {["Tool"] = 1},
            ["Creepy Claw"] = {["Tool"] = 1},
            ["Crossbow"] = {["Tool"] = 1},
            ["Crude Club"] = {["Tool"] = 1},
            ["Crystalspine"] = {["Tool"] = 1},
            ["Curse Stone"] = {["Tool"] = 1},
            ["Cutlass"] = {["Tool"] = 1},
            ["Daedalus Shot"] = {["Tool"] = 1},
            ["Decaying Eclipse"] = {["Tool"] = 1},
            ["Deep Sea Tome"] = {["Tool"] = 1},
            ["Demetal Greatbow"] = {["Tool"] = 1},
            ["Demetal Maul"] = {["Tool"] = 1},
            ["Demetal Sword"] = {["Tool"] = 1},
            ["Demetal Wand"] = {["Tool"] = 1},
            ["Don Pampura"] = {["Tool"] = 1},
            ["Dreamdust Flask"] = {["Tool"] = 1},
            ["Dual Bosca"] = {["Tool"] = 1},
            ["Dune Offering"] = {["Tool"] = 1},
            ["EGGMG"] = {["Tool"] = 1},
            ["Egg"] = {["Tool"] = 1},
            ["Egg of Pain"] = {["Tool"] = 1},
            ["Egrek Fire"] = {["Tool"] = 1},
            ["Electrofork"] = {["Tool"] = 1},
            ["Electrolute"] = {["Tool"] = 1},
            ["Elf Blade"] = {["Tool"] = 1},
            ["Elite Chime"] = {["Tool"] = 1},
            ["Elite Greatshield"] = {["Tool"] = 1},
            ["Empyrean Maul"] = {["Tool"] = 1},
            ["Eventide"] = {["Tool"] = 1},
            ["Evil Needle"] = {["Tool"] = 1},
            ["Executioner's Greatsword"] = {["Tool"] = 1},
            ["Eye Vuvuzela"] = {["Tool"] = 1},
            ["Feral Scimitar"] = {["Tool"] = 1},
            ["Fishing Rod"] = {["Tool"] = 1},
            ["Flamebrand"] = {["Tool"] = 1},
            ["Flintlock"] = {["Tool"] = 1},
            ["Fringemetal Battleaxe"] = {["Tool"] = 1},
            ["Funky Driftlander"] = {["Tool"] = 1},
            ["Gemini Blade"] = {["Tool"] = 1},
            ["Gemstone Pickaxe"] = {["Tool"] = 1},
            ["Gilbert"] = {["Tool"] = 1},
            ["Gilded Greatsword"] = {["Tool"] = 1},
            ["Glider"] = {["Tool"] = 1},
            ["Glubber"] = {["Tool"] = 1},
            ["Glue Mittens"] = {["Tool"] = 1},
            ["Golden Age"] = {["Tool"] = 1},
            ["Grand Prix"] = {["Tool"] = 1},
            ["Graphite Lance"] = {["Tool"] = 1},
            ["Gravetree"] = {["Tool"] = 1},
            ["Green Gloves"] = {["Tool"] = 1},
            ["Guiding Diamond"] = {["Tool"] = 1},
            ["Halberd"] = {["Tool"] = 1},
            ["Handy Hammer"] = {["Tool"] = 1},
            ["Harpoon"] = {["Tool"] = 1},
            ["Haunted Scythe"] = {["Tool"] = 1},
            ["Icaro Wing"] = {["Tool"] = 1},
            ["Icedagger"] = {["Tool"] = 1},
            ["Icicle"] = {["Tool"] = 1},
            ["Icicle Rod"] = {["Tool"] = 1},
            ["Icy Flute"] = {["Tool"] = 1},
            ["Infested Spear"] = {["Tool"] = 1},
            ["Iron Battleaxe"] = {["Tool"] = 1},
            ["Iron Bow"] = {["Tool"] = 1},
            ["Iron Dagger"] = {["Tool"] = 1},
            ["Iron Greatsword"] = {["Tool"] = 1},
            ["Iron Pickaxe"] = {["Tool"] = 1},
            ["Iron Spear"] = {["Tool"] = 1},
            ["Iron Sword"] = {["Tool"] = 1},
            ["Ithaca"] = {["Tool"] = 1},
            ["Kai Fist"] = {["Tool"] = 1},
            ["Kaismith Hammer"] = {["Tool"] = 1},
            ["Kitchen Knife"] = {["Tool"] = 1},
            ["Knight's Glaive"] = {["Tool"] = 1},
            ["Kod Kendo"] = {["Tool"] = 1},
            ["Ladle"] = {["Tool"] = 1},
            ["Laser Rapier"] = {["Tool"] = 1},
            ["Lemonade"] = {["Tool"] = 1},
            ["Little Feather"] = {["Tool"] = 1},
            ["Lorcan's Invitation"] = {["Tool"] = 1},
            ["Lostmasks"] = {["Tool"] = 1},
            ["Lunar Phase"] = {["Tool"] = 1},
            ["Lute"] = {["Tool"] = 1},
            ["Machine Gun 2"] = {["Tool"] = 1},
            ["Magic Branch"] = {["Tool"] = 1},
            ["Magic Clipboard"] = {["Tool"] = 1},
            ["Magma Shackles"] = {["Tool"] = 1},
            ["Magma Shotgun"] = {["Tool"] = 1},
            ["Magnetic Pickaxe"] = {["Tool"] = 1},
            ["Maimed Cudgel"] = {["Tool"] = 1},
            ["Malachite Buster"] = {["Tool"] = 1},
            ["Mana Blade"] = {["Tool"] = 1},
            ["Megaton Maul"] = {["Tool"] = 1},
            ["Mephisosceles"] = {["Tool"] = 1},
            ["Metacrab Termina"] = {["Tool"] = 1},
            ["Meteor Buster"] = {["Tool"] = 1},
            ["Millennium Cannon"] = {["Tool"] = 1},
            ["Millennium Saw"] = {["Tool"] = 1},
            ["Minigun"] = {["Tool"] = 1},
            ["Mithril Bow"] = {["Tool"] = 1},
            ["Mithril Spear"] = {["Tool"] = 1},
            ["Mithril Sword"] = {["Tool"] = 1},
            ["Mithril Wand"] = {["Tool"] = 1},
            ["Mor Teslabow"] = {["Tool"] = 1},
            ["Mortal Blade"] = {["Tool"] = 1},
            ["Museum Brochure"] = {["Tool"] = 1},
            ["Musket"] = {["Tool"] = 1},
            ["Nagakiba"] = {["Tool"] = 1},
            ["Nightshard"] = {["Tool"] = 1},
            ["Normal Claw"] = {["Tool"] = 1},
            ["Normal Crystal"] = {["Tool"] = 1},
            ["North Star"] = {["Tool"] = 1},
            ["Nos Dywyll"] = {["Tool"] = 1},
            ["Noxious Mortar"] = {["Tool"] = 1},
            ["Old Pickaxe"] = {["Tool"] = 1},
            ["Old Sword"] = {["Tool"] = 1},
            ["Owl Lyre"] = {["Tool"] = 1},
            ["Owl Thorn"] = {["Tool"] = 1},
            ["Owl's Straight Sword"] = {["Tool"] = 1},
            ["Owl's Tanto"] = {["Tool"] = 1},
            ["Oxide Bloom"] = {["Tool"] = 1},
            ["Oxide Longsword"] = {["Tool"] = 1},
            ["Peluche"] = {["Tool"] = 1},
            ["Phoenix Staff"] = {["Tool"] = 1},
            ["Pi Gun"] = {["Tool"] = 1},
            ["Pitch Dagger"] = {["Tool"] = 1},
            ["Pocket Mirror"] = {["Tool"] = 1},
            ["Prime Brand"] = {["Tool"] = 1},
            ["Prime Scepter"] = {["Tool"] = 1},
            ["Prism Bow"] = {["Tool"] = 1},
            ["Prism Lance"] = {["Tool"] = 1},
            ["Prism Staff"] = {["Tool"] = 1},
            ["Pristine Rake"] = {["Tool"] = 1},
            ["Pro Dagger"] = {["Tool"] = 1},
            ["Purple Fang"] = {["Tool"] = 1},
            ["Rafae's Dagger"] = {["Tool"] = 1},
            ["Rainmaker"] = {["Tool"] = 1},
            ["Rat Flute"] = {["Tool"] = 1},
            ["Ratboy Handgun"] = {["Tool"] = 1},
            ["Red Powerfists"] = {["Tool"] = 1},
            ["Redkind"] = {["Tool"] = 1},
            ["Revolver"] = {["Tool"] = 1},
            ["Rib Snapper"] = {["Tool"] = 1},
            ["Rifle"] = {["Tool"] = 1},
            ["Rockwondo"] = {["Tool"] = 1},
            ["Rod of Kings"] = {["Tool"] = 1},
            ["Rusty Bell"] = {["Tool"] = 1},
            ["Sacred Page"] = {["Tool"] = 1},
            ["Sand Wand"] = {["Tool"] = 1},
            ["Sandpod Spear"] = {["Tool"] = 1},
            ["Sandy Flute"] = {["Tool"] = 1},
            ["Scarebow"] = {["Tool"] = 1},
            ["Scavenger Shotgun"] = {["Tool"] = 1},
            ["Scrap Chakram"] = {["Tool"] = 1},
            ["Scrap Lance"] = {["Tool"] = 1},
            ["Scrap Longsword"] = {["Tool"] = 1},
            ["Scrap Sickle"] = {["Tool"] = 1},
            ["Seer Smartgun"] = {["Tool"] = 1},
            ["Serpent Scepter"] = {["Tool"] = 1},
            ["Shock Marauder Egg"] = {["Tool"] = 1},
            ["Shotel"] = {["Tool"] = 1},
            ["Shovel"] = {["Tool"] = 1},
            ["Shredder"] = {["Tool"] = 1},
            ["Shroomerang"] = {["Tool"] = 1},
            ["Sigil of Blades"] = {["Tool"] = 1},
            ["Silver Axe"] = {["Tool"] = 1},
            ["Silver Rapier"] = {["Tool"] = 1},
            ["Silver Repeater"] = {["Tool"] = 1},
            ["Sinister Dagger"] = {["Tool"] = 1},
            ["Six Shooter"] = {["Tool"] = 1},
            ["Slime Hammer"] = {["Tool"] = 1},
            ["Smart Stem Staff"] = {["Tool"] = 1},
            ["Smashing Pumpkin"] = {["Tool"] = 1},
            ["Snowflurry"] = {["Tool"] = 1},
            ["Snowshatters"] = {["Tool"] = 1},
            ["Sound Staff"] = {["Tool"] = 1},
            ["Spore Staff"] = {["Tool"] = 1},
            ["Sporeshot"] = {["Tool"] = 1},
            ["Spyglass"] = {["Tool"] = 1},
            ["Squid Blaster"] = {["Tool"] = 1},
            ["Star Shatterer"] = {["Tool"] = 1},
            ["Stormcutter"] = {["Tool"] = 1},
            ["Stormwaker"] = {["Tool"] = 1},
            ["Summoner's Staff"] = {["Tool"] = 1},
            ["Sundowners"] = {["Tool"] = 1},
            ["Sunyata"] = {["Tool"] = 1},
            ["Swordfish"] = {["Tool"] = 1},
            ["Tainted Flower"] = {["Tool"] = 1},
            ["Tanto"] = {["Tool"] = 1},
            ["Teddy"] = {["Tool"] = 1},
            ["Tektite Arc"] = {["Tool"] = 1},
            ["Tektite Ballista"] = {["Tool"] = 1},
            ["Tektite Crusher"] = {["Tool"] = 1},
            ["Teleport"] = {["Tool"] = 1},
            ["Temple"] = {["Tool"] = 1},
            ["The Big Cheese"] = {["Tool"] = 1},
            ["The Jade Twin"] = {["Tool"] = 1},
            ["The Rot"] = {["Tool"] = 1},
            ["The Rot, Their Chaos"] = {["Tool"] = 1},
            ["Throwing Glove"] = {["Tool"] = 1},
            ["Tinned Calamity"] = {["Tool"] = 1},
            ["Tome"] = {["Tool"] = 1},
            ["Torch"] = {["Tool"] = 1},
            ["Torn Autograph"] = {["Tool"] = 1},
            ["Trident"] = {["Tool"] = 1},
            ["Triplex Bow"] = {["Tool"] = 1},
            ["True Megaton Maul"] = {["Tool"] = 1},
            ["Twigclaws"] = {["Tool"] = 1},
            ["Twisted Cage"] = {["Tool"] = 1},
            ["Umibozu"] = {["Tool"] = 1},
            ["Unstable Crystal"] = {["Tool"] = 1},
            ["Viking Axe"] = {["Tool"] = 1},
            ["Vine Wand"] = {["Tool"] = 1},
            ["Vuvuzela"] = {["Tool"] = 1},
            ["Wayfinder"] = {["Tool"] = 1},
            ["Whytkind"] = {["Tool"] = 1},
            ["Wicked Junk Spellbook"] = {["Tool"] = 1},
            ["Wicked Limb"] = {["Tool"] = 1},
            ["Wild Flute"] = {["Tool"] = 1},
            ["Windforce"] = {["Tool"] = 1},
            ["Winter Flute"] = {["Tool"] = 1},
            ["Womp Womp"] = {["Tool"] = 1},
            ["Wooden Bow"] = {["Tool"] = 1},
            ["Wooden Dagger"] = {["Tool"] = 1},
            ["Zap Antenna"] = {["Tool"] = 1},
            ["Zombie Staff"] = {["Tool"] = 1},
        },
    },
    ["Techniques"] = {
        path = "ReplicatedStorage.Techniques",
        entries = {
            ["Amber Aegis"] = {["MeshPart"] = 1},
            ["Arrow Rain"] = {["MeshPart"] = 1},
            ["Azure Firecrackers"] = {["Model"] = 1},
            ["Bell Saint Style"] = {["MeshPart"] = 1},
            ["Boom Shells"] = {["Model"] = 1},
            ["Brainstorm"] = {["MeshPart"] = 1},
            ["Colossal Upheaval"] = {["MeshPart"] = 1},
            ["Corvid Kick"] = {["MeshPart"] = 1},
            ["Cuckoo Charge"] = {["MeshPart"] = 1},
            ["Dagger Throw"] = {["MeshPart"] = 1},
            ["Dark Heal"] = {["MeshPart"] = 1},
            ["Darkspin Arts"] = {["Model"] = 1},
            ["Deadeye"] = {["Part"] = 1},
            ["Duelist's Dagger"] = {["Model"] = 1},
            ["Elite Guard"] = {["MeshPart"] = 1},
            ["Giantslayer"] = {["MeshPart"] = 1},
            ["Great Tackle"] = {["MeshPart"] = 1},
            ["Inheritance"] = {["MeshPart"] = 1},
            ["Ivory Anklet"] = {["MeshPart"] = 1},
            ["Magic Chalk"] = {["Model"] = 1},
            ["Magnet Pulsar"] = {["Model"] = 1},
            ["Magnetic Upheaval"] = {["MeshPart"] = 1},
            ["Monarch Claws"] = {["MeshPart"] = 1},
            ["Occult Arts"] = {["Model"] = 1},
            ["Scrap Nailgun"] = {["MeshPart"] = 1},
            ["Serpent Style"] = {["Model"] = 1},
            ["Shock Valve"] = {["MeshPart"] = 1},
            ["Smokebomb"] = {["MeshPart"] = 1},
            ["Solidus"] = {["MeshPart"] = 1},
            ["Sonic Boom"] = {["Model"] = 1},
            ["Spectral Shot"] = {["MeshPart"] = 1},
            ["Spiral Dig"] = {["MeshPart"] = 1},
            ["Spreadshot"] = {["MeshPart"] = 1},
            ["Tidal Technique"] = {["MeshPart"] = 1},
            ["Tidestep"] = {["MeshPart"] = 1},
            ["Twisted Technique"] = {["MeshPart"] = 1},
            ["Upheaval"] = {["MeshPart"] = 1},
        },
    },
    ["Skills"] = {
        path = "ReplicatedStorage.Skills",
        entries = {
            ["Berrywraith"] = {["ModuleScript"] = 1},
            ["Cat"] = {["ModuleScript"] = 1},
            ["Climbmaster"] = {["ModuleScript"] = 1},
            ["Collector"] = {["ModuleScript"] = 1},
            ["Command"] = {["ModuleScript"] = 1},
            ["CreepyScream"] = {["ModuleScript"] = 1},
            ["Dashmaster"] = {["ModuleScript"] = 1},
            ["Fire"] = {["ModuleScript"] = 1},
            ["Frostwalker"] = {["ModuleScript"] = 1},
            ["Ice"] = {["ModuleScript"] = 1},
            ["Jumpmaster"] = {["ModuleScript"] = 1},
            ["Kaimaster"] = {["ModuleScript"] = 1},
            ["Morline"] = {["ModuleScript"] = 1},
            ["Mushroom"] = {["ModuleScript"] = 1},
            ["Reinforce"] = {["ModuleScript"] = 1},
            ["Skeleton"] = {["ModuleScript"] = 1},
            ["Superhero"] = {["ModuleScript"] = 1},
            ["Tacet"] = {["ModuleScript"] = 1},
            ["TimeSkip"] = {["ModuleScript"] = 1},
            ["Vampire"] = {["ModuleScript"] = 1},
        },
    },
    ["Remotes"] = {
        path = "ReplicatedStorage.Remotes",
        entries = {
            ["Admin"] = {["RemoteEvent"] = 1},
            ["AimPoll"] = {["UnreliableRemoteEvent"] = 1},
            ["AntiThief"] = {["RemoteEvent"] = 1},
            ["Armor"] = {["RemoteEvent"] = 1},
            ["AttackWarning"] = {["RemoteEvent"] = 1},
            ["Backpack"] = {["RemoteEvent"] = 1},
            ["Bank"] = {["RemoteFunction"] = 1},
            ["Block"] = {["RemoteEvent"] = 1},
            ["Blood"] = {["UnreliableRemoteEvent"] = 1},
            ["Boat"] = {["RemoteEvent"] = 1},
            ["BulletHole"] = {["RemoteEvent"] = 1},
            ["Buy"] = {["RemoteFunction"] = 1},
            ["Cauldron"] = {["RemoteFunction"] = 1},
            ["Chat"] = {["RemoteEvent"] = 1},
            ["ClientEffect"] = {["UnreliableRemoteEvent"] = 1},
            ["CronoWin"] = {["RemoteEvent"] = 1},
            ["DamageIndicator"] = {["UnreliableRemoteEvent"] = 1},
            ["DrinkUp"] = {["UnreliableRemoteEvent"] = 1},
            ["Duel"] = {["RemoteEvent"] = 1},
            ["Dye"] = {["RemoteEvent"] = 1},
            ["Emote"] = {["RemoteEvent"] = 1},
            ["Erase"] = {["RemoteEvent"] = 1},
            ["ExplosionHole"] = {["UnreliableRemoteEvent"] = 1},
            ["Flag"] = {["RemoteEvent"] = 1},
            ["ForceZone"] = {["RemoteEvent"] = 1},
            ["Forge"] = {["RemoteEvent"] = 1},
            ["Gem"] = {["RemoteEvent"] = 1},
            ["GetAim"] = {["RemoteFunction"] = 1},
            ["GetMouse"] = {["RemoteFunction"] = 1},
            ["GoldChest"] = {["RemoteFunction"] = 1},
            ["Guild"] = {["RemoteEvent"] = 1},
            ["GuildFilter"] = {["RemoteFunction"] = 1},
            ["Hair"] = {["RemoteEvent"] = 1},
            ["HidePrompt"] = {["RemoteEvent"] = 1},
            ["HitEffect"] = {["UnreliableRemoteEvent"] = 1},
            ["Hitmarker"] = {["UnreliableRemoteEvent"] = 1},
            ["LevelUp"] = {["UnreliableRemoteEvent"] = 1},
            ["LoadData"] = {["RemoteFunction"] = 1},
            ["LoadedIn"] = {["RemoteEvent"] = 1},
            ["Loadout"] = {["RemoteEvent"] = 1},
            ["Loot"] = {["RemoteEvent"] = 1},
            ["Meal"] = {["RemoteFunction"] = 1},
            ["Message"] = {["RemoteEvent"] = 1},
            ["Mirror"] = {["RemoteEvent"] = 1},
            ["MobHealth"] = {["UnreliableRemoteEvent"] = 1},
            ["Mount"] = {["UnreliableRemoteEvent"] = 1},
            ["NewZone"] = {["BindableEvent"] = 1},
            ["Notify"] = {["RemoteEvent"] = 1},
            ["Parry"] = {["UnreliableRemoteEvent"] = 1},
            ["Party"] = {["RemoteEvent"] = 1},
            ["Pattern"] = {["RemoteEvent"] = 1},
            ["PlrTouche"] = {["UnreliableRemoteEvent"] = 1},
            ["PlrToucheOld"] = {["RemoteEvent"] = 1},
            ["PrepareTool"] = {["RemoteFunction"] = 1},
            ["QuestStart"] = {["RemoteEvent"] = 1},
            ["QuestUpdate"] = {["RemoteEvent"] = 1},
            ["Reforge"] = {["RemoteFunction"] = 1},
            ["RemoveVelocity"] = {["RemoteEvent"] = 1},
            ["Request"] = {["RemoteEvent"] = 1},
            ["ResetButton"] = {["RemoteEvent"] = 1},
            ["Roll"] = {["RemoteEvent"] = 1},
            ["SaveNotify"] = {["RemoteEvent"] = 1},
            ["ScreenShake"] = {["UnreliableRemoteEvent"] = 1},
            ["ScreenZoom"] = {["UnreliableRemoteEvent"] = 1},
            ["Sell"] = {["RemoteEvent"] = 1},
            ["Settings"] = {["RemoteEvent"] = 1},
            ["Skill"] = {["RemoteEvent"] = 1},
            ["SkillKey"] = {["RemoteEvent"] = 1},
            ["SkillObtain"] = {["RemoteEvent"] = 1},
            ["SkillServer"] = {["BindableEvent"] = 1},
            ["SkillTree"] = {["RemoteEvent"] = 1},
            ["SoundFade"] = {["UnreliableRemoteEvent"] = 1},
            ["SpeedBoost"] = {["RemoteEvent"] = 1},
            ["Storage"] = {["RemoteEvent"] = 1},
            ["TechniqueObtain"] = {["RemoteEvent"] = 1},
            ["Timer"] = {["RemoteEvent"] = 1},
            ["Touche"] = {["RemoteEvent"] = 1},
            ["Tween"] = {["UnreliableRemoteEvent"] = 1},
            ["UpgradeItem"] = {["RemoteFunction"] = 1},
            ["UseData"] = {["RemoteFunction"] = 1},
        },
    },
    ["Workspace NPCs"] = {
        path = "Workspace.NPCs",
        entries = {
            ["Abraska"] = {["Model"] = 1},
            ["Archer"] = {["Model"] = 1},
            ["Art"] = {["Model"] = 1},
            ["BOONDA"] = {["Model"] = 1},
            ["Bailiff"] = {["Model"] = 1},
            ["Black Cat"] = {["Model"] = 1},
            ["Bookshelf"] = {["Model"] = 1},
            ["Capillus"] = {["Model"] = 1},
            ["Captorio"] = {["Model"] = 1},
            ["Chembus"] = {["Model"] = 1},
            ["Damascus"] = {["Model"] = 1},
            ["Davis"] = {["Model"] = 1},
            ["Dock"] = {["Model"] = 4},
            ["Door"] = {["Model"] = 1},
            ["Dracus"] = {["Model"] = 1},
            ["Elusive Statue"] = {["Model"] = 1},
            ["Elusive Statue 2"] = {["Model"] = 1},
            ["Entropy"] = {["Model"] = 1},
            ["Fang"] = {["Model"] = 1},
            ["Farlami"] = {["Model"] = 1},
            ["Father McKendrick"] = {["Model"] = 1},
            ["Fimbul"] = {["Model"] = 1},
            ["Friendly Witch"] = {["Model"] = 1},
            ["Ganbu"] = {["Model"] = 1},
            ["Garth"] = {["Model"] = 1},
            ["Gelanor"] = {["Model"] = 1},
            ["Gerald"] = {["Model"] = 1},
            ["Gladstone"] = {["Model"] = 1},
            ["Gloucester"] = {["Model"] = 1},
            ["Gorlan"] = {["Model"] = 1},
            ["Harry"] = {["Model"] = 1},
            ["Hibbalons"] = {["Model"] = 1},
            ["Hobo"] = {["Model"] = 1},
            ["Hugh"] = {["Model"] = 1},
            ["Humblert"] = {["Model"] = 1},
            ["Illusive Statue"] = {["Model"] = 1},
            ["Jared"] = {["Model"] = 1},
            ["Joe"] = {["Model"] = 1},
            ["Josh"] = {["Model"] = 1},
            ["Journal"] = {["Model"] = 3},
            ["Kai Guy"] = {["Model"] = 1},
            ["Kennit"] = {["Model"] = 1},
            ["Kinglond"] = {["Model"] = 1},
            ["Lebrony"] = {["Model"] = 1},
            ["Lorgan"] = {["Model"] = 1},
            ["Lumber Jack"] = {["Model"] = 1},
            ["Lunge"] = {["Model"] = 1},
            ["MANAGER SUPREME"] = {["Model"] = 1},
            ["Mela"] = {["Model"] = 1},
            ["Mischevious Red"] = {["Part"] = 1},
            ["Nebraska"] = {["Model"] = 1},
            ["Pwnsalot"] = {["Model"] = 1},
            ["Sailord"] = {["Model"] = 1},
            ["Sailord's Brother"] = {["Model"] = 1},
            ["Sandpod"] = {["Model"] = 1},
            ["Scary Spirit"] = {["Model"] = 1},
            ["Scott"] = {["Model"] = 1},
            ["Shrine Voyage"] = {["Model"] = 1},
            ["Sign"] = {["Model"] = 14},
            ["Simon"] = {["Model"] = 1},
            ["Skeleton O'Myers"] = {["Model"] = 1},
            ["Skrillex"] = {["Model"] = 1},
            ["Smelty"] = {["Model"] = 1},
            ["Sniper"] = {["Model"] = 1},
            ["Swashbuckler"] = {["Model"] = 1},
            ["Taron"] = {["Model"] = 1},
            ["Teller"] = {["Model"] = 1},
            ["Teron"] = {["Model"] = 1},
            ["The Duke of Rocks"] = {["Model"] = 1},
            ["The Real Hunter"] = {["Model"] = 1},
            ["Thief King"] = {["Model"] = 1},
            ["Toll Troll"] = {["Model"] = 1},
            ["Trinks"] = {["Model"] = 1},
            ["UYRDRSSUYU6"] = {["Model"] = 1},
            ["Ulf"] = {["Model"] = 1},
            ["Venerable Statue"] = {["Model"] = 1},
            ["Verdant"] = {["Model"] = 1},
            ["Verdant's Note"] = {["Model"] = 1},
            ["Vergil"] = {["Model"] = 1},
            ["Vigilante"] = {["Model"] = 1},
            ["W.D. Wingding"] = {["Model"] = 1},
            ["Windfon"] = {["Model"] = 1},
            ["Zarion"] = {["Model"] = 1},
        },
    },
    ["Workspace Map"] = {
        path = "Workspace.Map",
        entries = {
            ["AutumnIsland"] = {["Model"] = 1},
            ["Barn"] = {["Folder"] = 1},
            ["Barrier"] = {["Part"] = 8},
            ["Beach"] = {["Folder"] = 1},
            ["BearIsland"] = {["Model"] = 1},
            ["BlackenedIsland"] = {["Model"] = 1},
            ["BossIsland"] = {["Model"] = 1},
            ["Bunker"] = {["Folder"] = 1},
            ["Carnival"] = {["Folder"] = 1},
            ["Catacombs"] = {["Folder"] = 1},
            ["Cauldron"] = {["Model"] = 11},
            ["Choir"] = {["Folder"] = 1},
            ["Cloud"] = {["MeshPart"] = 6},
            ["CloudCity"] = {["Folder"] = 1},
            ["CloudWilds"] = {["Folder"] = 1},
            ["CobaltCave"] = {["Folder"] = 1},
            ["CobaltCavern"] = {["Model"] = 1},
            ["ColdCliff"] = {["Folder"] = 1},
            ["Crimson"] = {["Folder"] = 1},
            ["DancerIsland"] = {["Folder"] = 1},
            ["DeepDesert"] = {["Folder"] = 1},
            ["Denest"] = {["Folder"] = 1},
            ["DreamDesert"] = {["Folder"] = 1},
            ["EastOOB"] = {["Model"] = 1},
            ["ExplosiveBarrel"] = {["Model"] = 2},
            ["FactoryApproach"] = {["Folder"] = 1},
            ["Field"] = {["Model"] = 1},
            ["ForceField"] = {["Part"] = 24},
            ["Forest"] = {["Folder"] = 1},
            ["GalvarIsland"] = {["Model"] = 1},
            ["Golem"] = {["Model"] = 2},
            ["Hideout"] = {["Folder"] = 1},
            ["IceCave"] = {["Folder"] = 1},
            ["IceWorld"] = {["Folder"] = 1},
            ["Island"] = {["Model"] = 2},
            ["KaiBattlegrounds"] = {["Model"] = 1},
            ["KaiHomeland"] = {["Folder"] = 1},
            ["KaiIsland"] = {["Folder"] = 1},
            ["Lab"] = {["Folder"] = 1},
            ["Landfill"] = {["Folder"] = 1},
            ["Lighthouse"] = {["Folder"] = 1},
            ["Lodge"] = {["Folder"] = 1},
            ["LowerFactory"] = {["Folder"] = 1},
            ["Marsh"] = {["Folder"] = 1},
            ["Monastery"] = {["Folder"] = 1},
            ["Mountain"] = {["Folder"] = 1},
            ["MushButtons"] = {["Folder"] = 1},
            ["Mushroom"] = {["Model"] = 3},
            ["MysteryDoor"] = {["Model"] = 1},
            ["MysteryStore"] = {["Folder"] = 1},
            ["NBarrier"] = {["Part"] = 1},
            ["NorthOOB"] = {["Model"] = 1},
            ["NorthSea"] = {["Folder"] = 1},
            ["OOBRocks"] = {["Model"] = 1},
            ["OldFartTarget"] = {["Part"] = 1},
            ["PaintedWorld"] = {["Folder"] = 1},
            ["Paintings"] = {["Folder"] = 1},
            ["Palace"] = {["Folder"] = 1},
            ["Part"] = {["Part"] = 20},
            ["Pitfall"] = {["Part"] = 1},
            ["Pogo"] = {["Folder"] = 1},
            ["PoopIsland"] = {["Folder"] = 1},
            ["Prairie"] = {["Folder"] = 1},
            ["PrairieVillage"] = {["Folder"] = 1},
            ["RhubarbVoid"] = {["Model"] = 1},
            ["SailordIsland"] = {["Model"] = 1},
            ["Savanna"] = {["Folder"] = 1},
            ["Sea"] = {["Model"] = 1},
            ["SeaBox"] = {["Model"] = 1},
            ["SinisterSea"] = {["Folder"] = 1},
            ["SkyMirror"] = {["Model"] = 1},
            ["Swamp"] = {["Folder"] = 1},
            ["TailfishIsland"] = {["Model"] = 1},
            ["Temple"] = {["Model"] = 1},
            ["TowerIsland"] = {["Model"] = 1},
            ["TroopyRuins"] = {["Model"] = 1},
            ["Underground"] = {["Folder"] = 1},
            ["UpperFactory"] = {["Folder"] = 1},
            ["Volcano"] = {["Folder"] = 1},
        },
    },
}
-- END GENERATED REFERENCE DATA

-- State Variables
local AutoShootEnabled = false
local SelectedArrows = {}
local ArrowIndex = 1
local SelectedMode = "Assist [NPC]"
local ShootDelay = 0
local CurrentTargetName = "None"
local KaiDodgeEnabled = false
local CooldownRemoverConnection = nil
local CooldownStatusConnection = nil
local CooldownToggleEnabled = false
local CooldownToggleConnection = nil
local MultiStatusConnection = nil
local SelectedCooldowns = {"TechniqueCooldown"}
local SelectedCooldownSet = {TechniqueCooldown = true}
local InspectedPlayer = nil
local PlayerDropdown = nil
local DepositEnabled = false
local GodModeEnabled = false
local GodModeDelay = 0.325
local GodModeKiraEnabled = false
local RollLoopGeneration = 0
local SelectedRollVariants = {"Normal", "Dive"}
local RollVariantIndex = 1
local AutoParryEnabled = false
local AutoParryGeneration = 0
local AutoParryHold = 0.01
local AutoParryGap = 0.05
local AutoParryPingAdjustment = true
local AutoParryPing = nil
local SelectedArmorStat = nil
local ArmorStatDropdown = nil
local ArmorStatLiveLabel = nil
local StatusChangerEnabled = false
local StatusChangerValue = 999
local StatusChangerLabel = nil
local AttackCDEnabled = false

-- All Pilgrammed cooldowns
local AllCooldowns = {
    "HeavyCooldown", "RangedCooldown", "RangedReload",
    "TechniqueCooldown", "AttackCooldown", "BuffCooldown",
    "ArmorCooldown", "HelmetCooldown", "IdolCooldown",
    "ChaliceCooldown", "BlessingCooldown", "CloudedCooldown",
    "JumpCooldown", "CactusCooldown", "MagicMelodyCooldown",
    "SunCooldown", "BolsterCooldown", "BloodthirstCooldown",
    "TenacityCooldown", "OutlawCooldown", "TrickyCooldown",
}

-- Live data is authoritative for actions. The embedded snapshot is for reference only.
local ArrowList = {}
local ArrowDropdown = nil
local function RefreshArrows()
    local folder = ReplicatedStorage:FindFirstChild("Arrows")
    local names = {}
    if folder then
        for _, arrow in ipairs(folder:GetChildren()) do
            table.insert(names, arrow.Name)
        end
    end
    table.sort(names)
    ArrowList = names
    SelectedArrows = #names > 0 and {names[1]} or {}
    ArrowIndex = 1
end
RefreshArrows()

local function GetNextArrow()
    if #SelectedArrows == 0 then return nil end
    local arrow = SelectedArrows[ArrowIndex]
    ArrowIndex = (ArrowIndex % #SelectedArrows) + 1
    return arrow
end

-- NPC DIALOG
local DialogMap = {}
local DialogNames = {}
local SearchQuery = ""
local NPCDropdown = nil
local NPCCountLabel = nil

local function ScanNPCs()
    DialogMap = {}
    DialogNames = {}
    -- Only live prompts can be triggered; ReplicatedStorage contains templates.
    local npcFolder = Workspace:FindFirstChild("NPCs")
    if not npcFolder then return end
    for _, item in ipairs(npcFolder:GetDescendants()) do
        if item.Name == "DialogClick" and item:IsA("ProximityPrompt") then
            local part = item.Parent
            local npc = part and part.Parent
            if npc and not DialogMap[npc.Name] then
                DialogMap[npc.Name] = item
                table.insert(DialogNames, npc.Name)
            end
        end
    end
    table.sort(DialogNames)
end

ScanNPCs()

local SelectedDialogNPC = DialogNames[1] or nil

local function GetFilteredNames()
    if SearchQuery == "" then return DialogNames end
    local filtered = {}
    for _, name in pairs(DialogNames) do
        if name:lower():find(SearchQuery:lower(), 1, true) then
            table.insert(filtered, name)
        end
    end
    return filtered
end

-- STATUS WATCHERS
-- Keep both the parent and child connections so toggles do not leak listeners.
local function Disconnect(connection)
    if connection then connection:Disconnect() end
end

local function StartCooldownRemover()
    Disconnect(CooldownRemoverConnection)
    Disconnect(CooldownStatusConnection)
    local function hook(statuses)
        Disconnect(CooldownStatusConnection)
        local current = statuses:FindFirstChild("RangedCooldown")
        if current then current:Destroy() end
        CooldownStatusConnection = statuses.ChildAdded:Connect(function(status)
            if AutoShootEnabled and status.Name == "RangedCooldown" then status:Destroy() end
        end)
    end
    local statuses = LP:FindFirstChild("Statuses")
    if statuses then hook(statuses) end
    CooldownRemoverConnection = LP.ChildAdded:Connect(function(child)
        if child.Name == "Statuses" then hook(child) end
    end)
end

local function StopCooldownRemover()
    Disconnect(CooldownRemoverConnection)
    Disconnect(CooldownStatusConnection)
    CooldownRemoverConnection = nil
    CooldownStatusConnection = nil
end

local function StartMultiCooldownRemover()
    Disconnect(CooldownToggleConnection)
    Disconnect(MultiStatusConnection)
    local function hook(statuses)
        Disconnect(MultiStatusConnection)
        for _, status in ipairs(statuses:GetChildren()) do
            if SelectedCooldownSet[status.Name] then status:Destroy() end
        end
        MultiStatusConnection = statuses.ChildAdded:Connect(function(status)
            if CooldownToggleEnabled and SelectedCooldownSet[status.Name] then status:Destroy() end
        end)
    end
    local statuses = LP:FindFirstChild("Statuses")
    if statuses then hook(statuses) end
    CooldownToggleConnection = LP.ChildAdded:Connect(function(child)
        if child.Name == "Statuses" then hook(child) end
    end)
end

local function StopMultiCooldownRemover()
    Disconnect(CooldownToggleConnection)
    Disconnect(MultiStatusConnection)
    CooldownToggleConnection = nil
    MultiStatusConnection = nil
end

-- Resolve against the live tree on each use, validating the snapshot's class.
local function GetRemote(name)
    local definitions = ReferenceData.Remotes and ReferenceData.Remotes.entries
    local classes = definitions and definitions[name]
    local folder = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = folder and folder:FindFirstChild(name)
    if not remote or not classes or not classes[remote.ClassName] then return nil end
    return remote
end

-- BUILD ITEM STRING
local function BuildItemString(valueObj)
    if not valueObj then return "None" end
    local ok, value = pcall(function() return valueObj.Value end)
    local val = ok and value ~= nil and tostring(value) or ""
    if val == "" then val = "None" end
    local enchant = valueObj:GetAttribute("Enchant")
    if enchant ~= nil and tostring(enchant) ~= "" then return tostring(enchant) .. " " .. val end
    return val
end

-- PLAYER LIST
local function GetPlayerList()
    local list = {}
    for _, p in pairs(Players:GetPlayers()) do
        table.insert(list, p.Name)
    end
    table.sort(list)
    return list
end

-- ARMOR STATS
local function GetArmorStatNames()
    local names = {}
    local armorStats = LP:FindFirstChild("ArmorStats")
    if armorStats then
        for _, child in pairs(armorStats:GetChildren()) do
            table.insert(names, child.Name)
        end
        table.sort(names)
    end
    return names
end

-- TARGET FINDER: NPC
local function GetClosestNPC()
    local closest = nil
    local dist = 200
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
    local WorkspaceMobs = Workspace:FindFirstChild("Mobs")
    if not WorkspaceMobs then return nil end
    for _, item in pairs(WorkspaceMobs:GetDescendants()) do
        if item:IsA("Humanoid") and item.Parent:IsA("Model") then
            local mobModel = item.Parent
            if not Players:GetPlayerFromCharacter(mobModel) and item.Health > 0 then
                local root = mobModel:FindFirstChild("HumanoidRootPart") or mobModel:FindFirstChild("OldRootPart")
                if root then
                    local d = (char.HumanoidRootPart.Position - root.Position).Magnitude
                    if d < dist then dist = d closest = root end
                end
            end
        end
    end
    return closest
end

-- TARGET FINDER: Player
local function GetClosestPlayer()
    local closest = nil
    local dist = 200
    local char = LP.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LP then
            local targetChar = player.Character
            if targetChar then
                local hum = targetChar:FindFirstChildOfClass("Humanoid")
                local root = targetChar:FindFirstChild("HumanoidRootPart")
                if hum and root and hum.Health > 0 then
                    local d = (char.HumanoidRootPart.Position - root.Position).Magnitude
                    if d < dist then dist = d closest = root end
                end
            end
        end
    end
    return closest
end

local function GetEquippedBow()
    local char = LP.Character
    if not char then return nil end
    for _, tool in pairs(char:GetChildren()) do
        if tool:IsA("Tool") and tool:FindFirstChild("Shoot") then
            return tool
        end
    end
    return nil
end

-- FAKE ITEMS
local function FakeItems()
    local total = 0
    local folderMap = {
        {rs = "Accessories", player = "Accessories"},
        {rs = "Helmets",     player = "Helmets"},
        {rs = "Armors",      player = "Armors"},
    }
    for _, map in pairs(folderMap) do
        local rsFolder = ReplicatedStorage:FindFirstChild(map.rs)
        local playerFolder = LP:FindFirstChild(map.player)
        if rsFolder and playerFolder then
            for _, item in pairs(rsFolder:GetChildren()) do
                if not playerFolder:FindFirstChild(item.Name) then
                    local bv = Instance.new("BoolValue")
                    bv.Name = item.Name
                    bv.Value = true
                    bv.Parent = playerFolder
                    total += 1
                end
            end
        end
    end
    return total
end

-- STATUS COOLDOWN CHANGER
local function RunStatusChanger()
    task.spawn(function()
        while StatusChangerEnabled do
            pcall(function()
                local statuses = LP:FindFirstChild("Statuses")
                if statuses then
                    for _, child in pairs(statuses:GetChildren()) do
                        pcall(function() child.Value = StatusChangerValue end)
                    end
                end
            end)
            task.wait(0)
        end
    end)
end

-- =====================
--       COMBAT TAB
-- =====================
local MainTab = Window:CreateTab("Combat", 4483362458)

MainTab:CreateToggle({
   Name = "Master Auto-Shoot",
   CurrentValue = false,
   Flag = "AutoShoot",
   Callback = function(Value)
      AutoShootEnabled = Value
      if AutoShootEnabled then
          StartCooldownRemover()
          task.spawn(function()
              while AutoShootEnabled do
                  local Bow = GetEquippedBow()
                  local TargetPos = nil
                  local Character = LP.Character
                  if Character and Bow then
                      if SelectedMode == "Assist [NPC]" then
                          local target = GetClosestNPC()
                          if target then
                              TargetPos = target.Position
                              CurrentTargetName = target.Parent.Name
                          else
                              TargetPos = nil
                              CurrentTargetName = "Searching NPC... (Idle)"
                          end
                      elseif SelectedMode == "Assist [Player]" then
                          local target = GetClosestPlayer()
                          if target then
                              TargetPos = target.Position
                              CurrentTargetName = target.Parent.Name
                          else
                              TargetPos = nil
                              CurrentTargetName = "Searching Player... (Idle)"
                          end
                      elseif SelectedMode == "Cursor" then
                          TargetPos = LP:GetMouse().Hit.Position
                          CurrentTargetName = "Cursor Mode"
                      elseif SelectedMode == "Body" then
                          local root = Character:FindFirstChild("HumanoidRootPart")
                          if root then
                              TargetPos = root.Position + (root.CFrame.LookVector * 10)
                              CurrentTargetName = "Body Mode"
                          end
                      end
                      if TargetPos and #SelectedArrows > 0 then
                          local arrow = GetNextArrow()
                          local shoot = Bow:FindFirstChild("Shoot")
                          if shoot and shoot:IsA("RemoteFunction") and arrow then
                              pcall(function() shoot:InvokeServer(TargetPos, arrow, true, 1) end)
                          end
                      end
                  end
                  task.wait(ShootDelay)
              end
          end)
      else
          StopCooldownRemover()
      end
   end,
})

MainTab:CreateDropdown({
   Name = "Aiming Mode",
   Options = {"Assist [NPC]", "Assist [Player]", "Cursor", "Body"},
   CurrentOption = {"Assist [NPC]"},
   Callback = function(Option) SelectedMode = Option[1] end,
})

ArrowDropdown = MainTab:CreateDropdown({
   Name = "Arrow Type (Multi-Select)",
   Options = #ArrowList > 0 and ArrowList or {"None Found"},
   CurrentOption = {ArrowList[1] or "None Found"},
   MultipleOptions = true,
   Callback = function(Options)
       SelectedArrows = {}
       local available = {}
       for _, name in ipairs(ArrowList) do available[name] = true end
       for _, name in ipairs(Options or {}) do
           if available[name] then table.insert(SelectedArrows, name) end
       end
       ArrowIndex = 1
   end,
})

MainTab:CreateButton({
    Name = "Refresh Arrows",
    Callback = function()
        RefreshArrows()
        ArrowDropdown:Refresh(#ArrowList > 0 and ArrowList or {"None Found"}, true)
        Rayfield:Notify({Title = "Arrows", Content = #ArrowList .. " live arrows found.", Duration = 3})
    end,
})

MainTab:CreateSection("Targeting Status")
local TargetLabel = MainTab:CreateLabel("Locked On: None")

task.spawn(function()
    while task.wait(0) do
        if not AutoShootEnabled then
            TargetLabel:Set("Locked On: Disabled")
        else
            TargetLabel:Set("Locked On: " .. CurrentTargetName)
        end
    end
end)

MainTab:CreateSection("Kai Dodges")

MainTab:CreateToggle({
    Name = "Kai Dodges",
    CurrentValue = false,
    Flag = "KaiDodge",
    Callback = function(Value)
        KaiDodgeEnabled = Value
        if KaiDodgeEnabled then
            task.spawn(function()
                local dodgeIndex = 1
                local warned = false
                while KaiDodgeEnabled do
                    local mobs = ReplicatedStorage:FindFirstChild("Mobs")
                    local kai = mobs and mobs:FindFirstChild("Kai GuyOld")
                    local animation = kai and kai:FindFirstChild(dodgeIndex == 1 and "Dodge1" or "Dodge2")
                    local char = LP.Character
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    local animator = hum and hum:FindFirstChildOfClass("Animator")
                    if animator and animation and animation:IsA("Animation") then
                        warned = false
                        dodgeIndex = dodgeIndex == 1 and 2 or 1
                        local ok, track = pcall(function() return animator:LoadAnimation(animation) end)
                        if ok and track then
                            track:Play()
                            track.Stopped:Wait()
                        else
                            task.wait(0.1)
                        end
                    else
                        if not animation and not warned then
                            Rayfield:Notify({Title = "Kai Dodges", Content = "Dodge animation unavailable; waiting for it.", Duration = 3})
                            warned = true
                        end
                        task.wait(0.1)
                    end
                end
            end)
        end
    end,
})

-- ACCESSORIES
MainTab:CreateSection("Accessories")

MainTab:CreateButton({
    Name = "Equip Storm Boots [Slot 6]",
    Callback = function()
        local success, err = pcall(function()
            local EquippedAccessories = LP:FindFirstChild("EquippedAccessories")
            if not EquippedAccessories then
                Rayfield:Notify({Title = "Error", Content = "EquippedAccessories folder not found.", Duration = 3})
                return
            end
            local existing = EquippedAccessories:FindFirstChild("6")
            if existing then existing:Destroy() end
            local slot = Instance.new("StringValue")
            slot.Name = "6"
            slot.Value = "Storm Boots"
            slot.Parent = EquippedAccessories
            Rayfield:Notify({Title = "Accessories", Content = "Slot 6 set to Storm Boots.", Duration = 3})
        end)
        if not success then
            Rayfield:Notify({Title = "Error", Content = tostring(err), Duration = 3})
        end
    end,
})

-- SANDEVISTAN-INSPIRED HELPER
-- The normal Storm Boots roll performs movement. The optional experimental
-- Morline mode sends a separate Roll request; the server decides the result.
MainTab:CreateSection("Sandevistan (Local Visuals)")
local SandevistanLabel = MainTab:CreateLabel("Sandevistan: disabled")
local SandevistanEnabled = false
local SandevistanConnection = nil
local SandevistanRoot = nil
local SandevistanLastPosition = nil
local SandevistanLastEffect = nil
local SandevistanVisuals = {}
local SandevistanStatus = nil
local SandevistanMorlineEnabled = false
local SandevistanMorlineNextAttempt = 0
local SandevistanMorlineLabel = MainTab:CreateLabel("Morline dash: disabled")
local SandevistanMorlineStatus = nil

local function SetMorlineStatus(text)
    if SandevistanMorlineStatus ~= text then
        SandevistanMorlineStatus = text
        SandevistanMorlineLabel:Set(text)
    end
end

local function SetSandevistanStatus(text)
    if SandevistanStatus ~= text then
        SandevistanStatus = text
        SandevistanLabel:Set(text)
    end
end

local function HasEquippedStormBoots()
    local equipped = LP:FindFirstChild("EquippedAccessories")
    if not equipped then return false end
    for _, slot in ipairs(equipped:GetChildren()) do
        if slot:IsA("StringValue") and slot.Value == "Storm Boots" then return true end
    end
    return false
end

local function TrackSandevistanVisual(object)
    SandevistanVisuals[object] = true
    task.delay(0.55, function()
        SandevistanVisuals[object] = nil
        object:Destroy()
    end)
end

local function ClearSandevistanVisuals()
    for object in pairs(SandevistanVisuals) do
        object:Destroy()
        SandevistanVisuals[object] = nil
    end
end

local function PlaySandevistanVisuals(character, displacement)
    local tweenService = game:GetService("TweenService")
    local lighting = game:GetService("Lighting")
    local tint = Instance.new("ColorCorrectionEffect")
    tint.Name = "KimpilSandevistanLocal"
    tint.TintColor = Color3.fromRGB(145, 255, 232)
    tint.Brightness = 0.08
    tint.Saturation = -0.15
    tint.Parent = lighting
    TrackSandevistanVisual(tint)
    pcall(function()
        tweenService:Create(tint, TweenInfo.new(0.45), {
            TintColor = Color3.new(1, 1, 1), Brightness = 0, Saturation = 0,
        }):Play()
    end)

    local camera = Workspace.CurrentCamera
    if not camera or not character then return end
    local ghosts = Instance.new("Folder")
    ghosts.Name = "KimpilSandevistanLocal"
    ghosts.Parent = camera
    TrackSandevistanVisual(ghosts)
    local count = 0
    for _, part in ipairs(character:GetChildren()) do
        if count >= 20 then break end
        if part:IsA("BasePart") and part.Transparency < 0.95 and part.Archivable then
            local ok, ghost = pcall(function() return part:Clone() end)
            if ok and ghost then
                local configured = pcall(function()
                    ghost:ClearAllChildren()
                    ghost.Anchored = true
                    ghost.CanCollide = false
                    ghost.CanTouch = false
                    ghost.CanQuery = false
                    ghost.CastShadow = false
                    ghost.Material = Enum.Material.Neon
                    ghost.Color = Color3.fromRGB(75, 255, 220)
                    ghost.Transparency = 0.55
                    ghost.CFrame = part.CFrame - displacement
                    ghost.Parent = ghosts
                    tweenService:Create(ghost, TweenInfo.new(0.45), {Transparency = 1}):Play()
                end)
                if not configured then ghost:Destroy() end
                count += 1
            end
        end
    end
end

local function LooksLikeStormDash(distance, deltaTime)
    return type(distance) == "number" and type(deltaTime) == "number"
        and deltaTime > 0 and deltaTime <= 0.2
        and distance >= 4 and distance <= 23 and distance / deltaTime >= 60
end

-- The supplied client uses a six-stud radius and passes a Humanoid as Got.
-- Search a little wider locally; the server may still enforce its own range.
local MORLINE_SEARCH_RADIUS = 8
local function FindMorlineTarget(origin, destination)
    local delta = destination - origin
    local lengthSquared = delta:Dot(delta)
    if lengthSquared <= 0 then return nil end
    local ok, mobs = pcall(function() return game:GetService("CollectionService"):GetTagged("Mob") end)
    if not ok or type(mobs) ~= "table" then return nil, nil, nil, "mob list unavailable" end
    local bestHumanoid, bestPoint, bestProgress, bestName
    for _, mob in ipairs(mobs) do
        if mob:IsA("Model") and mob:IsDescendantOf(Workspace)
            and not mob:GetAttribute("Friendly") and not Players:GetPlayerFromCharacter(mob) then
            local humanoid = mob:FindFirstChildOfClass("Humanoid")
            local root = mob.PrimaryPart
            if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
                local offset = root.Position - origin
                local progress = math.clamp(offset:Dot(delta) / lengthSquared, 0, 1)
                local point = origin + delta * progress
                if (root.Position - point).Magnitude < MORLINE_SEARCH_RADIUS and (not bestProgress or progress < bestProgress) then
                    bestHumanoid, bestPoint, bestProgress, bestName = humanoid, point, progress, mob.Name
                end
            end
        end
    end
    return bestHumanoid, bestPoint, bestName
end

local function TrySandevistanMorline(character, origin, destination)
    if not SandevistanMorlineEnabled or not SandevistanEnabled then return end
    if character ~= LP.Character or not HasEquippedStormBoots() then return end
    local skills = LP:FindFirstChild("CharacterSkills")
    if not skills or not skills:FindFirstChild("Morline") then
        SetMorlineStatus("Morline dash: skill missing")
        return
    end
    local ownHumanoid = character:FindFirstChildOfClass("Humanoid")
    if not ownHumanoid or ownHumanoid.Health <= 0 or character:FindFirstChild("Cooldown") or ownHumanoid:FindFirstChild("HitCooldown") then
        SetMorlineStatus("Morline dash: character unavailable or interrupted")
        return
    end
    local now = os.clock()
    if now < SandevistanMorlineNextAttempt then
        SetMorlineStatus("Morline dash: local cooldown")
        return
    end
    local remote = GetRemote("Roll")
    if not remote then
        SetMorlineStatus("Morline dash: Roll remote unavailable")
        return
    end
    local humanoid, point, name, reason = FindMorlineTarget(origin, destination)
    if not humanoid then
        SetMorlineStatus("Morline dash: " .. (reason or "no eligible mob on path"))
        return
    end
    local displacement = destination - origin
    local distance = displacement.Magnitude
    if distance <= 0 then return end
    -- The original client checks a three-second Morline cooldown. Never create
    -- concurrent requests or reset this guard when either UI toggle changes.
    SandevistanMorlineNextAttempt = now + 3
    local sent = pcall(function()
        remote:FireServer({
            Morline = true,
            Got = humanoid,
            GotPos = point,
            Origin = origin,
            End = destination,
            Dist = math.floor(distance),
            Look = displacement.Unit,
        })
    end)
    if sent then
        SetMorlineStatus("Morline dash: request sent for " .. name .. " (hit unconfirmed)")
    else
        SetMorlineStatus("Morline dash: request failed")
    end
end

local function StopSandevistan()
    Disconnect(SandevistanConnection)
    SandevistanConnection = nil
    SandevistanRoot = nil
    SandevistanLastPosition = nil
    SandevistanLastEffect = nil
    ClearSandevistanVisuals()
end

MainTab:CreateToggle({
    Name = "Sandevistan Local FX",
    CurrentValue = false,
    Flag = "SandevistanLocalFX",
    Callback = function(value)
        SandevistanEnabled = value == true
        StopSandevistan()
        if not SandevistanEnabled then
            SetSandevistanStatus("Sandevistan: disabled")
            if SandevistanMorlineEnabled then SetMorlineStatus("Morline dash: enable Sandevistan Local FX first") end
            return
        end
        if SandevistanMorlineEnabled then SetMorlineStatus("Morline dash: awaiting detected dash") end
        SetSandevistanStatus("Sandevistan: checking equipment")
        SandevistanConnection = game:GetService("RunService").Heartbeat:Connect(function(deltaTime)
            local character = LP.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not HasEquippedStormBoots() then
                SandevistanRoot, SandevistanLastPosition = nil, nil
                SetSandevistanStatus("Sandevistan: equip real Storm Boots")
                return
            end
            if not root or not root:IsA("BasePart") then
                SandevistanRoot, SandevistanLastPosition = nil, nil
                SetSandevistanStatus("Sandevistan: waiting for character")
                return
            end
            SetSandevistanStatus("Sandevistan: roll normally | effects are local")
            local position = root.Position
            if SandevistanRoot == root and SandevistanLastPosition then
                local displacement = position - SandevistanLastPosition
                local now = os.clock()
                if LooksLikeStormDash(displacement.Magnitude, deltaTime)
                    and (not SandevistanLastEffect or now - SandevistanLastEffect >= 0.4) then
                    SandevistanLastEffect = now
                    local ok, err = pcall(PlaySandevistanVisuals, character, displacement)
                    if not ok then warn("Sandevistan visuals failed:", err) end
                    if SandevistanMorlineEnabled then
                        local attempted, attemptError = pcall(TrySandevistanMorline, character, SandevistanLastPosition, position)
                        if not attempted then
                            SetMorlineStatus("Morline dash: detection failed")
                            warn("Morline dash failed:", attemptError)
                        end
                    end
                end
            end
            SandevistanRoot, SandevistanLastPosition = root, position
        end)
    end,
})

MainTab:CreateToggle({
    Name = "Sandevistan Morline (Experimental)",
    CurrentValue = false,
    Flag = "SandevistanMorlineExperimental",
    Callback = function(value)
        SandevistanMorlineEnabled = value == true
        if not SandevistanMorlineEnabled then
            SetMorlineStatus("Morline dash: disabled")
        elseif not SandevistanEnabled then
            SetMorlineStatus("Morline dash: enable Sandevistan Local FX first")
        else
            SetMorlineStatus("Morline dash: awaiting detected dash")
        end
    end,
})

MainTab:CreateButton({
    Name = "Preview Sandevistan Local FX",
    Callback = function()
        local character = LP.Character
        if not character then
            Rayfield:Notify({Title = "Sandevistan", Content = "Character unavailable.", Duration = 3})
            return
        end
        local ok, err = pcall(PlaySandevistanVisuals, character, Vector3.new(0, 0, 0))
        if not ok then
            Rayfield:Notify({Title = "Sandevistan", Content = tostring(err), Duration = 3})
        end
    end,
})

-- WESKER DODGE: Kai GuyOld animation and local afterimages on combat triggers.
-- This does not create server-side invulnerability or send an ability request.
do
    local CONFIG = {
        DashSpeed = 50,
        AfterimageColor = Color3.fromRGB(42, 12, 16),
        Duration = 0.32,
        TrailInterval = 0.045,
        FadeTime = 0.3,
        FlashInterval = 0.8,
        FlashDuration = 0.14,
        AnimationIds = {"rbxassetid://8796287850", "rbxassetid://8796290290"},
        AnimationSpeed = 1.6,
        AnimationTimeout = 2.5,
    }
    MainTab:CreateSection("Wesker Dodge")
    local label = MainTab:CreateLabel("Wesker Dodge: disabled")
    local enabled, busy, pending, generation = false, false, false, 0
    local flashesEnabled, nextFlash, activeFlash = true, 0, nil
    local folderConnection, folderRemovedConnection, addedConnection, removedConnection, characterConnection
    local valueConnection, watchedStatus, lastValue
    local watchedFolder
    local remoteFolder, parryRemote, parryConnection
    local remoteAddedConnection, remoteRemovedConnection, storageAddedConnection, storageRemovedConnection
    local lastStatusEvent, lastParryEvent
    local visuals = {}
    local activeTrack, activeAnimation, trackConnection
    local slashEnabled, slashConnection, slashElapsed = false, nil, 0
    local seenSlash = setmetatable({}, {__mode = "k"})

    local function clearEffects()
        generation += 1
        busy, pending = false, false
        Disconnect(trackConnection)
        trackConnection = nil
        if activeTrack then
            pcall(function() activeTrack:Stop(0) end)
            pcall(function() activeTrack:Destroy() end)
            activeTrack = nil
        end
        if activeAnimation then
            pcall(function() activeAnimation:Destroy() end)
            activeAnimation = nil
        end
        for ghostFolder in pairs(visuals) do
            pcall(function() ghostFolder:Destroy() end)
            visuals[ghostFolder] = nil
        end
        activeFlash = nil
    end

    local function flash()
        local now = os.clock()
        if not flashesEnabled or now < nextFlash then return end
        nextFlash = now + CONFIG.FlashInterval
        local lighting = game:GetService("Lighting")
        if not lighting then return end
        local effect = Instance.new("ColorCorrectionEffect")
        effect.Name = "KimpilWeskerFlash"
        effect.TintColor = Color3.fromRGB(255, 230, 210)
        effect.Brightness = 0.16
        effect.Contrast = 0.1
        effect.Parent = lighting
        activeFlash = effect
        visuals[effect] = true
        task.delay(CONFIG.FlashDuration, function()
            visuals[effect] = nil
            if activeFlash == effect then activeFlash = nil end
            pcall(function() effect:Destroy() end)
        end)
        pcall(function()
            game:GetService("TweenService"):Create(effect, TweenInfo.new(CONFIG.FlashDuration), {
                TintColor = Color3.new(1, 1, 1), Brightness = 0, Contrast = 0,
            }):Play()
        end)
    end

    local function afterimage(character)
        local camera = Workspace.CurrentCamera
        if not camera then return end
        local folder = Instance.new("Folder")
        folder.Name = "KimpilWeskerAfterimage"
        folder.Parent = camera
        visuals[folder] = true
        task.delay(CONFIG.FadeTime, function()
            visuals[folder] = nil
            pcall(function() folder:Destroy() end)
        end)
        local count = 0
        for _, part in ipairs(character:GetChildren()) do
            if count >= 20 then break end
            if part:IsA("BasePart") and part.Transparency < 0.95 and part.Archivable then
                local cloned, ghost = pcall(function() return part:Clone() end)
                if cloned and ghost then
                    local ok = pcall(function()
                        ghost:ClearAllChildren()
                        ghost.Anchored, ghost.CanCollide, ghost.CanTouch, ghost.CanQuery = true, false, false, false
                        ghost.CastShadow = false
                        ghost.Material = Enum.Material.Neon
                        ghost.Color = CONFIG.AfterimageColor
                        ghost.Transparency = 0.5
                        ghost.CFrame = part.CFrame
                        ghost.Parent = folder
                        game:GetService("TweenService"):Create(ghost, TweenInfo.new(CONFIG.FadeTime), {Transparency = 1}):Play()
                    end)
                    if not ok then ghost:Destroy() end
                    count += 1
                end
            end
        end
    end

    local function dodge(threatDirection)
        if busy then
            if threatDirection then return end -- Never replay a stale predicted slash.
            pending = true -- Coalesce bursts of refreshes into one follow-up pose.
            return
        end
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoid or humanoid.Health <= 0 or not root or not root:IsA("BasePart") or root.Anchored then
            label:Set("Wesker Dodge: waiting for a living character")
            return
        end
        clearEffects()
        local token = generation
        busy = true
        local ok, err = pcall(function()
            local move = humanoid.MoveDirection
            local flat = Vector3.new(move.X, 0, move.Z)
            local direction = threatDirection or (flat.Magnitude > 0.05 and flat.Unit or -root.CFrame.LookVector)
            direction = Vector3.new(direction.X, 0, direction.Z)
            if direction.Magnitude > 0.05 then direction = direction.Unit end
            local animator = humanoid:FindFirstChildOfClass("Animator")
            if not animator then error("Character Animator not available") end
            activeAnimation = Instance.new("Animation")
            activeAnimation.AnimationId = CONFIG.AnimationIds[math.random(1, #CONFIG.AnimationIds)]
            activeTrack = animator:LoadAnimation(activeAnimation)
            activeTrack.Priority = Enum.AnimationPriority.Action
            activeTrack.Looped = false
            local thisTrack = activeTrack
            local function finish()
                if generation ~= token or activeTrack ~= thisTrack then return end
                Disconnect(trackConnection)
                trackConnection = nil
                activeTrack = nil
                pcall(function() thisTrack:Destroy() end)
                if activeAnimation then pcall(function() activeAnimation:Destroy() end) end
                activeAnimation = nil
                busy = false
                if pending and enabled then
                    pending = false
                    dodge()
                end
            end
            trackConnection = thisTrack.Stopped:Connect(finish)
            thisTrack:Play(0.05, 1, CONFIG.AnimationSpeed)
            -- Stopped is the normal completion path; the watchdog prevents a
            -- failed/never-ending asset from leaving the helper permanently busy.
            task.delay(CONFIG.AnimationTimeout, function()
                if generation == token and activeTrack == thisTrack then
                    pcall(function() thisTrack:Stop(0) end)
                    finish()
                end
            end)
            local flashOk, flashError = pcall(flash)
            if not flashOk then warn("Wesker flash failed:", flashError) end
            local velocity = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(direction.X * CONFIG.DashSpeed, velocity.Y, direction.Z * CONFIG.DashSpeed)
            for index = 0, math.floor((CONFIG.Duration - 0.001) / CONFIG.TrailInterval) do
                task.delay(index * CONFIG.TrailInterval, function()
                    if enabled and generation == token and LP.Character == character then
                        local success, message = pcall(afterimage, character)
                        if not success then warn("Wesker afterimage failed:", message) end
                    end
                end)
            end
        end)
        if ok then label:Set("Wesker Dodge: triggered | local visuals, i-frames unconfirmed")
        else
            clearEffects()
            label:Set("Wesker Dodge: Kai GuyOld animation unavailable")
            warn("Wesker Dodge failed:", err)
        end
    end

    -- Match one status event with one parry event in either arrival order.
    -- Same-source events remain distinct; close unrelated cross-source events
    -- may still be merged because the server does not provide an event ID.
    local function observe(source)
        local now = os.clock()
        if source == "status" then
            if lastParryEvent and now - lastParryEvent <= 0.2 then
                lastParryEvent = nil
                return
            end
            lastStatusEvent = now
        else
            if lastStatusEvent and now - lastStatusEvent <= 0.2 then
                lastStatusEvent = nil
                return
            end
            lastParryEvent = now
        end
        dodge()
    end

    local function hasRally()
        local tree = LP:FindFirstChild("SkillTree")
        if tree and tree:FindFirstChild("Rally") then return true end
        return watchedStatus and type(watchedStatus.Value) == "number" and watchedStatus.Value > 0
    end

    local function updateParryRemote()
        local remote = GetRemote("Parry")
        if remote == parryRemote then return end
        Disconnect(parryConnection)
        parryConnection, parryRemote = nil, remote
        if remote then
            parryConnection = remote.OnClientEvent:Connect(function(_, kind, _, character)
                if enabled and kind == 2 and character ~= nil and character == LP.Character and hasRally() then
                    observe("parry")
                end
            end)
        end
    end

    local function watchRemoteFolder(folder)
        Disconnect(remoteAddedConnection)
        Disconnect(remoteRemovedConnection)
        Disconnect(parryConnection)
        remoteAddedConnection, remoteRemovedConnection, parryConnection, parryRemote = nil, nil, nil, nil
        remoteFolder = folder
        if folder then
            remoteAddedConnection = folder.ChildAdded:Connect(function(child)
                if child.Name == "Parry" then updateParryRemote() end
            end)
            remoteRemovedConnection = folder.ChildRemoved:Connect(function(child)
                if child == parryRemote then updateParryRemote() end
            end)
        end
        updateParryRemote()
    end

    -- These are animation-based estimates, not weapon collision detection.
    -- Server reference: Thief and Pro Thief use radial, server-side hitboxes.
    local function scanThiefSlashes()
        if not enabled or not slashEnabled then return end
        local character = LP.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local mobs = Workspace:FindFirstChild("Mobs")
        local templates = ReplicatedStorage:FindFirstChild("Mobs")
        if not root or not mobs or not templates then return end
        local active = {}
        for _, mob in ipairs(mobs:GetChildren()) do
            if (mob.Name == "Thief" or mob.Name == "Pro Thief") and not mob:FindFirstChild("Owner") and not mob:GetAttribute("Friendly") and not mob:GetAttribute("Stunned") then
                local enemyRoot = mob.PrimaryPart or mob:FindFirstChild("HumanoidRootPart")
                local human = mob:FindFirstChildOfClass("Humanoid") or mob:FindFirstChild("Human")
                local template = templates:FindFirstChild(mob.Name)
                if enemyRoot and human and human.Health > 0 and template then
                    local offset = root.Position - enemyRoot.Position
                    local horizontal = Vector3.new(offset.X, 0, offset.Z)
                    if horizontal.Magnitude <= 12 and math.abs(offset.Y) <= 8 then
                        local animator = human:FindFirstChildOfClass("Animator")
                        if animator then
                            for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                                local animation = track.Animation
                                local id = animation and animation.AnimationId
                                local matches = false
                                if type(id) == "string" and id ~= "" then
                                    for i = 1, 3 do
                                        local reference = template:FindFirstChild("Slash" .. i)
                                        if reference and reference:IsA("Animation") and reference.AnimationId ~= "" and reference.AnimationId == id then matches = true break end
                                    end
                                end
                                if matches then
                                    active[track] = true
                                    local elapsed = track.TimePosition
                                    local previous = seenSlash[track]
                                    if previous and elapsed + 0.05 < previous.time then previous = nil end
                                    if not previous then previous = {fired = false} end
                                    previous.time = elapsed
                                    seenSlash[track] = previous
                                    -- Nominal impact is around animation time 0.24;
                                    -- start the slide earlier, allowing for latency.
                                    if not previous.fired and elapsed >= 0.10 and elapsed <= 0.27 and horizontal.Magnitude > 0.1 then
                                        previous.fired = true
                                        local side = Vector3.new(-horizontal.Z, 0, horizontal.X).Unit
                                        local move = LP.Character:FindFirstChildOfClass("Humanoid")
                                        if move and move.MoveDirection:Dot(side) < 0 then side = -side end
                                        dodge(side)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        for track in pairs(seenSlash) do
            if not active[track] then seenSlash[track] = nil end
        end
    end

    local function updateSlashSensor()
        Disconnect(slashConnection)
        slashConnection = nil
        seenSlash = setmetatable({}, {__mode = "k"})
        slashElapsed = 0
        if enabled and slashEnabled then
            slashConnection = game:GetService("RunService").Heartbeat:Connect(function(dt)
                slashElapsed += dt
                if slashElapsed < 0.08 then return end
                slashElapsed = 0
                local ok, err = pcall(scanThiefSlashes)
                if not ok then warn("Wesker slash sensor failed:", err) end
            end)
        end
    end

    MainTab:CreateToggle({
        Name = "Wesker Thief Slash Prediction (experimental)",
        CurrentValue = false,
        Flag = "WeskerThiefSlashPrediction",
        Callback = function(value)
            slashEnabled = value == true
            updateSlashSensor()
        end,
    })

    MainTab:CreateToggle({
        Name = "Wesker Dodge Flash",
        CurrentValue = true,
        Flag = "WeskerDodgeFlash",
        Callback = function(value)
            flashesEnabled = value == true
            if not flashesEnabled and activeFlash then
                visuals[activeFlash] = nil
                pcall(function() activeFlash:Destroy() end)
                activeFlash = nil
            end
        end,
    })

    local function watchStatus(status, trigger)
        Disconnect(valueConnection)
        valueConnection, watchedStatus, lastValue = nil, nil, nil
        if not status or not status:IsA("ValueBase") or type(status.Value) ~= "number" then return end
        watchedStatus, lastValue = status, status.Value
        valueConnection = status.Changed:Connect(function()
            if not enabled or watchedStatus ~= status then return end
            local value = status.Value
            if type(value) ~= "number" then return end
            local refreshed = value > lastValue
            lastValue = value
            if refreshed then observe("status") end
        end)
        if trigger then observe("status") end
    end

    local function watch(folder)
        Disconnect(folderConnection)
        Disconnect(folderRemovedConnection)
        watchStatus(nil, false)
        folderConnection, folderRemovedConnection, watchedFolder = nil, nil, folder
        if folder then
            watchStatus(folder:FindFirstChild("RallyMana"), false)
            folderConnection = folder.ChildAdded:Connect(function(child)
                if enabled and child.Name == "RallyMana" then watchStatus(child, true) end
            end)
            folderRemovedConnection = folder.ChildRemoved:Connect(function(child)
                if child == watchedStatus then watchStatus(nil, false) end
            end)
        end
    end
    MainTab:CreateButton({
        Name = "Wesker Dodge",
        Callback = function()
            enabled = not enabled
            if enabled then
                label:Set("Wesker Dodge: enabled | awaiting RallyMana")
                watch(LP:FindFirstChild("Statuses"))
                updateSlashSensor()
                lastStatusEvent, lastParryEvent = nil, nil
                watchRemoteFolder(ReplicatedStorage:FindFirstChild("Remotes"))
                storageAddedConnection = ReplicatedStorage.ChildAdded:Connect(function(child)
                    if child.Name == "Remotes" then watchRemoteFolder(child) end
                end)
                storageRemovedConnection = ReplicatedStorage.ChildRemoved:Connect(function(child)
                    if child == remoteFolder then watchRemoteFolder(nil) end
                end)
                addedConnection = LP.ChildAdded:Connect(function(child)
                    if child.Name == "Statuses" then watch(child) end
                end)
                removedConnection = LP.ChildRemoved:Connect(function(child)
                    if child == watchedFolder then watch(nil) end
                end)
                characterConnection = LP.CharacterAdded:Connect(function()
                    clearEffects()
                    seenSlash = setmetatable({}, {__mode = "k"})
                    lastStatusEvent, lastParryEvent = nil, nil
                    label:Set("Wesker Dodge: enabled | awaiting RallyMana")
                end)
            else
                updateSlashSensor()
                Disconnect(folderConnection)
                Disconnect(folderRemovedConnection)
                Disconnect(remoteAddedConnection)
                Disconnect(remoteRemovedConnection)
                Disconnect(parryConnection)
                Disconnect(storageAddedConnection)
                Disconnect(storageRemovedConnection)
                remoteFolder, parryRemote, parryConnection = nil, nil, nil
                remoteAddedConnection, remoteRemovedConnection, storageAddedConnection, storageRemovedConnection = nil, nil, nil, nil
                lastStatusEvent, lastParryEvent = nil, nil
                watchStatus(nil, false)
                Disconnect(addedConnection)
                Disconnect(removedConnection)
                Disconnect(characterConnection)
                folderConnection, folderRemovedConnection, addedConnection, removedConnection, characterConnection, watchedFolder = nil, nil, nil, nil, nil, nil
                clearEffects()
                label:Set("Wesker Dodge: disabled")
            end
        end,
    })
end

-- FALL COLLISION EXPERIMENT
-- A single self-velocity change, not a damage request or enemy manipulation.
-- The mob fall routine in the reference uses the mob's own velocity; physics
-- ownership, collisions and server-side checks decide whether anything happens.
do
    MainTab:CreateSection("Fall Collision (Experimental)")
    local enabled = false
    local nextAttempt = 0
    local status = MainTab:CreateLabel("Fall collision: disabled")
    local FALL_SPEED = -175
    local COOLDOWN = 5

    local function findMobBelow(position)
        local ok, mobs = pcall(function() return game:GetService("CollectionService"):GetTagged("Mob") end)
        if not ok or type(mobs) ~= "table" then return nil, "mob list unavailable" end
        local nearest, nearestDrop
        for _, mob in ipairs(mobs) do
            if mob:IsA("Model") and mob:IsDescendantOf(Workspace)
                and not mob:GetAttribute("Friendly") and not Players:GetPlayerFromCharacter(mob) then
                local humanoid = mob:FindFirstChildOfClass("Humanoid")
                local root = mob.PrimaryPart
                if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
                    local offset = position - root.Position
                    local horizontalSquared = offset.X * offset.X + offset.Z * offset.Z
                    if offset.Y >= 3 and offset.Y <= 30 and horizontalSquared <= 16
                        and (not nearestDrop or offset.Y < nearestDrop) then
                        nearest, nearestDrop = mob, offset.Y
                    end
                end
            end
        end
        if nearest then return nearest end
        return nil, "no eligible mob directly below"
    end

    MainTab:CreateToggle({
        Name = "Enable Fall Collision Experiment",
        CurrentValue = false,
        Flag = "FallCollisionExperiment",
        Callback = function(value)
            enabled = value == true
            status:Set(enabled and "Fall collision: enabled; press burst while falling above a mob"
                or "Fall collision: disabled")
        end,
    })
    MainTab:CreateButton({
        Name = "Fall Collision Burst",
        Callback = function()
            local function report(message) status:Set("Fall collision: " .. message) end
            if not enabled then report("enable experiment first") return end
            local now = os.clock()
            if now < nextAttempt then report("local cooldown") return end
            local character = LP.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not humanoid or humanoid.Health <= 0 or not root or not root:IsA("BasePart") or root.Anchored then
                report("character unavailable") return
            end
            local okState, state = pcall(function() return humanoid:GetState() end)
            if not okState or state ~= Enum.HumanoidStateType.Freefall then
                report("must be in freefall") return
            end
            local ok, result = pcall(function()
                local mob, reason = findMobBelow(root.Position)
                if not mob then return reason end
                local velocity = root.AssemblyLinearVelocity
                root.AssemblyLinearVelocity = Vector3.new(velocity.X, FALL_SPEED, velocity.Z)
                nextAttempt = now + COOLDOWN
                return "burst toward " .. mob.Name .. " | damage unconfirmed"
            end)
            if ok then report(result) else report("burst failed") warn("Fall collision failed:", result) end
        end,
    })
end

-- MANUAL AIMED SKILL REQUEST
-- This mirrors the skill prompt's SkillKey(position, slot) request. It does
-- not equip skills or establish that the server will accept the request.
do
    MainTab:CreateSection("Aimed Skill (Experimental)")
    local slot = 1
    local nextRequest = 0
    local status = MainTab:CreateLabel("Aimed skill: choose your in-game slot")
    MainTab:CreateDropdown({
        Name = "Aimed Skill Slot",
        Options = {"1", "2", "3", "4", "5", "6"},
        CurrentOption = {"1"},
        Callback = function(options)
            local value = options and tonumber(options[1])
            if value and value % 1 == 0 and value >= 1 and value <= 6 then
                slot = value
                status:Set("Aimed skill: slot " .. slot .. " selected")
            end
        end,
    })
    MainTab:CreateButton({
        Name = "Use Aimed Skill on Nearest Mob",
        Callback = function()
            local function report(text) status:Set("Aimed skill: " .. text) end
            local now = os.clock()
            if now < nextRequest then report("local cooldown") return end
            local character = LP.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if not humanoid or humanoid.Health <= 0 or not root or not root:IsA("BasePart") then
                report("character unavailable") return
            end
            -- The original control uses a different payload during BowCharge.
            if character:GetAttribute("BowCharge") then report("unavailable while bow charging") return end
            local remote = GetRemote("SkillKey")
            if not remote or not remote:IsA("RemoteEvent") then report("SkillKey remote unavailable") return end
            local ok, mobs = pcall(function() return game:GetService("CollectionService"):GetTagged("Mob") end)
            if not ok or type(mobs) ~= "table" then report("mob list unavailable") return end
            local target, bestDistance
            for _, mob in ipairs(mobs) do
                if mob:IsA("Model") and mob:IsDescendantOf(Workspace)
                    and not mob:GetAttribute("Friendly") and not Players:GetPlayerFromCharacter(mob) then
                    local targetHumanoid = mob:FindFirstChildOfClass("Humanoid")
                    local targetRoot = mob.PrimaryPart
                    if targetHumanoid and targetHumanoid.Health > 0 and targetRoot and targetRoot:IsA("BasePart") then
                        local distance = (targetRoot.Position - root.Position).Magnitude
                        if distance <= 150 and (not bestDistance or distance < bestDistance) then
                            target, bestDistance = mob, distance
                        end
                    end
                end
            end
            if not target then report("no eligible mob within 150 studs") return end
            nextRequest = now + 0.5
            local sent = pcall(function() remote:FireServer(target.PrimaryPart.Position, slot) end)
            if sent then report("slot " .. slot .. " request sent toward " .. target.Name .. " (unconfirmed)")
            else report("request failed") end
        end,
    })
end

-- ZoneScript handles ClientEffect("JudgementHighlight"); the weapon server
-- implementation and source/validation for that effect are not in the export.
do
    MainTab:CreateSection("Kitchen Knife (Experimental)")
    local enabled, running, swingFallback, generation, monitorGeneration = false, false, false, 0, 0
    local interval, firstDelay = 0.75, 0.12
    local boundCharacter, boundTool, boundEffect
    local effectConnection, swingConnection, characterAddedConnection, childAddedConnection, childRemovedConnection
    local playerHelper
    local swings, highlights, requests = 0, 0, 0
    local status = MainTab:CreateLabel("Cuckoo Rush highlight: off")
    local diagnostics = MainTab:CreateLabel("Cuckoo diagnostics: swings 0 | highlights 0 | requests 0")
    local issueLabel = MainTab:CreateLabel("Cuckoo last issue: --")
    local manaLabel = MainTab:CreateLabel("Cuckoo mana: --")
    local function report(text) status:Set("Cuckoo Rush highlight: " .. text) end
    local function issue(text) issueLabel:Set("Cuckoo last issue: " .. tostring(text):sub(1, 180)) end
    local function reportCounts()
        diagnostics:Set("Cuckoo diagnostics: swings " .. swings .. " | highlights " .. highlights .. " | requests " .. requests)
    end
    local function idleStatus()
        if not boundEffect then return swingFallback and "ClientEffect unavailable; swing fallback ready" or "ClientEffect remote unavailable; waiting" end
        return swingFallback and "armed; swing or wait for highlight" or "armed; waiting for JudgementHighlight"
    end
    local function disconnect(connection) if connection then connection:Disconnect() end end
    local function stop(reason)
        generation += 1
        running = false
        report(reason)
    end
    local function context()
        local character = LP.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local tool = character and character:FindFirstChild("Kitchen Knife")
        if not humanoid or humanoid.Health <= 0 then return nil, "character unavailable" end
        if not tool or not tool:IsA("Tool") or tool.Parent ~= character then return nil, "equip Kitchen Knife" end
        local remote = tool:FindFirstChild("Slash")
        if not remote or not remote:IsA("RemoteEvent") then return nil, "weapon Slash remote unavailable" end
        local technique
        if playerHelper and type(playerHelper.GetTechniqueForPlayer) == "function" then
            local ok, result = pcall(playerHelper.GetTechniqueForPlayer, LP, tool)
            if ok and type(result) == "string" and result ~= "" then technique = result end
        end
        if not technique and tool:GetAttribute("ForcedTechnique") then technique = tool:GetAttribute("Technique") end
        if type(technique) == "string" and technique ~= "" and technique ~= "Cuckoo Rush" then
            return nil, "active technique is " .. technique .. ", not Cuckoo Rush"
        end
        return {character = character, tool = tool, remote = remote}
    end
    local function enoughMana()
        local stats = LP:FindFirstChild("PlayerStats")
        local mana = stats and stats:FindFirstChild("Mana")
        if not mana or not (mana:IsA("NumberValue") or mana:IsA("IntValue")) then
            manaLabel:Set("Cuckoo mana: unavailable; server decides")
            return true
        end
        local amount, cost = mana.Value, nil
        if playerHelper and type(playerHelper.GetManaCost) == "function" then
            local ok, value = pcall(playerHelper.GetManaCost, LP, 10)
            if ok and type(value) == "number" and value == value and value >= 0 and value < math.huge then cost = value end
        end
        manaLabel:Set("Cuckoo mana: " .. tostring(amount) .. " | estimated secret cost: " .. (cost and tostring(cost) or "unknown"))
        -- Buffs and equipment can change the nominal 10 mana cost. If the
        -- game's estimate is unavailable, don't invent a blocking threshold.
        if cost and amount < cost then return false, "mana " .. tostring(amount) .. " below estimated cost " .. tostring(cost) end
        return true
    end
    local function sendTechnique(remote)
        local ok, err = pcall(function() remote:FireServer(3) end)
        if not ok then return false, tostring(err) end
        requests += 1
        reportCounts()
        return true
    end
    local function start(source)
        if not enabled or running then return end
        local startGeneration = generation
        local original, reason = context()
        if not enabled or running or generation ~= startGeneration then return end
        if not original then issue(reason); report(reason .. "; waiting for trigger"); return end
        generation += 1
        local token, sent = generation, 0
        running = true
        report(source .. "; starting technique requests")
        task.spawn(function()
            local ok, err = pcall(function()
                task.wait(firstDelay)
                while enabled and running and token == generation do
                    local current, why = context()
                    if not enabled or not running or token ~= generation then return end
                    if not current or current.character ~= original.character or current.tool ~= original.tool or current.remote ~= original.remote then
                        if token == generation then
                            local reason = why or "weapon or remote changed"
                            issue(reason); stop(reason .. "; waiting for trigger")
                        end
                        return
                    end
                    local sufficient, manaReason = enoughMana()
                    if not enabled or not running or token ~= generation then return end
                    if LP.Character ~= original.character or original.tool.Parent ~= original.character or original.tool:FindFirstChild("Slash") ~= original.remote then
                        issue("character, weapon or remote changed"); stop("weapon or character changed; waiting for trigger"); return
                    end
                    if not sufficient then
                        issue(manaReason)
                        report(manaReason .. "; waiting to resume")
                        task.wait(0.5)
                    else
                        local fired, failure = sendTechnique(original.remote)
                        if not fired then issue("request failed: " .. failure); stop("technique request failed; see last issue"); return end
                        sent += 1
                        report("sent " .. sent .. " technique requests (unconfirmed)")
                        task.wait(interval)
                    end
                end
            end)
            if not ok and token == generation then issue("loop error: " .. tostring(err)); stop("loop error; see last issue") end
        end)
    end
    local function tryStart(source)
        local startGeneration = generation
        local ok, err = pcall(start, source)
        if not ok and enabled and generation == startGeneration then issue("trigger error: " .. tostring(err)); stop("trigger error; see last issue") end
    end
    local function effectRemote()
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local remote = remotes and remotes:FindFirstChild("ClientEffect")
        if remote and (remote:IsA("UnreliableRemoteEvent") or remote:IsA("RemoteEvent")) then return remote end
        return nil
    end
    local refresh
    refresh = function()
        if not enabled then return end
        local character = LP.Character
        if character ~= boundCharacter then
            if running then issue("character changed"); stop("character changed; waiting for trigger") end
            disconnect(childAddedConnection); disconnect(childRemovedConnection); disconnect(swingConnection)
            childAddedConnection, childRemovedConnection, swingConnection, boundTool = nil, nil, nil, nil
            boundCharacter = character
            if character then
                childAddedConnection = character.ChildAdded:Connect(refresh)
                childRemovedConnection = character.ChildRemoved:Connect(refresh)
            end
        end
        local tool = character and character:FindFirstChild("Kitchen Knife")
        if tool and (not tool:IsA("Tool") or tool.Parent ~= character) then tool = nil end
        if tool ~= boundTool then
            if running then issue("weapon changed"); stop("weapon changed; waiting for trigger") end
            disconnect(swingConnection); swingConnection = nil
            boundTool = tool
            if tool then
                swingConnection = tool.Activated:Connect(function()
                    if not enabled or LP.Character ~= character or tool.Parent ~= character then return end
                    swings += 1
                    reportCounts()
                    if swingFallback then tryStart("basic swing input detected") end
                end)
            end
        end
        local remote = effectRemote()
        if remote ~= boundEffect then
            disconnect(effectConnection); effectConnection = nil
            boundEffect = remote
            if remote then
                effectConnection = remote.OnClientEvent:Connect(function(effect)
                    -- Reject callbacks from a remote replaced before the next scan.
                    if enabled and effectRemote() == remote and effect == "JudgementHighlight" then
                        highlights += 1
                        reportCounts()
                        tryStart("JudgementHighlight received")
                    end
                end)
            end
            if not running then report(idleStatus()) end
        end
    end
    MainTab:CreateToggle({
        Name = "Auto Cuckoo Rush on Judgement Highlight (Experimental)",
        CurrentValue = false,
        Flag = "AutoCuckooRushJudgement",
        Callback = function(value)
            enabled = value
            monitorGeneration += 1
            local monitor = monitorGeneration
            disconnect(effectConnection); effectConnection = nil
            disconnect(swingConnection); swingConnection = nil
            disconnect(characterAddedConnection); characterAddedConnection = nil
            disconnect(childAddedConnection); childAddedConnection = nil
            disconnect(childRemovedConnection); childRemovedConnection = nil
            boundCharacter, boundTool, boundEffect, playerHelper = nil, nil, nil, nil
            if value then
                swings, highlights, requests = 0, 0, 0
                reportCounts(); issue("--"); manaLabel:Set("Cuckoo mana: --")
            end
            stop(value and idleStatus() or "off")
            if not value then return end
            characterAddedConnection = LP.CharacterAdded:Connect(refresh)
            refresh()
            task.spawn(function()
                local helperModule = ReplicatedStorage:FindFirstChild("PlayerHelper")
                local ok, helper = pcall(function() return require(helperModule) end)
                if enabled and monitor == monitorGeneration and ok and type(helper) == "table" then playerHelper = helper end
            end)
            -- Rebind when ClientEffect or the equipped character changes.
            task.spawn(function()
                while enabled and monitor == monitorGeneration do
                    refresh()
                    task.wait(0.2)
                end
            end)
        end,
    })
    MainTab:CreateButton({
        Name = "Test Cuckoo Rush Request Once",
        Callback = function()
            if not enabled then report("enable the main toggle first"); return end
            if running then report("loop running; turn main toggle off and on to test once"); return end
            local testGeneration = generation
            local ok, err = pcall(function()
                local current, reason = context()
                if not enabled or running or generation ~= testGeneration then return end
                if not current then issue(reason); report(reason); return end
                -- Explicit one-shot diagnostic: the server still decides cost,
                -- cooldown and whether this is the secret slash or the flurry.
                enoughMana()
                if not enabled or running or generation ~= testGeneration then return end
                if LP.Character ~= current.character or current.tool.Parent ~= current.character or current.tool:FindFirstChild("Slash") ~= current.remote then
                    issue("character, weapon or remote changed"); report("test cancelled; weapon or character changed"); return
                end
                local fired, failure = sendTechnique(current.remote)
                if not fired then issue("test request failed: " .. failure); report("test request failed; see last issue"); return end
                report("one test request sent (unconfirmed)")
            end)
            if not ok and enabled and generation == testGeneration then issue("test error: " .. tostring(err)); report("test error; see last issue") end
        end,
    })
    MainTab:CreateToggle({
        Name = "Cuckoo Rush Start on Basic Swing (Fallback)",
        CurrentValue = false,
        Flag = "CuckooRushSwingFallback",
        Callback = function(value)
            swingFallback = value
            if enabled and not running then report(idleStatus()) end
        end,
    })
    MainTab:CreateInput({
        Name = "Cuckoo Rush Repeat Seconds",
        PlaceholderText = "0.2 to 2 (default 0.75)",
        RemoveTextAfterFocusLost = false,
        Callback = function(text)
            local value = tonumber(text)
            if value and value == value and value >= 0.2 and value <= 2 then interval = value; report("repeat interval set to " .. value .. "s")
            else report("repeat interval must be 0.2–2 seconds") end
        end,
    })
    MainTab:CreateInput({
        Name = "Cuckoo Rush First Request Delay",
        PlaceholderText = "0 to 0.5 (default 0.12)",
        RemoveTextAfterFocusLost = false,
        Callback = function(text)
            local value = tonumber(text)
            if value and value == value and value >= 0 and value <= 0.5 then firstDelay = value; report("first request delay set to " .. value .. "s")
            else report("first request delay must be 0–0.5 seconds") end
        end,
    })
end

-- ROLL REMOTE LOOP
-- These are the two payloads observed in the supplied ControlScript. Dive is
-- normally used in the air; server validation and i-frame coverage are unknown.
local RollVariantSenders = {
    Normal = function(remote) remote:FireServer() end,
    Dive = function(remote) remote:FireServer({Dive = true}) end,
}

local function RestartRollLoop()
    RollLoopGeneration += 1
    local generation = RollLoopGeneration
    if not GodModeEnabled and not GodModeKiraEnabled then return end
    task.spawn(function()
        while generation == RollLoopGeneration and (GodModeEnabled or GodModeKiraEnabled) do
            local remote = GetRemote("Roll")
            local variant = SelectedRollVariants[RollVariantIndex]
            local sender = variant and RollVariantSenders[variant]
            if remote and sender then
                RollVariantIndex = (RollVariantIndex % #SelectedRollVariants) + 1
                pcall(sender, remote)
                -- If both toggles are on, the Kiramisu preset takes precedence.
                task.wait(GodModeKiraEnabled and 0.32 or GodModeDelay)
            else
                -- Missing remote or no selected variant: retry without a hot loop.
                task.wait(0.5)
            end
        end
    end)
end

MainTab:CreateSection("God Mode")
local GodModeDelayLabel = MainTab:CreateLabel("Current Delay: " .. tostring(GodModeDelay))

MainTab:CreateDropdown({
    Name = "Roll Variants (Multi-Select)",
    Options = {"Normal", "Dive"},
    CurrentOption = {"Normal", "Dive"},
    MultipleOptions = true,
    Callback = function(options)
        local selected = {}
        local seen = {}
        for _, name in ipairs(options or {}) do
            if RollVariantSenders[name] and not seen[name] then
                table.insert(selected, name)
                seen[name] = true
            end
        end
        SelectedRollVariants = selected
        RollVariantIndex = 1
        if #selected == 0 then
            Rayfield:Notify({Title = "Roll Variants", Content = "No variant selected; the loop is paused.", Duration = 3})
        end
    end,
})

MainTab:CreateInput({
    Name = "Set Delay",
    PlaceholderText = "0.05 to 5 seconds",
    RemoveTextAfterFocusLost = false,
    Callback = function(text)
        local num = tonumber(text)
        if num and num == num and num >= 0.05 and num <= 5 then
            GodModeDelay = num
            GodModeDelayLabel:Set("Current Delay: " .. tostring(GodModeDelay))
            Rayfield:Notify({Title = "God Mode", Content = "Delay set to " .. tostring(GodModeDelay), Duration = 3})
        else
            Rayfield:Notify({Title = "God Mode", Content = "Enter a delay from 0.05 to 5 seconds.", Duration = 3})
        end
    end,
})

MainTab:CreateToggle({
    Name = "God Mode",
    CurrentValue = false,
    Flag = "GodMode",
    Callback = function(value)
        GodModeEnabled = value
        RestartRollLoop()
        if value then
            if not GetRemote("Roll") then
                Rayfield:Notify({Title = "God Mode", Content = "Roll remote unavailable; waiting for it.", Duration = 3})
            end
            Rayfield:Notify({Title = "Roll Loop ON", Content = "Cycling selected variants; invincibility is not guaranteed.", Duration = 4})
        else
            Rayfield:Notify({Title = "Roll Loop", Content = GodModeKiraEnabled and "Kiramisu preset is still active." or "Stopped.", Duration = 3})
        end
    end,
})

-- GOD MODE (KIRAMISU + DANCER)
MainTab:CreateSection("God Mode (Kiramisu+Dancer)")
MainTab:CreateToggle({
    Name = "God Mode (Kiramisu+Dancer)",
    CurrentValue = false,
    Flag = "GodModeKira",
    Callback = function(value)
        GodModeKiraEnabled = value
        RestartRollLoop()
        if value then
            if not GetRemote("Roll") then
                Rayfield:Notify({Title = "God Mode", Content = "Roll remote unavailable; waiting for it.", Duration = 3})
            end
            Rayfield:Notify({Title = "Roll Loop", Content = "Kiramisu preset: 0.32s delay. Invincibility is not guaranteed.", Duration = 4})
        else
            Rayfield:Notify({Title = "Roll Loop", Content = GodModeEnabled and "Normal preset is still active." or "Stopped.", Duration = 3})
        end
    end,
})

-- AUTO PARRY
-- A repeating block pulse is not synchronized to incoming attacks. Network
-- latency alone cannot determine the correct phase or make a parry guaranteed.
MainTab:CreateSection("Auto Parry")

local ParryTimingLabel = MainTab:CreateLabel("Hold: 0.01s | Gap: 0.05s")
local ParryPingLabel = MainTab:CreateLabel("Network latency: unavailable")

-- Heuristic only: this changes pulse duration, not the timing of an attack.
local function GetParryHold()
    if not AutoParryPingAdjustment or not AutoParryPing then return AutoParryHold end
    local extra = math.min(AutoParryPing * 0.25, 0.12)
    return math.min(1, AutoParryHold + extra)
end

local function UpdateParryTimingLabel()
    local hold = string.format("%.3f", GetParryHold())
    ParryTimingLabel:Set("Next hold: " .. hold .. "s | Gap: " .. tostring(AutoParryGap) .. "s")
end

local function UpdateParryPing(ok, latency)
    if ok and type(latency) == "number" and latency >= 0 and latency <= 10 then
        -- Smooth samples to avoid large jumps between successive pulses.
        AutoParryPing = AutoParryPing and (AutoParryPing * 0.75 + latency * 0.25) or latency
        ParryPingLabel:Set("Smoothed network latency: " .. tostring(math.floor(AutoParryPing * 1000 + 0.5)) .. "ms")
    else
        -- Do not keep adapting to stale measurements.
        AutoParryPing = nil
        ParryPingLabel:Set("Network latency unavailable; using base timing")
    end
    UpdateParryTimingLabel()
end

local function SetParryTiming(text, minimum, maximum, setter)
    local value = tonumber(text)
    if not value or value ~= value or value < minimum or value > maximum then
        Rayfield:Notify({Title = "Auto Parry", Content = "Enter a number from " .. minimum .. " to " .. maximum .. " seconds.", Duration = 3})
        return
    end
    setter(value)
    UpdateParryTimingLabel()
end

MainTab:CreateInput({
    Name = "Parry Hold (seconds)",
    PlaceholderText = "0.01 to 1.0",
    RemoveTextAfterFocusLost = false,
    Callback = function(text)
        SetParryTiming(text, 0.01, 1, function(value) AutoParryHold = value end)
    end,
})

MainTab:CreateInput({
    Name = "Parry Gap (seconds)",
    PlaceholderText = "0.03 to 1.0",
    RemoveTextAfterFocusLost = false,
    Callback = function(text)
        SetParryTiming(text, 0.03, 1, function(value) AutoParryGap = value end)
    end,
})

MainTab:CreateToggle({
    Name = "Auto Parry Ping Adjustment",
    CurrentValue = true,
    Flag = "AutoParryPingAdjustment",
    Callback = function(value)
        AutoParryPingAdjustment = value == true
        UpdateParryTimingLabel()
    end,
})

task.spawn(function()
    while true do
        local ok, latency = pcall(function() return LP:GetNetworkPing() end)
        UpdateParryPing(ok, latency)
        task.wait(1)
    end
end)

local function SendBlock(value)
    local remote = GetRemote("Block")
    if not remote then return false end
    return pcall(function() remote:FireServer(value) end)
end

MainTab:CreateToggle({
    Name = "Auto Parry",
    CurrentValue = false,
    Flag = "AutoParry",
    Callback = function(value)
        AutoParryEnabled = value
        AutoParryGeneration += 1
        local generation = AutoParryGeneration
        if value then
            if not GetRemote("Block") then
                Rayfield:Notify({Title = "Auto Parry", Content = "Block remote unavailable; waiting for it.", Duration = 3})
            end
            Rayfield:Notify({Title = "Auto Parry ON", Content = "Pulsing block with optional ping adjustment. Parry is not guaranteed.", Duration = 4})
            task.spawn(function()
                while AutoParryEnabled and generation == AutoParryGeneration do
                    if SendBlock(true) then
                        task.wait(GetParryHold())
                        -- A stale loop must not release a newer loop's block.
                        if not AutoParryEnabled or generation ~= AutoParryGeneration then return end
                        SendBlock(false)
                        task.wait(AutoParryGap)
                    else
                        -- Avoid a hot loop while the remote is absent or errors.
                        task.wait(0.5)
                    end
                end
            end)
        else
            SendBlock(false)
            Rayfield:Notify({Title = "Auto Parry OFF", Content = "Block pulse stopped.", Duration = 3})
        end
    end,
})

-- ATTACK WARNING ASSISTANT
-- Only delayed attacks that publish AttackWarning can be displayed. The
-- countdown starts on receipt and cannot account for network transit time.
MainTab:CreateSection("Attack Warning Assistant")
local AttackWarningLabel = MainTab:CreateLabel("Attack warnings: disabled")
local AttackWarningEnabled = false
local AttackWarningGeneration = 0
local AttackWarningRemote = nil
local AttackWarningConnection = nil
local ActiveAttackWarnings = {}

local function ClearAttackWarningConnection()
    if AttackWarningConnection then AttackWarningConnection:Disconnect() end
    AttackWarningConnection = nil
    AttackWarningRemote = nil
end

local function FiniteNumber(value)
    return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function AddAttackWarning(center, radius, delay)
    if not AttackWarningEnabled or typeof(center) ~= "Vector3" then return end
    if not (FiniteNumber(center.X) and FiniteNumber(center.Y) and FiniteNumber(center.Z)) then return end
    if not (FiniteNumber(radius) and radius > 0 and radius <= 5000) then return end
    if not (FiniteNumber(delay) and delay > 0 and delay <= 60) then return end
    if #ActiveAttackWarnings >= 32 then table.remove(ActiveAttackWarnings, 1) end
    table.insert(ActiveAttackWarnings, {center = center, radius = radius, expires = os.clock() + delay})
end

local function UpdateAttackWarningDisplay()
    local now = os.clock()
    for i = #ActiveAttackWarnings, 1, -1 do
        if ActiveAttackWarnings[i].expires <= now then table.remove(ActiveAttackWarnings, i) end
    end
    if not AttackWarningRemote then
        AttackWarningLabel:Set("Attack warnings: waiting for remote")
        return
    end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") then
        AttackWarningLabel:Set("Attack warnings: character unavailable")
        return
    end
    local nearest, nearestDistance, nearestInside
    for _, warning in ipairs(ActiveAttackWarnings) do
        -- The event does not include the server's vertical-hitbox settings.
        local dx = root.Position.X - warning.center.X
        local dz = root.Position.Z - warning.center.Z
        local distance = math.sqrt(dx * dx + dz * dz)
        local inside = distance <= warning.radius
        if not nearest or (inside and not nearestInside) or (inside == nearestInside and warning.expires < nearest.expires) then
            nearest, nearestDistance, nearestInside = warning, distance, inside
        end
    end
    if not nearest then
        AttackWarningLabel:Set("Attack warnings: no active warning")
        return
    end
    local remaining = math.max(0, nearest.expires - now)
    AttackWarningLabel:Set(string.format("Warning: ~%.1fs | %.0f / %.0f studs horizontally | %s", remaining, nearestDistance, nearest.radius, nearestInside and "inside" or "outside"))
end

MainTab:CreateToggle({
    Name = "Attack Warning Assistant",
    CurrentValue = false,
    Flag = "AttackWarningAssistant",
    Callback = function(value)
        AttackWarningEnabled = value == true
        AttackWarningGeneration += 1
        local generation = AttackWarningGeneration
        ClearAttackWarningConnection()
        ActiveAttackWarnings = {}
        if not AttackWarningEnabled then
            AttackWarningLabel:Set("Attack warnings: disabled")
            return
        end
        AttackWarningLabel:Set("Attack warnings: starting")
        task.spawn(function()
            while AttackWarningEnabled and generation == AttackWarningGeneration do
                local remote = GetRemote("AttackWarning")
                if remote ~= AttackWarningRemote then
                    ClearAttackWarningConnection()
                    ActiveAttackWarnings = {}
                    if remote then
                        AttackWarningRemote = remote
                        AttackWarningConnection = remote.OnClientEvent:Connect(AddAttackWarning)
                    end
                end
                UpdateAttackWarningDisplay()
                task.wait(0.1)
            end
        end)
    end,
})

-- STATUS COOLDOWN CHANGER
MainTab:CreateSection("Status Cooldown Changer")

StatusChangerLabel = MainTab:CreateLabel("Set Value: " .. tostring(StatusChangerValue))

MainTab:CreateInput({
    Name = "Set Value",
    PlaceholderText = "Enter number e.g. 999",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        local num = tonumber(Text)
        if num ~= nil then
            StatusChangerValue = num
            StatusChangerLabel:Set("Set Value: " .. tostring(StatusChangerValue))
            Rayfield:Notify({Title = "Status Changer", Content = "Value set to " .. tostring(StatusChangerValue), Duration = 3})
        else
            Rayfield:Notify({Title = "Status Changer", Content = "Invalid number.", Duration = 3})
        end
    end,
})

MainTab:CreateToggle({
    Name = "Status Cooldown Changer",
    CurrentValue = false,
    Flag = "StatusChanger",
    Callback = function(Value)
        StatusChangerEnabled = Value
        if Value then
            Rayfield:Notify({Title = "Status Changer ON", Content = "Setting all Statuses to " .. tostring(StatusChangerValue), Duration = 3})
            RunStatusChanger()
        else
            Rayfield:Notify({Title = "Status Changer OFF", Content = "Stopped.", Duration = 3})
        end
    end,
})

-- =====================
--        MISC TAB
-- =====================
local MiscTab = Window:CreateTab("Misc", 4483362458)

-- Local-only R6 visual shell: preserve the real character, equipment and physics.
do
    local partNames = {"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart"}
    local status = MiscTab:CreateLabel("Kai Guy appearance: disabled")
    local enabled, connection, addedConnection = false, nil, nil
    local activeCharacter, shell, bindings, hidden = nil, nil, {}, {}
    local nextAttempt = 0

    local function restore()
        Disconnect(addedConnection)
        addedConnection = nil
        for object, entry in pairs(hidden) do
            pcall(function() object[entry.property] = entry.value end)
        end
        hidden = {}
        if shell then pcall(function() shell:Destroy() end) end
        shell, activeCharacter, bindings = nil, nil, {}
    end

    local function inTool(object, character)
        local current = object
        while current and current ~= character do
            if current:IsA("Tool") then return true end
            current = current.Parent
        end
        return false
    end

    local function hide(object, character)
        if hidden[object] or inTool(object, character) then return end
        local property
        if object:IsA("BasePart") then property = "LocalTransparencyModifier"
        elseif object:IsA("Decal") or object:IsA("Texture") then property = "Transparency" end
        if property then
            local ok, value = pcall(function() return object[property] end)
            if ok then
                hidden[object] = {property = property, value = value}
                local applied = pcall(function() object[property] = 1 end)
                if not applied then hidden[object] = nil end
            end
        end
    end

    local function prepare(character)
        local human = character and character:FindFirstChildOfClass("Humanoid")
        if not human then return false, "waiting for character" end
        if human.RigType ~= Enum.HumanoidRigType.R6 then return false, "R6 character required" end
        local targets = {}
        for _, name in ipairs(partNames) do
            local part = character:FindFirstChild(name)
            if not part or not part:IsA("BasePart") then return false, "waiting for R6 body" end
            targets[name] = part
        end
        local mobs = ReplicatedStorage:FindFirstChild("Mobs")
        local template = mobs and mobs:FindFirstChild("Kai Guy")
        if not template or not template:IsA("Model") then return false, "Kai Guy model unavailable" end
        if not Workspace.CurrentCamera then return false, "camera unavailable" end
        local model = template:Clone()
        if not model then return false, "Kai Guy model cannot be cloned" end
        shell = model -- ensure partial setup is also cleaned up if anything fails
        model.Name = "KimpilKaiGuyLocal"
        local sources = {}
        for _, name in ipairs(partNames) do
            local part = model:FindFirstChild(name)
            if not part or not part:IsA("BasePart") then error("Kai Guy model missing " .. name) end
            sources[name] = part
        end
        local mappings = {}
        for _, object in ipairs(model:GetDescendants()) do
            if object:IsA("BasePart") then
                local nearest, distance
                for _, name in ipairs(partNames) do
                    local body = sources[name]
                    if object == body then nearest = name; break end
                    local d = (object.Position - body.Position).Magnitude
                    if not distance or d < distance then nearest, distance = name, d end
                end
                table.insert(mappings, {part = object, target = targets[nearest], offset = sources[nearest].CFrame:ToObjectSpace(object.CFrame)})
                object.Anchored = true
                object.CanCollide, object.CanTouch, object.CanQuery = false, false, false
                object.Massless = true
            elseif object:IsA("LuaSourceContainer") or object:IsA("JointInstance") or object:IsA("WeldConstraint")
                or object:IsA("Constraint") or object:IsA("Animator") or object:IsA("Sound")
                or object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
                or object:IsA("Fire") or object:IsA("Smoke") or object:IsA("Sparkles")
                or object:IsA("BillboardGui") or object:IsA("ProximityPrompt") then
                object:Destroy()
            elseif object:IsA("Humanoid") then
                object.RequiresNeck = false
                object.BreakJointsOnDeath = false
                object.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                object.PlatformStand = true
            end
        end
        for _, item in ipairs(mappings) do item.part.CFrame = item.target.CFrame * item.offset end
        model.Parent = Workspace.CurrentCamera
        activeCharacter, bindings = character, mappings
        for _, object in ipairs(character:GetDescendants()) do hide(object, character) end
        addedConnection = character.DescendantAdded:Connect(function(object)
            if enabled and activeCharacter == character then hide(object, character) end
        end)
        return true
    end

    MiscTab:CreateSection("Local Appearance")
    MiscTab:CreateToggle({
        Name = "Kai Guy Appearance (Local, R6)",
        CurrentValue = false,
        Flag = "KaiGuyAppearanceLocal",
        Callback = function(value)
            enabled = value == true
            Disconnect(connection)
            connection = nil
            restore()
            nextAttempt = 0
            if not enabled then status:Set("Kai Guy appearance: disabled"); return end
            status:Set("Kai Guy appearance: waiting for character")
            connection = game:GetService("RunService").RenderStepped:Connect(function()
                local character = LP.Character
                if character ~= activeCharacter then
                    if activeCharacter then restore() end
                    if os.clock() < nextAttempt then return end
                    nextAttempt = os.clock() + 0.5
                    local ok, ready, reason = pcall(prepare, character)
                    if not ok then
                        restore()
                        status:Set("Kai Guy appearance: setup failed")
                        warn("Kai Guy appearance failed:", ready)
                    elseif not ready then
                        restore()
                        status:Set("Kai Guy appearance: " .. reason)
                    else
                        status:Set("Kai Guy appearance: active (local only)")
                    end
                end
                if activeCharacter then
                    local ok, err = pcall(function()
                        for _, item in ipairs(bindings) do
                            if not item.target:IsDescendantOf(activeCharacter) then error("character body changed") end
                            item.part.CFrame = item.target.CFrame * item.offset
                        end
                        for object, entry in pairs(hidden) do
                            if object:IsDescendantOf(activeCharacter) and not inTool(object, activeCharacter) then
                                object[entry.property] = 1
                            else
                                pcall(function() object[entry.property] = entry.value end)
                                hidden[object] = nil
                            end
                        end
                    end)
                    if not ok then
                        restore()
                        status:Set("Kai Guy appearance: update failed")
                        warn("Kai Guy appearance failed:", err)
                    end
                end
            end)
        end,
    })
end

-- Asset matcher and explicitly confirmed, best-effort vanity equip requests.
do
    local enabled, entries, selection, query, dropdown = false, {}, nil, "", nil
    local result = MiscTab:CreateLabel("Outfit finder: disabled | no changes made")
    local equipStatus = MiscTab:CreateLabel("Outfit vanity: select an outfit")
    local plan, planSelection, planCharacter, planMode, equipToken, busy = nil, nil, nil, nil, 0, false
    local armorResult = MiscTab:CreateLabel("Armor matches: --")
    local headResult = MiscTab:CreateLabel("Helmet matches: --")
    local accessoryResult = MiscTab:CreateLabel("Accessory matches: --")
    local hairResult = MiscTab:CreateLabel("Hair matches: --")
    local faceResult = MiscTab:CreateLabel("Face detail matches: --")
    local colorResult = MiscTab:CreateLabel("Outfit colors: --")
    local dyeResult = MiscTab:CreateLabel("Outfit dye colors: --")
    local faceColorResult = MiscTab:CreateLabel("Face tint: --")
    local index = {}

    local function asset(value)
        if type(value) ~= "string" then return nil end
        return value:match("[?&]id=(%d+)") or value:match("^rbxassetid://(%d+)") or value:match("^(%d+)$")
    end
    local function assets(model)
        local found = {}
        for _, object in ipairs(model:GetDescendants()) do
            local kind, id
            if object:IsA("Shirt") then kind, id = "shirt", asset(object.ShirtTemplate)
            elseif object:IsA("Pants") then kind, id = "pants", asset(object.PantsTemplate)
            elseif object:IsA("SpecialMesh") or object:IsA("MeshPart") then kind, id = "mesh", asset(object.MeshId)
            elseif object:IsA("Decal") or object:IsA("Texture") then kind, id = "face", asset(object.Texture) end
            if id then found[kind .. ":" .. id] = true end
        end
        return found
    end
    local function remember(group, name, key)
        index[key] = index[key] or {}
        table.insert(index[key], {group = group, name = name})
    end
    local function buildIndex()
        index = {}
        for _, group in ipairs({"Armors", "Helmets", "Accessories", "Hairs"}) do
            local folder = ReplicatedStorage:FindFirstChild(group)
            if folder then
                for _, item in ipairs(folder:GetChildren()) do
                    for key in pairs(assets(item)) do
                        if (group == "Armors" and (key:sub(1, 6) == "shirt:" or key:sub(1, 6) == "pants:"))
                            or (group ~= "Armors" and key:sub(1, 5) == "mesh:") then
                            remember(group, item.Name, key)
                        end
                    end
                end
            end
        end
        local faces = ReplicatedStorage:FindFirstChild("Faces")
        if faces then
            for _, item in ipairs(faces:GetChildren()) do
                if item:IsA("Decal") or item:IsA("Texture") then
                    local id = asset(item.Texture)
                    if id then remember("Faces", item.Name, "face:" .. id) end
                end
            end
        end
        local details = ReplicatedStorage:FindFirstChild("FaceDetails")
        if details then
            for _, group in ipairs({"Eyes", "Mouth", "Brows"}) do
                local folder = details:FindFirstChild(group)
                if folder then
                    for _, item in ipairs(folder:GetChildren()) do
                        if item:IsA("Decal") or item:IsA("Texture") then
                            local id = asset(item.Texture)
                            if id then remember("FaceDetails", group .. ": " .. item.Name, "face:" .. id) end
                        end
                    end
                end
            end
        end
    end
    local function owned(group, name)
        local folder = LP:FindFirstChild(group)
        if folder and folder:FindFirstChild(name) then return true end
        local stats = LP:FindFirstChild("CharacterStats")
        local fields = group == "Armors" and {"Armor", "VanityArmor"} or group == "Helmets" and {"Helmet", "VanityHelmet"} or {}
        for _, field in ipairs(fields) do
            local value = stats and stats:FindFirstChild(field)
            if value and value:IsA("ValueBase") and value.Value == name then return true end
        end
        if group == "Accessories" then
            for _, listName in ipairs({"EquippedAccessories", "VanityAccessories"}) do
                local list = LP:FindFirstChild(listName)
                if list then for _, item in ipairs(list:GetChildren()) do if item:IsA("ValueBase") and item.Value == name then return true end end end
            end
        end
        return false
    end
    local function visibleAccessory(player, slot)
        local vanity = player and player:FindFirstChild("VanityAccessories")
        local equipped = player and player:FindFirstChild("EquippedAccessories")
        local v = vanity and vanity:FindFirstChild(tostring(slot))
        if v and v:IsA("ValueBase") and v.Value ~= "" then return v end
        local e = equipped and equipped:FindFirstChild(tostring(slot))
        if e and e:IsA("ValueBase") and e.Value ~= "" then return e end
        return nil
    end
    local function visibleAccessoryCount(player, name)
        local count = 0
        for slot = 1, 5 do
            local v = visibleAccessory(player, slot)
            if v and v.Value == name then count += 1 end
        end
        return count
    end
    local function getScores(model, player)
        local scores = {Armors = {}, Helmets = {}, Accessories = {}, Hairs = {}, Faces = {}, FaceDetails = {}}
        local head = model:FindFirstChild("Head")
        local headAssets = {}
        if head then
            for _, object in ipairs(head:GetDescendants()) do
                if (object:IsA("Decal") or object:IsA("Texture")) and object.Transparency < 1 then
                    local id = asset(object.Texture)
                    if id then headAssets["face:" .. id] = true end
                end
            end
        end
        for key in pairs(assets(model)) do
            for _, candidate in ipairs(index[key] or {}) do
                if (candidate.group ~= "Faces" and candidate.group ~= "FaceDetails") or headAssets[key] then
                    local group = scores[candidate.group]
                    group[candidate.name] = (group[candidate.name] or 0) + 1
                end
            end
        end
        -- Visible player equipment names are stronger evidence than a shared mesh.
        if player then
            local stats = player:FindFirstChild("CharacterStats")
            for _, pair in ipairs({{"Armors", "VanityArmor", "Armor"}, {"Helmets", "VanityHelmet", "Helmet"}}) do
                local vanity = stats and stats:FindFirstChild(pair[2])
                local normal = stats and stats:FindFirstChild(pair[3])
                local value = vanity and vanity:IsA("ValueBase") and vanity.Value ~= "" and vanity or normal
                local folder = ReplicatedStorage:FindFirstChild(pair[1])
                if value and value:IsA("ValueBase") and folder and folder:FindFirstChild(value.Value) then scores[pair[1]][value.Value] = 10000 end
            end
            local folder = ReplicatedStorage:FindFirstChild("Accessories")
            if folder then
                for slot = 1, 5 do
                    local value = visibleAccessory(player, slot)
                    if value and folder:FindFirstChild(value.Value) then scores.Accessories[value.Value] = 10000 end
                end
            end
        end
        return scores
    end
    local function sortedCandidates(scores, group)
        local candidates = {}
        for name, score in pairs(scores[group]) do
            table.insert(candidates, {name = name, score = score})
        end
        table.sort(candidates, function(a, b)
            return a.score > b.score or (a.score == b.score and a.name < b.name)
        end)
        return candidates
    end
    local function meshTint(part, mesh)
        if not part or not part:IsA("BasePart") or typeof(part.Color) ~= "Color3" then return nil, false end
        if mesh and mesh:IsA("SpecialMesh") and type(mesh.TextureId) == "string" and mesh.TextureId ~= "" then
            local vertex = mesh.VertexColor
            if typeof(vertex) == "Vector3" then
                return Color3.new(part.Color.R * math.clamp(vertex.X, 0, 1), part.Color.G * math.clamp(vertex.Y, 0, 1), part.Color.B * math.clamp(vertex.Z, 0, 1)), true
            end
            return part.Color, true
        end
        if mesh and mesh:IsA("MeshPart") then
            return part.Color, type(mesh.TextureID) == "string" and mesh.TextureID ~= ""
        end
        return part.Color, false
    end
    local function appearance(entry, model, scores)
        local info = {}
        local stats = entry.player and entry.player:FindFirstChild("CharacterStats")
        local function field(name)
            local item = stats and stats:FindFirstChild(name)
            return item and item:IsA("ValueBase") and item.Value or nil
        end
        local function listed(folder, name)
            return type(name) == "string" and name ~= "" and folder and folder:FindFirstChild(name) ~= nil
        end
        local hairs = ReplicatedStorage:FindFirstChild("Hairs")
        for _, fieldName in ipairs({"Hair", "Hair2"}) do
            local name = field(fieldName)
            if listed(hairs, name) then info[fieldName] = name end
        end
        if not info.Hair then
            local candidates = sortedCandidates(scores, "Hairs")
            if #candidates > 0 then info.Hair = candidates[1].name; info.hairSource = "shared mesh" end
        end
        -- When no shared mesh exists, a clearly named hair accessory can be
        -- compared with catalogue names. This is a name heuristic, not image matching.
        if not info.Hair and hairs then
            local bestName, bestScore
            for _, obj in ipairs(model:GetDescendants()) do
                if obj:IsA("Accessory") and obj.Name:lower():find("hair", 1, true) then
                    local name = obj.Name:lower():gsub("[^%w]", ""):gsub("hair", "")
                    if #name >= 4 then
                        for _, candidate in ipairs(hairs:GetChildren()) do
                            local key = candidate.Name:lower():gsub("[^%w]", ""):gsub("hair", "")
                            if #key >= 4 and (name:find(key, 1, true) or key:find(name, 1, true)) then
                                local score = math.min(#name, #key) / math.max(#name, #key)
                                if not bestScore or score > bestScore or (score == bestScore and candidate.Name < bestName) then
                                    bestName, bestScore = candidate.Name, score
                                end
                            end
                        end
                    end
                end
            end
            if bestName then info.Hair, info.hairSource = bestName, "name estimate" end
        end
        local function nameEstimate(folder)
            local head = model:FindFirstChild("Head")
            if not head or not folder then return nil end
            local bestName, bestScore
            for _, decal in ipairs(head:GetDescendants()) do
                if (decal:IsA("Decal") or decal:IsA("Texture")) and decal.Transparency < 1 then
                    local source = decal.Name:lower():gsub("[^%w]", ""):gsub("face", "")
                    if #source >= 4 and source ~= "decal" and source ~= "texture" and source ~= "mouth" and source ~= "brows" then
                        for _, candidate in ipairs(folder:GetChildren()) do
                            local name = candidate.Name:lower():gsub("[^%w]", ""):gsub("face", "")
                            if #name >= 4 and (source:find(name, 1, true) or name:find(source, 1, true)) then
                                local score = math.min(#source, #name) / math.max(#source, #name)
                                if not bestScore or score > bestScore or (score == bestScore and candidate.Name < bestName) then
                                    bestName, bestScore = candidate.Name, score
                                end
                            end
                        end
                    end
                end
            end
            return bestName
        end
        local details = ReplicatedStorage:FindFirstChild("FaceDetails")
        local mapped = {}
        for _, c in ipairs(sortedCandidates(scores, "FaceDetails")) do
            local group, name = c.name:match("^(%w+): (.+)$")
            if group and not mapped[group] then mapped[group] = name end
        end
        local hasDetails = false
        for _, group in ipairs({"Eyes", "Mouth", "Brows"}) do
            local folder = details and details:FindFirstChild(group)
            local name = field(group)
            if not listed(folder, name) then name = mapped[group] end
            if listed(folder, name) then info[group], hasDetails = name, true end
        end
        if not hasDetails then
            local folder = ReplicatedStorage:FindFirstChild("Faces")
            local name = field("Face")
            if not listed(folder, name) then
                local faces = sortedCandidates(scores, "Faces")
                name = faces[1] and faces[1].name
            end
            if listed(folder, name) then info.Face = name end
        end
        if info.Face and not hasDetails and details then
            -- Current Capillus UI edits separate details. Some older full-face
            -- decals have a reasonable named approximation, not an exact match.
            local legacy = {
                Hey = {"Normal", "Smile", "Good"},
                Glee = {"Glee", "Glee", "Good"},
                Chill = {"Chill", "Chill", "Good"},
                Poor = {"Poor", "Poor", "Good"},
                Hmm = {"Hmm", "Slant", "Hmm"},
                Silly = {"Normal", "Silly", "Good"},
            }
            local guess = legacy[info.Face]
            if guess and listed(details:FindFirstChild("Eyes"), guess[1])
                and listed(details:FindFirstChild("Mouth"), guess[2])
                and listed(details:FindFirstChild("Brows"), guess[3]) then
                info.Eyes, info.Mouth, info.Brows = guess[1], guess[2], guess[3]
                info.Face, info.faceSource, hasDetails = nil, "legacy face estimate", true
            end
        end
        -- A missing/empty brows decal can represent the catalogue's None.
        -- Only infer this for a layered face with both eyes and mouth matched.
        local sourceBrows = field("Brows")
        if (sourceBrows == nil or sourceBrows == "") and not info.Brows and info.Eyes and info.Mouth and details then
            local browFolder = details:FindFirstChild("Brows")
            local head = model:FindFirstChild("Head")
            local unknown = false
            if head then
                for _, decal in ipairs(head:GetDescendants()) do
                    if (decal:IsA("Decal") or decal:IsA("Texture")) and decal.Texture ~= "" and decal.Transparency < 1 then
                        local id = asset(decal.Texture)
                        local recognized = false
                        for _, c in ipairs(id and index["face:" .. id] or {}) do
                            if c.group == "FaceDetails" then recognized = true; break end
                        end
                        if not recognized then unknown = true; break end
                    end
                end
            end
            if not unknown and listed(browFolder, "None") then info.Brows = "None" end
        end
        if not hasDetails and not info.Face then
            -- Name matching is a last resort, not image-based facial recognition.
            local folder = ReplicatedStorage:FindFirstChild("Faces")
            local name = nameEstimate(folder)
            if listed(folder, name) then
                info.Face, info.faceSource = name, "name estimate"
            else
                for _, group in ipairs({"Eyes", "Mouth", "Brows"}) do
                    local detailsFolder = details and details:FindFirstChild(group)
                    local guess = nameEstimate(detailsFolder)
                    if listed(detailsFolder, guess) then info[group], info.faceSource = guess, "name estimate" end
                end
            end
        end
        for _, name in ipairs({"HairColor", "HairColor2", "SkinColor"}) do
            local value = field(name)
            if typeof(value) == "Color3" then info[name] = value end
        end
        if not info.SkinColor then
            local head = model:FindFirstChild("Head")
            if head and head:IsA("BasePart") and typeof(head.Color) == "Color3" then info.SkinColor = head.Color; info.skinSource = "head estimate" end
        end
        -- Only infer hair tint from an explicitly named hair accessory.
        if not info.HairColor and info.Hair then
            for _, obj in ipairs(model:GetChildren()) do
                if obj:IsA("Accessory") and obj.Name:lower():find("hair", 1, true) then
                    local handle = obj:FindFirstChild("Handle")
                    if handle and handle:IsA("BasePart") then
                        local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                        local color = meshTint(handle, mesh)
                        if color then info.HairColor = color; break end
                    end
                end
            end
        end
        return info
    end
    local function sameValue(a, b)
        if typeof(a) == "Color3" and typeof(b) == "Color3" then
            return math.round(a.R * 255) == math.round(b.R * 255)
                and math.round(a.G * 255) == math.round(b.G * 255)
                and math.round(a.B * 255) == math.round(b.B * 255)
        end
        return a == b
    end
    local function rgb(color)
        return string.format("%d,%d,%d", math.round(color.R * 255), math.round(color.G * 255), math.round(color.B * 255))
    end
    local function showMatches(entry)
        local model = entry.player and entry.player.Character or entry.model
        if not model then error("character unavailable") end
        local scores = getScores(model, entry.player)
        local info = appearance(entry, model, scores)
        local function summary(group)
            local candidates = sortedCandidates(scores, group)
            local out = {}
            for i = 1, math.min(5, #candidates) do
                local name = candidates[i].name
                local ownership = (group == "Armors" or group == "Helmets" or group == "Accessories") and (owned(group, name) and " [owned]" or " [not found]") or ""
                table.insert(out, name .. ownership)
            end
            return #out > 0 and table.concat(out, ", ") or "none identified"
        end
        armorResult:Set("Armor matches: " .. summary("Armors"))
        headResult:Set("Helmet matches: " .. summary("Helmets"))
        accessoryResult:Set("Accessory matches: " .. summary("Accessories"))
        hairResult:Set("Hair matches: " .. (info.Hair and (info.Hair .. " (" .. (info.hairSource or "player stats") .. ")") or summary("Hairs")))
        local parts, missing = {}, {}
        local ownStats = LP:FindFirstChild("CharacterStats")
        for _, name in ipairs({"Face", "Eyes", "Mouth", "Brows"}) do
            if info[name] then
                table.insert(parts, name .. ": " .. info[name])
                local value = ownStats and ownStats:FindFirstChild(name)
                if not value or not value:IsA("ValueBase") then table.insert(missing, name) end
            end
        end
        local text = #parts > 0 and (table.concat(parts, ", ") .. (info.faceSource and (" (" .. info.faceSource .. ")") or "")) or "none identified; no safe visual estimate"
        if #missing > 0 then text ..= " | local fields unavailable: " .. table.concat(missing, ", ") end
        faceResult:Set("Face detail matches: " .. text)
        local colors = {}
        for _, fieldName in ipairs({"HairColor", "HairColor2", "SkinColor"}) do
            local value = info[fieldName]
            if value then table.insert(colors, fieldName .. " RGB " .. rgb(value) .. (fieldName == "SkinColor" and info.skinSource and " (estimate)" or "")) end
        end
        colorResult:Set("Outfit colors: " .. (#colors > 0 and table.concat(colors, " | ") or "unavailable"))
        local head = model:FindFirstChild("Head")
        local faceColor
        if head then
            for _, decal in ipairs(head:GetDescendants()) do
                if (decal:IsA("Decal") or decal:IsA("Texture")) and typeof(decal.Color3) == "Color3" then
                    local id = asset(decal.Texture)
                    local facial = decal.Name:lower() == "face" or (info.Face and decal.Name:lower() == info.Face:lower())
                    for _, candidate in ipairs(id and index["face:" .. id] or {}) do
                        if candidate.group == "Faces" or candidate.group == "FaceDetails" then facial = true; break end
                    end
                    if facial then faceColor = decal.Color3; break end
                end
            end
        end
        faceColorResult:Set("Face tint: " .. (faceColor and ("RGB " .. rgb(faceColor) .. " (visual only; no supported tint request)") or "unavailable; no supported tint request"))
        local dyeText = {}
        if entry.player then
            local sourceStats = entry.player:FindFirstChild("CharacterStats")
            for _, item in ipairs({{"Armor", "VanityArmor", "Armor"}, {"Helmet", "VanityHelmet", "Helmet"}}) do
                local vanity = sourceStats and sourceStats:FindFirstChild(item[2])
                local normal = sourceStats and sourceStats:FindFirstChild(item[3])
                local value = vanity and vanity:IsA("ValueBase") and vanity.Value ~= "" and vanity or normal
                if value and value:IsA("ValueBase") and value.Value ~= "" then
                    local dye = value:GetAttribute("Dye")
                    table.insert(dyeText, item[1] .. " " .. value.Value .. ": " .. (typeof(dye) == "Color3" and ("RGB " .. rgb(dye)) or dye == nil and "undyed" or "unknown"))
                end
            end
            for slot = 1, 5 do
                local value = visibleAccessory(entry.player, slot)
                if value then
                    local dye = value:GetAttribute("Dye")
                    table.insert(dyeText, "Slot " .. slot .. " " .. value.Value .. ": " .. (typeof(dye) == "Color3" and ("RGB " .. rgb(dye)) or dye == nil and "undyed" or "unknown"))
                end
            end
        end
        dyeResult:Set("Outfit dye colors: " .. (#dyeText > 0 and table.concat(dyeText, " | ") or "not available from source stats"))
        result:Set("Outfit finder: shared assets only | no changes made")
        equipStatus:Set("Outfit vanity: press equip to preview")
    end
    local function refresh()
        entries = {}
        plan, planSelection, planCharacter, planMode = nil, nil, nil, nil
        equipToken += 1
        equipStatus:Set("Outfit vanity: select an outfit")
        local mobFolder = ReplicatedStorage:FindFirstChild("Mobs")
        local npcFolder = Workspace:FindFirstChild("NPCs")
        for _, pair in ipairs({{"Enemy", mobFolder}, {"NPC", npcFolder}}) do
            if pair[2] then
                for _, model in ipairs(pair[2]:GetChildren()) do
                    if model:IsA("Model") then entries[pair[1] .. ": " .. model.Name] = {model = model} end
                end
            end
        end
        local liveMobs = Workspace:FindFirstChild("Mobs")
        local liveCounts = {}
        if liveMobs then
            for _, model in ipairs(liveMobs:GetChildren()) do
                if model:IsA("Model") then
                    liveCounts[model.Name] = (liveCounts[model.Name] or 0) + 1
                    local label = "Live enemy: " .. model.Name .. " #" .. liveCounts[model.Name]
                    entries[label] = {model = model, live = true}
                end
            end
        end
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LP and player.Character then entries["Player: " .. player.Name] = {player = player} end
        end
        local names = {}
        for name in pairs(entries) do
            if query == "" or name:lower():find(query, 1, true) then table.insert(names, name) end
        end
        table.sort(names)
        selection = nil
        armorResult:Set("Armor matches: --"); headResult:Set("Helmet matches: --")
        accessoryResult:Set("Accessory matches: --"); hairResult:Set("Hair matches: --"); faceResult:Set("Face detail matches: --"); colorResult:Set("Outfit colors: --"); dyeResult:Set("Outfit dye colors: --"); faceColorResult:Set("Face tint: --")
        if dropdown then dropdown:Refresh(#names > 0 and names or {"No Results"}, true) end
        result:Set("Outfit finder: " .. #names .. " models | select one to preview")
    end
    MiscTab:CreateSection("NPC Outfit Finder")
    MiscTab:CreateToggle({
        Name = "NPC Outfit Finder",
        CurrentValue = false,
        Flag = "NPCOutfitFinder",
        Callback = function(value)
            enabled = value == true
            if enabled then
                local ok, err = pcall(function() buildIndex(); refresh() end)
                if not ok then result:Set("Outfit finder: scan failed"); warn("Outfit finder failed:", err) end
            else
                entries, index, selection = {}, {}, nil
                plan, planSelection, planCharacter, planMode = nil, nil, nil, nil
                equipToken += 1
                equipStatus:Set("Outfit vanity: finder disabled")
                if dropdown then dropdown:Refresh({"No Results"}, true) end
                result:Set("Outfit finder: disabled | no changes made")
                armorResult:Set("Armor matches: --"); headResult:Set("Helmet matches: --")
                accessoryResult:Set("Accessory matches: --"); hairResult:Set("Hair matches: --"); faceResult:Set("Face detail matches: --"); colorResult:Set("Outfit colors: --"); dyeResult:Set("Outfit dye colors: --"); faceColorResult:Set("Face tint: --")
            end
        end,
    })
    MiscTab:CreateInput({
        Name = "Search Outfit Character",
        PlaceholderText = "NPC, enemy or player name",
        RemoveTextAfterFocusLost = false,
        Callback = function(text)
            query = type(text) == "string" and text:lower() or ""
            if enabled then refresh() end
        end,
    })
    local function sourceAvailable(entry)
        if not entry then return false end
        if entry.player then return entry.player:IsDescendantOf(Players) and entry.player.Character ~= nil end
        return entry.model ~= nil and (not entry.live or entry.model:IsDescendantOf(Workspace))
    end
    dropdown = MiscTab:CreateDropdown({
        Name = "Outfit Character",
        Options = {"No Results"},
        CurrentOption = {"No Results"},
        Callback = function(option)
            selection = option and option[1]
            plan, planSelection, planCharacter, planMode = nil, nil, nil, nil
            equipToken += 1
            local model = enabled and entries[selection]
            if not model then return end
            if not sourceAvailable(model) then result:Set("Outfit finder: source unavailable; refresh list"); return end
            local ok, err = pcall(showMatches, model)
            if not ok then result:Set("Outfit finder: match failed"); warn("Outfit match failed:", err) end
        end,
    })
    MiscTab:CreateButton({
        Name = "Refresh Outfit Finder",
        Callback = function()
            if not enabled then result:Set("Outfit finder: enable first"); return end
            local ok, err = pcall(function() buildIndex(); refresh() end)
            if not ok then result:Set("Outfit finder: scan failed"); warn("Outfit finder failed:", err) end
        end,
    })
    local function vanityContains(group, name)
        if group == "Accessories" then
            local list = LP:FindFirstChild("VanityAccessories")
            if not list then return nil end
            for _, item in ipairs(list:GetChildren()) do
                if item:IsA("ValueBase") and item.Value == name then return true end
            end
            return false
        end
        local stats = LP:FindFirstChild("CharacterStats")
        local value = stats and stats:FindFirstChild(group == "Armors" and "VanityArmor" or "VanityHelmet")
        if not value or not value:IsA("ValueBase") then return nil end
        return value.Value == name
    end
    -- Dyler's slots: helmet 0, armor 1, accessory index + 1.
    local function vanitySlot(group, name, sourcePlayer, sourceSlot)
        if group == "Accessories" then
            local list = LP:FindFirstChild("VanityAccessories")
            if list then
                if sourcePlayer and sourceSlot then
                    local preferred = list:FindFirstChild(tostring(sourceSlot))
                    if preferred and preferred:IsA("ValueBase") and preferred.Value == name then return preferred, sourceSlot + 1 end
                end
                local found, number, count
                count = 0
                for _, value in ipairs(list:GetChildren()) do
                    local n = tonumber(value.Name)
                    if n and n >= 1 and n <= 5 and n % 1 == 0 and value:IsA("ValueBase") and value.Value == name then
                        found, number, count = value, n + 1, count + 1
                    end
                end
                -- Without matching indices, never guess which duplicate to recolor.
                if count == 1 and (not sourcePlayer or visibleAccessoryCount(sourcePlayer, name) == 1) then return found, number end
            end
        else
            local stats = LP:FindFirstChild("CharacterStats")
            local value = stats and stats:FindFirstChild(group == "Armors" and "VanityArmor" or "VanityHelmet")
            if value and value:IsA("ValueBase") and value.Value == name then return value, group == "Armors" and 1 or 0 end
        end
        return nil
    end
    local function sourceDye(entry, model, group, name, sourceSlot)
        if entry.player then
            local sourceValue
            if group == "Accessories" then
                local visible = sourceSlot and visibleAccessory(entry.player, sourceSlot)
                if visible and visible.Value == name then sourceValue = visible end
            else
                local stats = entry.player:FindFirstChild("CharacterStats")
                local vanity = stats and stats:FindFirstChild(group == "Armors" and "VanityArmor" or "VanityHelmet")
                local equipped = stats and stats:FindFirstChild(group == "Armors" and "Armor" or "Helmet")
                local visible = vanity and vanity:IsA("ValueBase") and vanity.Value ~= "" and vanity or equipped
                if visible and visible:IsA("ValueBase") and visible.Value == name then sourceValue = visible end
            end
            if sourceValue then
                local color = sourceValue:GetAttribute("Dye")
                if color == nil or typeof(color) == "Color3" then return true, color, sourceValue:GetAttribute("TX") == true, "player stats" end
            end
            return false
        end
        -- NPC dye state is not exposed; these are best-effort visible tints.
        if group == "Armors" then
            local shirt = model:FindFirstChildOfClass("Shirt")
            if shirt and typeof(shirt.Color3) == "Color3" then return true, shirt.Color3, false, "shirt tint estimate" end
        else
            local folder = ReplicatedStorage:FindFirstChild(group)
            local template = folder and folder:FindFirstChild(name)
            if template then
                local itemAssets = assets(template)
                for _, part in ipairs(model:GetDescendants()) do
                    if part:IsA("SpecialMesh") or part:IsA("MeshPart") then
                        local id = asset(part.MeshId)
                        local base = part:IsA("BasePart") and part or part.Parent
                        if id and itemAssets["mesh:" .. id] and base and base:IsA("BasePart") then
                            local color, textured = meshTint(base, part)
                            if color then return true, color, textured, "part tint estimate" end
                        end
                    end
                end
            end
        end
        return false
    end
    local function createPlan(entry)
        local model = entry.player and entry.player.Character or entry.model
        if not model then error("character unavailable") end
        local scores, actions, desired = getScores(model, entry.player), {}, {}
        for _, group in ipairs({"Armors", "Helmets", "Accessories"}) do
            local folder = LP:FindFirstChild(group)
            local count, plannedNames = 0, {}
            local candidates = {}
            if group == "Accessories" and entry.player then
                for sourceSlot = 1, 5 do
                    local value = visibleAccessory(entry.player, sourceSlot)
                    if value and scores.Accessories[value.Value] then
                        table.insert(candidates, {name = value.Value, sourceSlot = sourceSlot})
                    end
                end
            else
                candidates = sortedCandidates(scores, group)
            end
            for _, candidate in ipairs(candidates) do
                local item = folder and folder:FindFirstChild(candidate.name)
                local current = vanityContains(group, candidate.name)
                if current ~= nil and (current or (item and item:IsA("BoolValue"))) then
                    table.insert(desired, {group = group, name = candidate.name, sourceSlot = candidate.sourceSlot})
                    if not current and not plannedNames[candidate.name] then
                        table.insert(actions, {group = group, name = candidate.name, slot = group == "Armors" and 1 or group == "Helmets" and 0 or 3})
                        plannedNames[candidate.name] = true
                    end
                    count += 1
                    if count >= (group == "Accessories" and 5 or 1) then break end
                end
            end
        end
        local info = appearance(entry, model, scores)
        local ownStats = LP:FindFirstChild("CharacterStats")
        local mappings = {
            {"Hair", 0}, {"Hair2", 10}, {"HairColor", 1}, {"HairColor2", 11},
            {"Face", 2}, {"Eyes", 4}, {"Mouth", 5}, {"Brows", 6}, {"SkinColor", 3},
        }
        for _, mapping in ipairs(mappings) do
            local name, code = mapping[1], mapping[2]
            local own = ownStats and ownStats:FindFirstChild(name)
            local value = info[name]
            if own and own:IsA("ValueBase") and value ~= nil and not sameValue(own.Value, value) then
                table.insert(actions, {kind = "hair", field = name, code = code, value = value,
                    source = name == "Hair" and info.hairSource or name == "SkinColor" and info.skinSource or ((name == "Face" or name == "Eyes" or name == "Mouth" or name == "Brows") and info.faceSource or nil)})
            end
        end
        for _, item in ipairs(desired) do
            local found, color, tx, source = sourceDye(entry, model, item.group, item.name, item.sourceSlot)
            if found then
                local current = vanitySlot(item.group, item.name, entry.player, item.sourceSlot)
                local dye = current and current:GetAttribute("Dye")
                local already = current and sameValue(dye, color) and (color == nil or (current:GetAttribute("TX") == true) == tx)
                local ambiguous = item.group == "Accessories" and not current and vanityContains(item.group, item.name) == true
                if not already and not ambiguous then table.insert(actions, {kind = "dye", group = item.group, name = item.name, sourceSlot = item.sourceSlot, color = color, tx = tx, source = source}) end
            end
        end
        -- Facial requests are independent of equipment; attempt them first so
        -- a later rejected vanity or hair request cannot prevent face copying.
        local ordered = {}
        local facial = {Face = true, Eyes = true, Mouth = true, Brows = true}
        for _, action in ipairs(actions) do if action.kind == "hair" and facial[action.field] then table.insert(ordered, action) end end
        for _, action in ipairs(actions) do if action.kind ~= "hair" or not facial[action.field] then table.insert(ordered, action) end end
        return ordered
    end
    local function describePlan(actions)
        local names = {}
        for _, action in ipairs(actions) do
            if action.kind == "hair" then
                local value = typeof(action.value) == "Color3" and ("RGB " .. rgb(action.value)) or tostring(action.value)
                table.insert(names, action.field .. ": " .. value .. (action.source and (" (" .. action.source .. ")") or ""))
            elseif action.kind == "dye" then
                table.insert(names, "Dye " .. action.name .. (action.sourceSlot and (" (source slot " .. action.sourceSlot .. ")") or "") .. ": " .. (action.color and ("RGB " .. rgb(action.color)) or "remove dye") .. " (" .. action.source .. ")" .. (action.color and (action.tx and " [textured]" or " [pure]") or ""))
            else table.insert(names, action.group .. ": " .. action.name) end
        end
        return table.concat(names, " | ")
    end
    local function applyOutfit(faceOnly)
        if busy then equipStatus:Set("Outfit vanity: request in progress"); return end
        local entry = enabled and selection and entries[selection]
        if not entry then equipStatus:Set("Outfit vanity: select an outfit first"); return end
        if not sourceAvailable(entry) then
            plan, planSelection, planCharacter, planMode = nil, nil, nil, nil
            equipStatus:Set("Outfit vanity: source unavailable; refresh list")
            return
        end
        local mode = faceOnly and "face" or "full"
        if not plan or planSelection ~= selection or planMode ~= mode then
            local ok, actions = pcall(createPlan, entry)
            if not ok then equipStatus:Set("Outfit vanity: cannot inspect inventory"); return end
            if faceOnly then
                local facial, filtered = {Face = true, Eyes = true, Mouth = true, Brows = true}, {}
                for _, action in ipairs(actions) do
                    if action.kind == "hair" and facial[action.field] then table.insert(filtered, action) end
                end
                actions = filtered
            end
            if #actions == 0 then equipStatus:Set(faceOnly and "Outfit face: no different supported match detected" or "Outfit vanity: no new usable matches or appearance data missing"); return end
            plan, planSelection, planCharacter, planMode = actions, selection, entry.player and entry.player.Character or entry.model, mode
            local warning = faceOnly and " | face only; no auto-restore" or " | ambiguous duplicate slots skipped; costs possible, no auto-restore"
            equipStatus:Set("Preview: " .. describePlan(plan) .. warning .. " | press again to request")
            return
        end
        local sourceCharacter = entry.player and entry.player.Character or entry.model
        if sourceCharacter ~= planCharacter then
            plan, planSelection, planCharacter, planMode = nil, nil, nil, nil
            equipStatus:Set("Outfit vanity: source changed; preview again")
            return
        end
        for _, action in ipairs(plan) do
            local required = action.kind == "hair" and "Hair" or action.kind == "dye" and "Dye" or "Armor"
            if not GetRemote(required) then
                equipStatus:Set("Outfit vanity: " .. required .. " remote unavailable; no requests sent")
                return
            end
        end
        local actions, selected, token = plan, selection, equipToken
        plan, planSelection, planCharacter, planMode = nil, nil, nil, nil
        busy = true
        equipStatus:Set("Outfit vanity: requesting " .. #actions .. " changes")
        task.spawn(function()
            local completed, completedCount, faceFailures = {}, 0, {}
            local facial = {Face = true, Eyes = true, Mouth = true, Brows = true}
            local ok, message = pcall(function()
                for _, action in ipairs(actions) do
                    if #faceFailures > 0 and not (action.kind == "hair" and facial[action.field]) then
                        return "face unconfirmed: " .. table.concat(faceFailures, ", ") .. "; remaining changes skipped"
                    end
                    if token ~= equipToken or not enabled or selection ~= selected or not sourceAvailable(entry) or (entry.player and entry.player.Character ~= sourceCharacter) then return "cancelled" end
                    if action.kind == "dye" then
                        local remote = GetRemote("Dye")
                        local slot, number = vanitySlot(action.group, action.name, entry.player, action.sourceSlot)
                        if not remote or not slot then return action.name .. " dye slot unavailable; stopped" end
                        local function confirmed()
                            local actual = slot:GetAttribute("Dye")
                            return sameValue(actual, action.color) and (action.color == nil or (slot:GetAttribute("TX") == true) == action.tx)
                        end
                        if not confirmed() then
                            if action.color then remote:FireServer(number, action.color, action.tx) else remote:FireServer(number) end
                            local deadline = os.clock() + 3
                            repeat
                                task.wait(0.1)
                                if token ~= equipToken or not enabled or selection ~= selected or not sourceAvailable(entry) or (entry.player and entry.player.Character ~= sourceCharacter) then return "cancelled; check dyes" end
                                local current, slotNumber = vanitySlot(action.group, action.name, entry.player, action.sourceSlot)
                                if GetRemote("Dye") ~= remote or current ~= slot or slotNumber ~= number then return "dye slot changed; stopped" end
                            until confirmed() or os.clock() >= deadline
                            if not confirmed() then return action.name .. " dye unconfirmed; stopped" end
                        end
                    elseif action.kind == "hair" then
                        local remote = GetRemote("Hair")
                        local ownStats = LP:FindFirstChild("CharacterStats")
                        local valueObject = ownStats and ownStats:FindFirstChild(action.field)
                        if not remote or not valueObject or not valueObject:IsA("ValueBase") then return action.field .. " unavailable; stopped" end
                        local accepted = true
                        if not sameValue(valueObject.Value, action.value) then
                            accepted = pcall(function() remote:FireServer(action.code, action.value) end)
                            if accepted then
                                local deadline = os.clock() + 3
                                repeat
                                    task.wait(0.1)
                                    if token ~= equipToken or not enabled or selection ~= selected or not sourceAvailable(entry) or (entry.player and entry.player.Character ~= sourceCharacter) then return "cancelled; check appearance" end
                                    if GetRemote("Hair") ~= remote or valueObject.Parent ~= ownStats then return "appearance state changed; stopped" end
                                until sameValue(valueObject.Value, action.value) or os.clock() >= deadline
                                accepted = sameValue(valueObject.Value, action.value)
                            end
                        end
                        if not accepted then
                            if facial[action.field] then
                                table.insert(faceFailures, action.field)
                            else
                                return action.field .. " unconfirmed; stopped"
                            end
                        end
                    else
                        local remote = GetRemote("Armor")
                        if not remote then return "Armor remote unavailable; stopped" end
                        local folder = LP:FindFirstChild(action.group)
                        local item = folder and folder:FindFirstChild(action.name)
                        if not item or not item:IsA("BoolValue") then return action.name .. " no longer in inventory; stopped" end
                        local current = vanityContains(action.group, action.name)
                        if current == nil then return "vanity state unavailable; stopped" end
                        if not current then
                            remote:FireServer(action.slot, item, {V = true, F = false})
                            local deadline = os.clock() + 3
                            repeat
                                task.wait(0.1)
                                if token ~= equipToken or not enabled or selection ~= selected or not sourceAvailable(entry) or (entry.player and entry.player.Character ~= sourceCharacter) then return "cancelled; check vanity" end
                                if GetRemote("Armor") ~= remote then return "remote changed; stopped" end
                                current = vanityContains(action.group, action.name)
                                if current == nil then return "vanity state unavailable; stopped" end
                            until current or os.clock() >= deadline
                            if not current then return action.name .. " unconfirmed; stopped" end
                        end
                        table.insert(completed, action)
                    end
                    completedCount += 1
                    -- Stop if a later accessory request displaced an earlier match.
                    for _, previous in ipairs(completed) do
                        if not vanityContains(previous.group, previous.name) then return "previous match replaced; stopped" end
                    end
                end
                if #faceFailures > 0 then return "face unconfirmed: " .. table.concat(faceFailures, ", ") end
                return "confirmed " .. completedCount .. " / " .. #actions .. " changes"
            end)
            busy = false
            equipStatus:Set("Outfit vanity: " .. (ok and message or "request failed; check vanity"))
            if not ok then warn("Outfit vanity failed:", message) end
        end)
    end
    MiscTab:CreateButton({
        Name = "Equip Matched Vanity (Confirm Twice)",
        Callback = function() applyOutfit(false) end,
    })
    MiscTab:CreateButton({
        Name = "Copy Face Only (Confirm Twice)",
        Callback = function() applyOutfit(true) end,
    })
    MiscTab:CreateButton({
        Name = "Open Capillus Stylist",
        Callback = function()
            local gui = LP:FindFirstChild("PlayerGui")
            local screen = gui and gui:FindFirstChild("ScreenGui")
            local characterUI = screen and screen:FindFirstChild("Character")
            local opened = characterUI and pcall(function() characterUI.Visible = true end)
            if opened then
                equipStatus:Set("Outfit vanity: stylist opened (manual customization)")
            else
                equipStatus:Set("Outfit vanity: stylist UI unavailable")
            end
        end,
    })

end

-- NPC DIALOG
MiscTab:CreateSection("NPC Dialog")
NPCCountLabel = MiscTab:CreateLabel("NPCs Found: " .. #DialogNames)

MiscTab:CreateInput({
    Name = "Search NPC",
    PlaceholderText = "Type NPC name...",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        SearchQuery = Text
        local filtered = GetFilteredNames()
        if NPCDropdown then
            if #filtered > 0 then
                SelectedDialogNPC = filtered[1]
                NPCDropdown:Refresh(filtered, true)
            else
                SelectedDialogNPC = nil
                NPCDropdown:Refresh({"No Results"}, true)
            end
        end
    end,
})

NPCDropdown = MiscTab:CreateDropdown({
    Name = "Select NPC",
    Options = #DialogNames > 0 and DialogNames or {"None Found"},
    CurrentOption = {DialogNames[1] or "None Found"},
    Callback = function(Option)
        if Option and DialogMap[Option[1]] then SelectedDialogNPC = Option[1] end
    end,
})

MiscTab:CreateButton({
    Name = "Trigger Dialog",
    Callback = function()
        local prompt = SelectedDialogNPC and DialogMap[SelectedDialogNPC]
        if prompt and prompt:IsDescendantOf(Workspace) then
            local ok, err = pcall(function() fireproximityprompt(prompt) end)
            Rayfield:Notify({Title = ok and "Dialog Triggered" or "Dialog Error", Content = ok and ("Fired: " .. SelectedDialogNPC) or tostring(err), Duration = 3})
        else
            Rayfield:Notify({Title = "Dialog Error", Content = "No valid NPC selected.", Duration = 3})
        end
    end,
})

MiscTab:CreateButton({
    Name = "Refresh NPC List",
    Callback = function()
        ScanNPCs()
        SelectedDialogNPC = DialogNames[1] or nil
        SearchQuery = ""
        local options = #DialogNames > 0 and DialogNames or {"None Found"}
        NPCDropdown:Refresh(options, true)
        NPCCountLabel:Set("NPCs Found: " .. #DialogNames)
        Rayfield:Notify({Title = "NPC List Refreshed", Content = #DialogNames .. " NPCs found.", Duration = 3})
    end,
})

-- QuestStart(name) is used by NPC dialogs. Requests are not proof of acceptance.
do
    local snapshot = {
        "A Family Feud",
        "A Taste For Apple",
        "Archive Fishing",
        "Armory Assessment",
        "Booksmart",
        "Bounty: Bigfish",
        "Bounty: Granny",
        "Bounty: King Sandpod",
        "Bounty: The Patris",
        "Chaotic Curiosity",
        "Clash of Faiths",
        "Down In Flames",
        "Eggy Antics",
        "Elite Operations",
        "Elite Training",
        "Eyes That Sea",
        "Falling Down",
        "First Impressions",
        "Fishing For",
        "Hardy Hardware",
        "Humble Beginings",
        "Hunting Hunters",
        "Innocuous Induction",
        "Let's Fly",
        "Lost and Found",
        "Making A Masterpiece",
        "Making A Morline",
        "Mountain Myths",
        "Mr Smith",
        "My Archenemy",
        "Of Slime and Scrap",
        "One Last Time",
        "Order Up",
        "Pictures On My Mind",
        "Resonant Research",
        "Road to RockStardom",
        "Robot Rock",
        "Scholar of the Serpent",
        "Seaside Skirmish",
        "Secrets of Cobalt",
        "Set Sail",
        "Sinister Scourge",
        "Sticky Situation",
        "Swamp Sojourn",
        "The Outlaw Torn",
        "The Sandstone Throne",
        "Thief Trouble",
        "Thief World Tour",
        "To Sling A Shot",
        "Unconventional Weapons",
    }
    local names, known, selection, pending, pendingAt = {}, {}, nil, nil, nil
    local busy, cancel, refreshVersion = false, false, 0
    MiscTab:CreateSection("Quest Requests")
    local status = MiscTab:CreateLabel("Quests: snapshot list; acceptance is server-controlled")
    local source = MiscTab:CreateLabel("Quest list: reference snapshot")
    local dropdown
    local function updateNames(list, origin)
        names, known = {}, {}
        for _, name in ipairs(list) do
            if type(name) == "string" and name ~= "" and not known[name] then
                known[name] = true
                table.insert(names, name)
            end
        end
        table.sort(names)
        selection, pending, pendingAt = nil, nil, nil
        if dropdown then dropdown:Refresh(#names > 0 and names or {"No quests found"}, true) end
        source:Set("Quest list: " .. origin .. " (" .. #names .. ")")
    end
    updateNames(snapshot, "reference snapshot")
    dropdown = MiscTab:CreateDropdown({
        Name = "Quest List",
        Options = names,
        CurrentOption = {},
        Callback = function(option)
            local name = type(option) == "table" and option[1] or nil
            selection = known[name] and name or nil
            pending, pendingAt = nil, nil
        end,
    })
    local function begin(list, remote, folder)
        busy, cancel, pending, pendingAt = true, false, nil, nil
        task.spawn(function()
            local sent, attempted = {}, 0
            local outcome = "finished"
            local ok = pcall(function()
                for _, name in ipairs(list) do
                    if cancel then outcome = "cancelled"; break end
                    if LP:FindFirstChild("Quests") ~= folder then outcome = "quest folder changed; stopped"; break end
                    if GetRemote("QuestStart") ~= remote then outcome = "remote changed; stopped"; break end
                    if not folder:FindFirstChild(name) then
                        local fired = pcall(function() remote:FireServer(name) end)
                        if not fired then outcome = "request failed; stopped"; break end
                        table.insert(sent, name)
                        attempted += 1
                        status:Set("Quests: sent " .. attempted .. "/" .. #list .. "; awaiting replication")
                        task.wait(0.5)
                    end
                end
                if #sent > 0 and not cancel then task.wait(1.5) end
                if cancel then outcome = "cancelled" end
            end)
            if not ok then outcome = "error; stopped" end
            local confirmed = 0
            if LP:FindFirstChild("Quests") == folder then
                for _, name in ipairs(sent) do if folder:FindFirstChild(name) then confirmed += 1 end end
            end
            busy, cancel = false, false
            status:Set("Quests: " .. outcome .. "; " .. #sent .. " sent, " .. confirmed .. " present, " .. (#sent - confirmed) .. " unconfirmed")
        end)
    end
    local function ready()
        local folder, remote = LP:FindFirstChild("Quests"), GetRemote("QuestStart")
        if not folder then status:Set("Quests: player quest folder unavailable"); return nil end
        if not remote then status:Set("Quests: QuestStart remote unavailable"); return nil end
        return folder, remote
    end
    MiscTab:CreateButton({
        Name = "Accept Selected Quest",
        Callback = function()
            if busy then status:Set("Quests: request in progress"); return end
            pending, pendingAt = nil, nil
            if not selection or not known[selection] then status:Set("Quests: select a quest first"); return end
            local folder, remote = ready()
            if not folder then return end
            if folder:FindFirstChild(selection) then status:Set("Quests: already in your quest folder (active or completed)"); return end
            begin({selection}, remote, folder)
        end,
    })
    MiscTab:CreateButton({
        Name = "Accept All Quests (Confirm Twice / Cancel)",
        Callback = function()
            if busy then cancel = true; status:Set("Quests: cancelling; sent requests cannot be undone"); return end
            local folder, remote = ready()
            if not folder then pending, pendingAt = nil, nil; return end
            if not pending or os.clock() - pendingAt > 30 or pending.folder ~= folder or pending.remote ~= remote then
                local list = {}
                for _, name in ipairs(names) do if not folder:FindFirstChild(name) then table.insert(list, name) end end
                if #list == 0 then status:Set("Quests: all listed quests already present"); pending, pendingAt = nil, nil; return end
                pending, pendingAt = {list = list, folder = folder, remote = remote}, os.clock()
                status:Set("Quests: preview " .. #list .. " missing quests; may change progress; press again within 30s")
                return
            end
            begin(pending.list, remote, folder)
        end,
    })
    MiscTab:CreateButton({
        Name = "Refresh Quest List from Game",
        Callback = function()
            if busy then status:Set("Quests: request in progress"); return end
            refreshVersion += 1
            local version = refreshVersion
            pending, pendingAt = nil, nil
            status:Set("Quests: loading live quest catalogue")
            task.spawn(function()
                local module = ReplicatedStorage:FindFirstChild("QuestModule")
                local ok, result = pcall(function()
                    if not module or not module:IsA("ModuleScript") then error("missing QuestModule") end
                    return require(module)
                end)
                if version ~= refreshVersion then return end
                if busy then status:Set("Quests: refresh ignored during request"); return end
                if not ok or type(result) ~= "table" or type(result.Dictionary) ~= "table" then
                    status:Set("Quests: live catalogue unavailable; keeping current list")
                    return
                end
                local live = {}
                for name, definition in pairs(result.Dictionary) do
                    if type(name) == "string" and type(definition) == "table" then table.insert(live, name) end
                end
                if #live == 0 then status:Set("Quests: live catalogue empty; keeping current list"); return end
                updateNames(live, "live QuestModule")
                status:Set("Quests: live list loaded; select a quest")
            end)
        end,
    })
end

-- COOLDOWN REMOVER (Misc)
MiscTab:CreateSection("Cooldown Remover")

MiscTab:CreateDropdown({
    Name = "Select Cooldowns (Multi)",
    Options = AllCooldowns,
    CurrentOption = {"TechniqueCooldown"},
    MultipleOptions = true,
    Callback = function(Options)
        SelectedCooldowns = Options or {}
        SelectedCooldownSet = {}
        for _, name in ipairs(SelectedCooldowns) do SelectedCooldownSet[name] = true end
    end,
})

MiscTab:CreateToggle({
    Name = "Remove Selected Cooldowns",
    CurrentValue = false,
    Flag = "CooldownToggle",
    Callback = function(Value)
        CooldownToggleEnabled = Value
        if Value then
            if #SelectedCooldowns == 0 then
                Rayfield:Notify({Title = "Cooldown Remover", Content = "No cooldowns selected.", Duration = 3})
                return
            end
            StartMultiCooldownRemover()
            Rayfield:Notify({Title = "Cooldown Remover ON", Content = "Removing: " .. table.concat(SelectedCooldowns, ", "), Duration = 4})
        else
            StopMultiCooldownRemover()
            Rayfield:Notify({Title = "Cooldown Remover OFF", Content = "Cooldowns restored.", Duration = 3})
        end
    end,
})

-- CABINET
MiscTab:CreateSection("Cabinet")

MiscTab:CreateButton({
    Name = "Open Cabinet",
    Callback = function()
        local success, err = pcall(function()
            local Cabinet = Workspace.Map.SinisterSea.Observatory.Cabinet
            local prompt = nil
            for _, part in pairs(Cabinet:GetChildren()) do
                local pp = part:FindFirstChildWhichIsA("ProximityPrompt")
                if pp then prompt = pp break end
            end
            if prompt then
                fireproximityprompt(prompt)
                Rayfield:Notify({Title = "Cabinet", Content = "Cabinet opened successfully.", Duration = 3})
            else
                Rayfield:Notify({Title = "Cabinet Error", Content = "ProximityPrompt not found.", Duration = 3})
            end
        end)
        if not success then
            Rayfield:Notify({Title = "Cabinet Error", Content = "Path invalid: " .. tostring(err), Duration = 3})
        end
    end,
})

-- BANK
MiscTab:CreateSection("Bank")

MiscTab:CreateButton({
    Name = "Withdraw",
    Callback = function()
        local success, err = pcall(function()
            local remote = GetRemote("Bank")
            if not remote then error("Bank RemoteFunction is unavailable") end
            remote:InvokeServer(false, 1)
        end)
        if success then
            Rayfield:Notify({Title = "Bank", Content = "Withdraw successful.", Duration = 3})
        else
            Rayfield:Notify({Title = "Bank Error", Content = "Withdraw failed: " .. tostring(err), Duration = 3})
        end
    end,
})

MiscTab:CreateToggle({
    Name = "Auto Deposit (Loop)",
    CurrentValue = false,
    Flag = "AutoDeposit",
    Callback = function(Value)
        DepositEnabled = Value
        if Value then
            if not GetRemote("Bank") then
                Rayfield:Notify({Title = "Auto Deposit", Content = "Bank remote unavailable; waiting for it.", Duration = 3})
            end
            Rayfield:Notify({Title = "Auto Deposit ON", Content = "Looping deposit to bank.", Duration = 3})
            task.spawn(function()
                while DepositEnabled do
                    pcall(function() local remote = GetRemote("Bank"); if remote then remote:InvokeServer(true, 1) end end)
                    task.wait(0.5)
                end
            end)
        else
            Rayfield:Notify({Title = "Auto Deposit OFF", Content = "Stopped depositing.", Duration = 3})
        end
    end,
})

-- FAKE ITEMS
MiscTab:CreateSection("Fake Items")

MiscTab:CreateButton({
    Name = "Fake Items",
    Callback = function()
        local success, err = pcall(function()
            local total = FakeItems()
            Rayfield:Notify({Title = "Fake Items", Content = total .. " items injected.", Duration = 4})
        end)
        if not success then
            Rayfield:Notify({Title = "Fake Items Error", Content = tostring(err), Duration = 3})
        end
    end,
})

-- ARMOR STATS EDITOR
MiscTab:CreateSection("Armor Stats Editor")

do
    local enabled, generation = false, 0
    local status = MiscTab:CreateLabel("Agility/Jumps 99: off (client-side)")
    local lastStatus
    local function setStatus(text)
        if text ~= lastStatus then lastStatus = text; status:Set(text) end
    end
    MiscTab:CreateToggle({
        Name = "Keep Agility and Jumps at 99",
        CurrentValue = false,
        Flag = "KeepAgilityJumps99",
        Callback = function(value)
            enabled = value
            generation += 1
            local token = generation
            if not value then
                setStatus("Agility/Jumps 99: off; last local values remain")
                return
            end
            setStatus("Agility/Jumps 99: starting (client-side)")
            task.spawn(function()
                while enabled and generation == token do
                    local folder = LP:FindFirstChild("ArmorStats")
                    local problems = {}
                    for _, name in ipairs({"Agility", "Jumps"}) do
                        local stat = folder and folder:FindFirstChild(name)
                        if not stat or not (stat:IsA("IntValue") or stat:IsA("NumberValue")) then
                            table.insert(problems, name .. " unavailable")
                        else
                            local ok = pcall(function() if stat.Value ~= 99 then stat.Value = 99 end end)
                            if not ok then table.insert(problems, name .. " write failed") end
                        end
                    end
                    setStatus(#problems == 0 and "Agility/Jumps 99: active (client-side)" or ("Agility/Jumps 99: " .. table.concat(problems, ", ") .. "; retrying"))
                    task.wait(0.1)
                end
            end)
        end,
    })
end

local armorStatNames = GetArmorStatNames()
SelectedArmorStat = armorStatNames[1] or nil

ArmorStatDropdown = MiscTab:CreateDropdown({
    Name = "Select Stat",
    Options = #armorStatNames > 0 and armorStatNames or {"None Found"},
    CurrentOption = {armorStatNames[1] or "None Found"},
    Callback = function(Option)
        SelectedArmorStat = Option[1]
    end,
})

ArmorStatLiveLabel = MiscTab:CreateLabel("Current Value: --")

MiscTab:CreateInput({
    Name = "Set Stat Value",
    PlaceholderText = "Enter new value...",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        if not SelectedArmorStat then
            Rayfield:Notify({Title = "Armor Stats", Content = "No stat selected.", Duration = 3})
            return
        end
        local armorStats = LP:FindFirstChild("ArmorStats")
        if not armorStats then
            Rayfield:Notify({Title = "Armor Stats", Content = "ArmorStats not found.", Duration = 3})
            return
        end
        local stat = armorStats:FindFirstChild(SelectedArmorStat)
        if not stat then
            Rayfield:Notify({Title = "Armor Stats", Content = SelectedArmorStat .. " not found.", Duration = 3})
            return
        end
        local numVal = tonumber(Text)
        local success, err = pcall(function()
            if numVal ~= nil then stat.Value = numVal else stat.Value = Text end
        end)
        if success then
            Rayfield:Notify({Title = "Armor Stats", Content = SelectedArmorStat .. " set to: " .. tostring(stat.Value), Duration = 3})
        else
            Rayfield:Notify({Title = "Armor Stats Error", Content = tostring(err), Duration = 3})
        end
    end,
})

MiscTab:CreateButton({
    Name = "Refresh Stat List",
    Callback = function()
        local newNames = GetArmorStatNames()
        SelectedArmorStat = newNames[1] or nil
        ArmorStatDropdown:Refresh(#newNames > 0 and newNames or {"None Found"}, true)
        Rayfield:Notify({Title = "Armor Stats", Content = #newNames .. " stats found.", Duration = 3})
    end,
})

task.spawn(function()
    while task.wait(0.3) do
        if not SelectedArmorStat then
            ArmorStatLiveLabel:Set("Current Value: --")
            continue
        end
        pcall(function()
            local armorStats = LP:FindFirstChild("ArmorStats")
            if armorStats then
                local stat = armorStats:FindFirstChild(SelectedArmorStat)
                if stat then
                    ArmorStatLiveLabel:Set(SelectedArmorStat .. ": " .. tostring(stat.Value))
                else
                    ArmorStatLiveLabel:Set(SelectedArmorStat .. ": Not Found")
                end
            end
        end)
    end
end)

-- COOLDOWN REMOVER (Workspace)
MiscTab:CreateSection("Cooldown Remover")

MiscTab:CreateToggle({
    Name = "CooldownRemover",
    CurrentValue = false,
    Flag = "AttackCDRemover",
    Callback = function(Value)
        AttackCDEnabled = Value
        if Value then
            Rayfield:Notify({Title = "CooldownRemover ON", Content = "Destroying Cooldown + ClientCooldown + Rolled in Workspace." .. LP.Name, Duration = 3})
            task.spawn(function()
                while AttackCDEnabled do
                    pcall(function()
                        local playerFolder = Workspace:FindFirstChild(LP.Name)
                        if playerFolder then
                            -- Destroy Cooldown
                            local cd = playerFolder:FindFirstChild("Cooldown")
                            if cd then cd:Destroy() end

                            -- Destroy ClientCooldown
                            local ccd = playerFolder:FindFirstChild("ClientCooldown")
                            if ccd then ccd:Destroy() end

                            -- Destroy Rolled
                            local rd = playerFolder:FindFirstChild("Rolled")
                            if rd then rd:Destroy() end

                            -- Destroy Morline
                            local ml = playerFolder:FindFirstChild("Morline")
                            if ml then ml:Destroy() end

                            -- Destroy Dive
                            local dv = playerFolder:FindFirstChild("Dive")
                            if dv then dv:Destroy() end

                            -- Destroy ExplosionCooldown
                            local ec = playerFolder:FindFirstChild("ExplosionCooldown")
                            if ec then ec:Destroy() end
                        end
                    end)
                    task.wait(0)
                end
            end)
        else
            Rayfield:Notify({Title = "CooldownRemover OFF", Content = "Stopped.", Duration = 3})
        end
    end,
})

-- PLAYER INSPECTOR
MiscTab:CreateSection("Player Inspector")

local playerList = GetPlayerList()
InspectedPlayer = playerList[1] or nil

PlayerDropdown = MiscTab:CreateDropdown({
    Name = "Select Player",
    Options = #playerList > 0 and playerList or {"No Players"},
    CurrentOption = {playerList[1] or "No Players"},
    Callback = function(Option)
        InspectedPlayer = Option[1]
    end,
})

MiscTab:CreateButton({
    Name = "Refresh Player List",
    Callback = function()
        local newList = GetPlayerList()
        InspectedPlayer = newList[1] or nil
        PlayerDropdown:Refresh(#newList > 0 and newList or {"No Players"}, true)
        Rayfield:Notify({Title = "Player List Refreshed", Content = #newList .. " players found.", Duration = 3})
    end,
})

local LiveArmorLabel  = MiscTab:CreateLabel("Armor: --")
local LiveHelmetLabel = MiscTab:CreateLabel("Helmet: --")
local LiveAcc1Label   = MiscTab:CreateLabel("Acc 1: --")
local LiveAcc2Label   = MiscTab:CreateLabel("Acc 2: --")
local LiveAcc3Label   = MiscTab:CreateLabel("Acc 3: --")
local LiveAcc4Label   = MiscTab:CreateLabel("Acc 4: --")
local LiveAcc5Label   = MiscTab:CreateLabel("Acc 5: --")
local LiveSkillLabel  = MiscTab:CreateLabel("Skills: --")

task.spawn(function()
    while task.wait(0.5) do
        if not InspectedPlayer then continue end
        local player = Players:FindFirstChild(InspectedPlayer)
        if not player then
            LiveArmorLabel:Set("Armor: Player not found")
            continue
        end
        pcall(function()
            LiveArmorLabel:Set("Armor: " .. BuildItemString(player.CharacterStats.Armor))
        end)
        pcall(function()
            LiveHelmetLabel:Set("Helmet: " .. BuildItemString(player.CharacterStats.Helmet))
        end)
        local accLabels = {LiveAcc1Label, LiveAcc2Label, LiveAcc3Label, LiveAcc4Label, LiveAcc5Label}
        for i = 1, 5 do
            pcall(function()
                local equipped = player:FindFirstChild("EquippedAccessories")
                if equipped then
                    local slot = equipped:FindFirstChild(tostring(i))
                    if slot then
                        accLabels[i]:Set("Acc " .. i .. ": " .. BuildItemString(slot))
                    else
                        accLabels[i]:Set("Acc " .. i .. ": Empty")
                    end
                end
            end)
        end
        pcall(function()
            local skillTree = player:FindFirstChild("SkillTree")
            if skillTree then
                local parts = {}
                for _, skill in pairs(skillTree:GetChildren()) do
                    local state = skill.Value == 1 and "Aced" or "Based"
                    table.insert(parts, skill.Name .. ": " .. state)
                end
                LiveSkillLabel:Set("Skills: " .. (#parts > 0 and table.concat(parts, " | ") or "None"))
            end
        end)
    end
end)

-- =====================
--    REFERENCE TAB
-- =====================
-- This read-only catalogue is a snapshot, not a live inventory or stat source.
local ReferenceTab = Window:CreateTab("Reference", 4483362458)
local ReferenceCategories = {}
local ReferenceNames = {}
for category, group in pairs(ReferenceData) do
    table.insert(ReferenceCategories, category)
    local names = {}
    for name in pairs(group.entries) do table.insert(names, name) end
    table.sort(names)
    ReferenceNames[category] = names
end
table.sort(ReferenceCategories)

local ReferenceCategory = ReferenceCategories[1]
local ReferenceSearch = ""
local ReferenceEntryDropdown = nil
local ReferencePathLabel = ReferenceTab:CreateLabel("Snapshot: " .. (ReferenceData[ReferenceCategory] and ReferenceData[ReferenceCategory].path or "Unavailable"))
local ReferenceEntryLabel = ReferenceTab:CreateLabel("Select an entry to see its class")

local function ReferenceResults()
    local results = {}
    local query = string.lower(ReferenceSearch)
    for _, name in ipairs(ReferenceNames[ReferenceCategory] or {}) do
        if query == "" or string.find(string.lower(name), query, 1, true) then
            table.insert(results, name)
        end
    end
    return results
end

local function RefreshReferenceResults()
    local group = ReferenceData[ReferenceCategory]
    ReferencePathLabel:Set("Snapshot: " .. (group and group.path or "Unavailable"))
    ReferenceEntryLabel:Set("Select an entry to see its class")
    if ReferenceEntryDropdown then
        local names = ReferenceResults()
        ReferenceEntryDropdown:Refresh(#names > 0 and names or {"No Results"}, true)
    end
end

ReferenceTab:CreateDropdown({
    Name = "Snapshot Category",
    Options = ReferenceCategories,
    CurrentOption = {ReferenceCategory},
    Callback = function(option)
        if option and ReferenceData[option[1]] then
            ReferenceCategory = option[1]
            RefreshReferenceResults()
        end
    end,
})
ReferenceTab:CreateInput({
    Name = "Search Snapshot",
    PlaceholderText = "Filter by name...",
    RemoveTextAfterFocusLost = false,
    Callback = function(text)
        ReferenceSearch = text or ""
        RefreshReferenceResults()
    end,
})
local InitialReferenceResults = ReferenceResults()
ReferenceEntryDropdown = ReferenceTab:CreateDropdown({
    Name = "Reference Entry",
    Options = #InitialReferenceResults > 0 and InitialReferenceResults or {"No Results"},
    CurrentOption = {InitialReferenceResults[1] or "No Results"},
    Callback = function(option)
        local group = ReferenceData[ReferenceCategory]
        local name = option and option[1]
        local classes = group and group.entries[name]
        if not classes then
            ReferenceEntryLabel:Set("No matching snapshot entry")
            return
        end
        local details = {}
        for className, count in pairs(classes) do
            table.insert(details, className .. (count > 1 and (" × " .. count) or ""))
        end
        table.sort(details)
        ReferenceEntryLabel:Set(name .. ": " .. table.concat(details, ", "))
    end,
})

Rayfield:Notify({
   Title = "God Mode Ready",
   Content = "Fire Rate: Max | Range: 200 | Arrows: " .. #ArrowList .. " | NPCs: " .. #DialogNames,
   Duration = 5
})
