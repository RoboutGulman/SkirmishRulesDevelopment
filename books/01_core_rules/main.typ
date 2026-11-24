#import "/common/template.typ": project
#import "/common/components.typ": *

#show: project.with(
  title: "GANG SHOWDOWN",
  subtitle: "КНИГА 1: ОСНОВНЫЕ ПРАВИЛА",
  version: "1.4",
  author: "JawRippa / ComboBreaker",
)

#align(center)[
  #text(size: 8pt, style: "italic", fill: rgb("#555555"))[
    The following rulebook is a fan-made project and is heavily based upon multiple publications made by Games Workshop (Necromunda Underhive, Necromunda Rulebook 2018, Necromunda Gangs of the Underhive). It is 100% unofficial, not for commercial use and in no way endorsed by Games Workshop.
  ]
]
#pagebreak()
#include "chapters/01_intro.typ"
#include "chapters/02_general_rules.typ"
#pagebreak()
#include "chapters/03_components.typ"
#include "chapters/04_profiles.typ"
#pagebreak()
#include "chapters/05_line_of_sight_and_cover.typ"
#pagebreak()
#include "chapters/06_priority_phase.typ"
#pagebreak()
#include "chapters/07_action_phase.typ"
#pagebreak()
#include "chapters/08_movement.typ"
#pagebreak()
#include "chapters/09_terrain.typ"
#pagebreak()
#include "chapters/10_shooting.typ"
#pagebreak()
#include "chapters/11_close_combat.typ"
#pagebreak()
#include "chapters/12_hit_effects.typ"
#pagebreak()
#include "chapters/13_end_phase.typ"
#pagebreak()
#include "chapters/14_tactics.typ"
#pagebreak()
#include "chapters/15_psykers.typ"
