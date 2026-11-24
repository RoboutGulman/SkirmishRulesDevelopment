// =====================================================================
// Глава 3: Торговый пост — Оружие (Trading Post Weapons)
// =====================================================================

#import "/common/components.typ": weapon-table

= Торговый пост: Арсенал оружия

Оружие разделено по категориям. Бойцы могут приобретать оружие из Списка Дома (House Equipment List) по базовой стоимости или на общем Торговом посту в соответствии с ограничениями своего ранга.

#weapon-table(
  title: [Basic\ Weapons],
  weapons: (
    (name: "Автоган (Autogun)", rng-s: "8\"", rng-l: "24\"", acc-s: "+1", acc-l: "–", str: "3", ap: "–", d: "1", am: "4+", traits: "Rapid Fire (1)", cost: "15", rarity: "–"),
    (name: "Лазган (Lasgun)", rng-s: "18\"", rng-l: "24\"", acc-s: "+1", acc-l: "–", str: "3", ap: "–", d: "1", am: "2+", traits: "Plentiful", cost: "15", rarity: "–"),
    (
      name: "Дробовик (Shotgun)",
      profiles: (
        (name: "Solid", rng-s: "8\"", rng-l: "16\"", acc-s: "+1", acc-l: "–", str: "4", ap: "–", d: "2", am: "4+", traits: "Knockback", cost: "30", rarity: "–"),
        (name: "Scatter", rng-s: "4\"", rng-l: "8\"", acc-s: "+2", acc-l: "–", str: "2", ap: "–", d: "1", am: "4+", traits: "Scattershot", cost: "–", rarity: "–"),
      )
    ),
    (name: "Болтер (Boltgun)", rng-s: "12\"", rng-l: "24\"", acc-s: "+1", acc-l: "–", str: "4", ap: "-1", d: "2", am: "6+", traits: "Rapid Fire (1)", cost: "55", rarity: "8"),
  )
)

#weapon-table(
  title: [Pistols],
  weapons: (
    (name: "Автопистолет (Autopistol)", rng-s: "4\"", rng-l: "12\"", acc-s: "+1", acc-l: "–", str: "3", ap: "–", d: "1", am: "4+", traits: "Sidearm, Rapid Fire (1)", cost: "10", rarity: "–"),
    (name: "Стаб-ган (Stub Gun)", rng-s: "6\"", rng-l: "12\"", acc-s: "+2", acc-l: "–", str: "3", ap: "–", d: "1", am: "4+", traits: "Sidearm", cost: "5", rarity: "–"),
    (name: "Болт-пистолет (Bolt Pistol)", rng-s: "6\"", rng-l: "12\"", acc-s: "+1", acc-l: "–", str: "4", ap: "-1", d: "2", am: "6+", traits: "Sidearm", cost: "45", rarity: "8"),
    (
      name: "Плазма-пистолет (Plasma Pistol)",
      profiles: (
        (name: "low (Plasma)", rng-s: "6\"", rng-l: "12\"", acc-s: "+2", acc-l: "–", str: "5", ap: "-1", d: "1", am: "5+", traits: "Sidearm", cost: "50", rarity: "9"),
        (name: "max (Plasma)", rng-s: "6\"", rng-l: "12\"", acc-s: "+1", acc-l: "–", str: "7", ap: "-2", d: "2", am: "5+", traits: "Sidearm, Unstable", cost: "–", rarity: "–"),
      )
    ),
  )
)

#weapon-table(
  title: [Melee\ Weapons],
  weapons: (
    (name: "Боевой нож (Fighting Knife)", rng-s: "E", rng-l: "–", acc-s: "–", acc-l: "–", str: "S", ap: "-1", d: "1", am: "–", traits: "Backstab, Melee", cost: "15", rarity: "–"),
    (name: "Цепной меч (Chainsword)", rng-s: "E", rng-l: "–", acc-s: "+1", acc-l: "–", str: "S+1", ap: "-1", d: "1", am: "–", traits: "Parry, Rending, Melee", cost: "25", rarity: "7"),
    (name: "Спад-джек Голиафов (Spud-jacker)", rng-s: "E", rng-l: "–", acc-s: "–", acc-l: "–", str: "S+1", ap: "–", d: "1", am: "–", traits: "Knockback, Melee", cost: "15", rarity: "–"),
    (name: "Силовой топор (Power Axe)", rng-s: "E", rng-l: "–", acc-s: "–", acc-l: "–", str: "S+2", ap: "-2", d: "2", am: "–", traits: "Power, Disarm, Melee", cost: "35", rarity: "8"),
  )
)

#weapon-table(
  title: [Special\ Weapons],
  weapons: (
    (
      name: "Гранатомет (Grenade Launcher)",
      profiles: (
        (name: "frag grenade", rng-s: "6\"", rng-l: "24\"", acc-s: "–", acc-l: "-1", str: "3", ap: "–", d: "1", am: "6+", traits: "Blast (3\"), Knockback", cost: "65", rarity: "8"),
        (name: "krak grenade", rng-s: "6\"", rng-l: "24\"", acc-s: "–", acc-l: "-1", str: "6", ap: "-2", d: "D3", am: "6+", traits: "Demolition", cost: "–", rarity: "–"),
      )
    ),
    (
      name: "Плазмаган (Plasma Gun)",
      profiles: (
        (name: "low (Plasma)", rng-s: "12\"", rng-l: "24\"", acc-s: "+2", acc-l: "–", str: "5", ap: "-1", d: "1", am: "5+", traits: "Rapid Fire (1)", cost: "100", rarity: "9"),
        (name: "max (Plasma)", rng-s: "12\"", rng-l: "24\"", acc-s: "+1", acc-l: "–", str: "7", ap: "-2", d: "2", am: "5+", traits: "Rapid Fire (1), Unstable", cost: "–", rarity: "–"),
      )
    ),
  )
)

#pagebreak()

#weapon-table(
  title: [Trading\ Post\ Heavy\ Weapons],
  weapons: (
    (name: "Harpoon Launcher*", rng-s: "9\"", rng-l: "18\"", acc-s: "+2", acc-l: "–", str: "5", ap: "-1", d: "1", am: "5+", traits: "Drag, Impale", cost: "70", rarity: "–"),
    (
      name: "Heavy Stubber*",
      rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "4+", traits: "Brace, Rapid Fire (2)", cost: "90", rarity: "–",
      profiles: (
        (name: "dum-dum", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "4+", traits: "Scarce, Brace, Rapid Fire (2), Rending", cost: "+35", rarity: "5"),
        (name: "armour piercing", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-2", d: "1", am: "4+", traits: "Scarce, Brace, Rapid Fire (2), Shred", cost: "+35", rarity: "6"),
        (name: "incendiary", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "4+", traits: "Scarce, Brace, Rapid Fire (2), Blaze (1)", cost: "+35", rarity: "7"),
        (name: "static", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "5+", traits: "Scarce, Brace, Rapid Fire (2), Shock", cost: "+40", rarity: "8"),
        (name: "rad", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "4+", traits: "Limited, Brace, Rapid Fire (2), Rad-Phage (4+)", cost: "+35", rarity: "8"),
        (name: "warp (Prestige)", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "5", ap: "-2", d: "1", am: "4+", traits: "Limited, Brace, Rapid Fire (2), Cursed", cost: "+45", rarity: "9"),
      )
    ),
    (name: "Mining laser*", rng-s: "16\"", rng-l: "24\"", acc-s: "-1", acc-l: "-2", str: "7", ap: "-2", d: "2", am: "5+", traits: "Brace, Impale", cost: "95", rarity: "7"),
    (name: "Heavy Flamer*", rng-s: "–", rng-l: "T", acc-s: "–", acc-l: "–", str: "5", ap: "-2", d: "1", am: "4+", traits: "Template, Torrent (3\"), Blaze (4)", cost: "145", rarity: "8"),
    (
      name: "Seismic Cannon*",
      profiles: (
        (name: "short wave", rng-s: "6\"", rng-l: "12\"", acc-s: "–", acc-l: "-1", str: "6", ap: "-1", d: "2", am: "4+", traits: "Brace, Rapid Fire, Seismic", cost: "110", rarity: "8"),
        (name: "long wave", rng-s: "12\"", rng-l: "24\"", acc-s: "-2", acc-l: "–", str: "3", ap: "-1", d: "1", am: "4+", traits: "Brace, Rapid Fire (2), Seismic", cost: "–", rarity: "–"),
      )
    ),
    (name: "Heavy Bolter*", rng-s: "18\"", rng-l: "36\"", acc-s: "-1", acc-l: "-1", str: "5", ap: "-2", d: "2", am: "5+", traits: "Brace, Rapid Fire (2)", cost: "140", rarity: "9"),
    (name: "Autocannon*", rng-s: "24\"", rng-l: "48\"", acc-s: "-1", acc-l: "-1", str: "7", ap: "-1", d: "2", am: "5+", traits: "Brace, Rapid Fire, Shred", cost: "145", rarity: "9"),
    (
      name: "Missile Launcher*",
      profiles: (
        (name: "frag missile", rng-s: "24\"", rng-l: "48\"", acc-s: "–", acc-l: "-1", str: "4", ap: "-1", d: "1", am: "4+", traits: "Brace, Blast (5\"), Knockback", cost: "130", rarity: "9"),
        (name: "krak missile", rng-s: "24\"", rng-l: "48\"", acc-s: "–", acc-l: "-1", str: "4", ap: "-1", d: "1", am: "4+", traits: "Limited, Brace, Blast (3\"), Demolition", cost: "+20", rarity: "8"),
      )
    ),
    (
      name: "Plasma Cannon*",
      profiles: (
        (name: "low (Plasma)", rng-s: "18\"", rng-l: "36\"", acc-s: "-1", acc-l: "-1", str: "7", ap: "-1", d: "2", am: "5+", traits: "Brace, Blast (3\"), Scarce", cost: "150", rarity: "11"),
        (name: "max (Plasma)", rng-s: "18\"", rng-l: "36\"", acc-s: "-1", acc-l: "-1", str: "8", ap: "-2", d: "2", am: "5+", traits: "Brace, Blast (3\"), Scarce, Rapid Fire, Unstable", cost: "–", rarity: "–"),
      )
    ),
    (name: "Grav cannon*", rng-s: "12\"", rng-l: "24\"", acc-s: "–", acc-l: "-1", str: "3", ap: "*", d: "2", am: "5+", traits: "Brace, Blast (5\"), Seismic, Graviton Pulse", cost: "140", rarity: "11"),
    (name: "Lascannon*", rng-s: "24\"", rng-l: "48\"", acc-s: "-1", acc-l: "-1", str: "9", ap: "-3", d: "3", am: "5+", traits: "Brace, Impale, Scarce", cost: "150", rarity: "12"),
    (name: "Multi-melta*", rng-s: "10\"", rng-l: "24\"", acc-s: "-1", acc-l: "-1", str: "8", ap: "-4", d: "3", am: "5+", traits: "Brace, Blast (3\"), Melta, Scarce", cost: "180", rarity: "12"),
  ),
  note: "*При экипировке это оружие занимает 2 инвентарных слота вместо 1."
)
