// =====================================================================
// Gang Showdown / Wargame Components Library (Common)
// =====================================================================

#import "/common/template.typ": color-accent, color-dark, color-border, color-header-bg, color-sub-bg, color-box-bg, color-box-border

// ---------------------------------------------------------------------
// 1. Плашка-выноска (Callout Box / Правило / Заметка автора)
// ---------------------------------------------------------------------
#let callout(title: none, body, fill: color-box-bg, border: color-box-border) = {
  block(
    width: 100%,
    stroke: (left: 3pt + border, rest: 0.5pt + rgb("#d0c8b8")),
    fill: fill,
    inset: (x: 10pt, top: 8pt, bottom: 8pt),
    radius: (right: 3pt),
    spacing: 10pt,
  )[
    #if title != none [
      #text(weight: "bold", fill: border, size: 10pt)[#title]
      #v(3pt)
    ]
    #body
  ]
}

// ---------------------------------------------------------------------
// 2. Единый профиль бойца (Fighter Statline Profile)
// ---------------------------------------------------------------------
// Единый стандартный компонент для характеристик бойцов во всех 3 книгах.
// Поддерживает как простой профиль (Book 1), так и полный профиль с экипировкой и правилами (Book 2).
#let fighter-profile(
  title: "ПРОФИЛЬ БОЙЦА",
  name: none,
  title-suffix: none,
  cost: "50 cr.",
  stats: (
    m: "5\"", ws: "4+", bs: "4+", s: "3", t: "3", w: "1",
    i: "4+", a: "1", ld: "7+", cl: "7+", wil: "7+", int: "7+"
  ),
  equipment: (),
  rules: (),
  skills: (),
  width: 100%,
) = {
  let display-title = if name != none { name } else { title }

  block(width: width, spacing: 8pt)[
    #table(
      columns: (1fr,) * 12,
      stroke: none,
      align: center + horizon,
      inset: (x: 2pt, y: 3.5pt),
      table.hline(y: 2, stroke: 1.5pt + color-accent),
      table.vline(x: 8, stroke: 1.5pt + color-accent),

      // Строка 0: Заголовок и стоимость (без слова "Цена")
      table.cell(colspan: 8, align: left + horizon)[
        #text(weight: "bold", fill: color-accent, size: 9.5pt, tracking: 0.06em)[#upper(display-title)]
        #if title-suffix != none [
          #h(4pt)
          #text(weight: "regular", fill: rgb("#666666"), size: 8.5pt)[(#title-suffix)]
        ]
      ],
      table.cell(colspan: 4, align: center + horizon)[
        #text(weight: "bold", fill: color-accent, size: 9.5pt)[#cost]
      ],

      // Строка 1: Характеристики
      [*M*], [*WS*], [*BS*], [*S*], [*T*], [*W*], [*I*], [*A*],
      table.cell(fill: rgb("#d8c6c3"))[*LD*],
      table.cell(fill: rgb("#d8c6c3"))[*CL*],
      table.cell(fill: rgb("#d8c6c3"))[*WIL*],
      table.cell(fill: rgb("#d8c6c3"))[*INT*],

      // Строка 2: Значения
      [#stats.at("m", default: "-")],
      [#stats.at("ws", default: "-")],
      [#stats.at("bs", default: "-")],
      [#stats.at("s", default: "-")],
      [#stats.at("t", default: "-")],
      [#stats.at("w", default: "-")],
      [#stats.at("i", default: "-")],
      [#stats.at("a", default: "-")],
      [#stats.at("ld", default: "-")],
      [#stats.at("cl", default: "-")],
      [#stats.at("wil", default: "-")],
      [#stats.at("int", default: "-")]
    )

    // Дополнительные свойства: экипировка, навыки, правила
    #let to-arr(val) = {
      if type(val) == array { val }
      else if type(val) == str { if val != "" { (val,) } else { () } }
      else { () }
    }
    #let eq-arr = to-arr(equipment)
    #let sk-arr = to-arr(skills)
    #let ru-arr = to-arr(rules)
    #let has-extra = eq-arr.len() > 0 or sk-arr.len() > 0 or ru-arr.len() > 0

    #if has-extra [
      #v(2pt)
      #block(
        width: 100%,
        fill: rgb("#faf8f5"),
        inset: (x: 8pt, y: 6pt),
        stroke: 0.5pt + rgb("#d0c8b8"),
        radius: 2pt,
      )[
        #if eq-arr.len() > 0 [
          #text(weight: "bold", size: 8.5pt, fill: color-accent)[Экипировка:]
          #text(size: 8.5pt)[ #eq-arr.join(", ") \ ]
        ]
        #if sk-arr.len() > 0 [
          #text(weight: "bold", size: 8.5pt, fill: color-accent)[Стартовые навыки:]
          #text(size: 8.5pt)[ #sk-arr.join(", ") \ ]
        ]
        #if ru-arr.len() > 0 [
          #text(weight: "bold", size: 8.5pt, fill: color-accent)[Особые правила:]
          #list(..ru-arr.map(r => text(size: 8.5pt)[#r]))
        ]
      ]
    ]
  ]
}

// Алиас для обратной совместимости
#let fighter-card = fighter-profile

// ---------------------------------------------------------------------
// 3. Таблица профилей оружия (Weapon Table)
// ---------------------------------------------------------------------
// Единый стандартный компонент для таблиц оружия во всех 3 книгах.
// Поддерживает как одиночные оружия, так и многопрофильные составные оружейные системы.
//
// weapons: (
//   (name: "Harpoon Launcher*", rng-s: "9\"", rng-l: "18\"", acc-s: "+2", acc-l: "-", str: "5", ap: "-1", d: "1", am: "5+", traits: "Drag, Impale", cost: "70", rarity: "–"),
//   (
//     name: "Heavy Stubber*",
//     rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "4+", traits: "Brace, Rapid Fire (2)", cost: "90", rarity: "–",
//     profiles: (
//       (name: "dum-dum", rng-s: "20\"", rng-l: "40\"", acc-s: "-1", acc-l: "-2", str: "4", ap: "-1", d: "1", am: "4+", traits: "Scarce, Brace, Rapid Fire (2), Rending", cost: "+35", rarity: "5"),
//     )
//   ),
//   (
//     name: "Seismic Cannon*",
//     profiles: (
//       (name: "short wave", rng-s: "6\"", rng-l: "12\"", acc-s: "–", acc-l: "-1", str: "6", ap: "-1", d: "2", am: "4+", traits: "Brace, Rapid Fire, Seismic", cost: "110", rarity: "8"),
//       (name: "long wave", rng-s: "12\"", rng-l: "24\"", acc-s: "-2", acc-l: "–", str: "3", ap: "-1", d: "1", am: "4+", traits: "Brace, Rapid Fire (2), Seismic", cost: "–", rarity: "–"),
//     )
//   ),
// )
#let weapon-table(
  title: none,
  category: none,
  weapons: (),
  items: (),
  note: none,
  notes: (),
  width: 100%,
) = {
  let display-title = if title != none { title } else { category }
  let weapon-list = if weapons.len() > 0 { weapons } else { items }

  // Сбор сносок
  let all-notes = ()
  if note != none { all-notes.push(note) }
  if type(notes) == array {
    all-notes += notes
  } else if notes != none {
    all-notes.push(notes)
  }

  let color-shaded = rgb("#ede3e1")

  let header-cells = ()
  let table-cells = ()

  // Строка 0 шапки
  header-cells.push(table.cell(rowspan: 2, align: left + bottom)[
    #if display-title != none {
      text(weight: "bold", fill: color-accent, size: 8.5pt, tracking: 0.04em)[#upper(display-title)]
    } else {
      text(weight: "bold", size: 8.5pt)[Weapon]
    }
  ])
  header-cells.push(table.cell(colspan: 2, align: center + bottom)[*RNG*])
  header-cells.push(table.cell(colspan: 2, align: center + bottom)[*ACC*])
  for _ in range(7) {
    header-cells.push([])
  }

  // Строка 1 шапки (подстолбцы и названия одиночных характеристик)
  header-cells.push(table.cell(align: center + bottom)[*S*])
  header-cells.push(table.cell(align: center + bottom)[*L*])
  header-cells.push(table.cell(align: center + bottom)[*S*])
  header-cells.push(table.cell(align: center + bottom)[*L*])
  header-cells.push(table.cell(align: center + bottom)[*Str*])
  header-cells.push(table.cell(align: center + bottom)[*AP*])
  header-cells.push(table.cell(align: center + bottom)[*D*])
  header-cells.push(table.cell(align: center + bottom)[*AM*])
  header-cells.push(table.cell(align: left + bottom)[*Traits*])
  header-cells.push(table.cell(align: center + bottom)[*Cost*])
  header-cells.push(table.cell(align: center + bottom)[*Rarity*])

  let fmt(val) = {
    if val == none or val == "" or val == "-" or val == "–" { "–" } else { str(val) }
  }

  let fmt-traits(t) = {
    if t == none or t == "" or t == "-" or t == "–" {
      "–"
    } else {
      text(fill: color-accent, size: 7.5pt)[#t]
    }
  }

  // Генерация строк оружия
  let weapon-idx = 0
  for w in weapon-list {
    let is-shaded = calc.odd(weapon-idx)
    let bg = if is-shaded { color-shaded } else { none }
    weapon-idx += 1

    let profiles = w.at("profiles", default: ())
    let has-base-stats = (w.at("str", default: none) != none) or (w.at("rng-s", default: none) != none) or (w.at("rng-l", default: none) != none)

    if profiles.len() == 0 or has-base-stats {
      // Оружие с характеристиками в основной строке
      table-cells.push(table.cell(fill: bg, align: left + horizon)[#w.name])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("rng-s", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("rng-l", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("acc-s", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("acc-l", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("str", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("ap", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("d", default: "1"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("am", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: left + horizon)[#fmt-traits(w.at("traits", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("cost", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(w.at("rarity", default: "–"))])
    } else {
      // Оружие без характеристик в основной строке (только название и режимы снизу)
      table-cells.push(table.cell(fill: bg, align: left + horizon)[#w.name])
      for _ in range(11) {
        table-cells.push(table.cell(fill: bg)[])
      }
    }

    // Подпрофили (режимы огня / боеприпасы)
    for p in profiles {
      let p-name = p.name
      if not p-name.starts-with("-") and not p-name.starts-with("–") {
        p-name = "– " + p-name
      }
      table-cells.push(table.cell(fill: bg, align: left + horizon)[#h(6pt) #p-name])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("rng-s", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("rng-l", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("acc-s", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("acc-l", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("str", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("ap", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("d", default: "1"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("am", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: left + horizon)[#fmt-traits(p.at("traits", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("cost", default: "–"))])
      table-cells.push(table.cell(fill: bg, align: center + horizon)[#fmt(p.at("rarity", default: "–"))])
    }
  }

  block(width: width, breakable: true, spacing: 8pt)[
    #table(
      columns: (2.4fr, 0.55fr, 0.55fr, 0.5fr, 0.5fr, 0.45fr, 0.45fr, 0.4fr, 0.5fr, 2.7fr, 0.65fr, 0.6fr),
      stroke: none,
      table.header(..header-cells),
      table.hline(stroke: 1.5pt + color-accent),
      inset: (x: 2.5pt, y: 3.5pt),
      ..table-cells
    )
    #if all-notes.len() > 0 [
      #v(2pt)
      #for n in all-notes [
        #text(size: 7.5pt, style: "italic")[#n] \
      ]
    ]
  ]
}

// ---------------------------------------------------------------------
// 4. Таблица снаряжения (Wargear / Armour Table)
// ---------------------------------------------------------------------
#let wargear-table(category: none, items: ()) = {
  let headers = ([*Предмет*], [*Цена*], [*Редкость*], [*Эффект и описание*])
  let rows = ()
  for item in items {
    rows.push([*#item.name*])
    rows.push([#item.at("cost", default: "-")])
    rows.push([#item.at("rarity", default: "О")])
    rows.push([#text(size: 8.5pt)[#item.at("effect", default: "-")]])
  }

  block(width: 100%, spacing: 8pt)[
    #if category != none [
      #text(weight: "bold", fill: color-accent, size: 10pt)[#upper(category)]
      #v(2pt)
    ]
    #table(
      columns: (1.5fr, 0.8fr, 0.8fr, 4fr),
      align: (left + top, center + top, center + top, left + top),
      stroke: 0.5pt + rgb("#d0c8b8"),
      fill: (col, row) => if row == 0 {
        color-sub-bg
      } else if calc.even(row) {
        rgb("#fbf9f6")
      } else {
        white
      },
      inset: (x: 5pt, y: 5pt),
      ..headers,
      ..rows,
    )
  ]
}

// ---------------------------------------------------------------------
// 5. Таблица D66 (Травмы, События, Сценарии)
// ---------------------------------------------------------------------
#let d66-table(title: none, items: ()) = {
  let headers = ([*D66*], [*Название*], [*Описание эффекта*])
  let rows = ()
  for item in items {
    rows.push([*#item.roll*])
    rows.push([*#item.name*])
    rows.push([#text(size: 8.5pt)[#item.effect]])
  }

  block(width: 100%, spacing: 8pt)[
    #if title != none [
      #text(weight: "bold", fill: color-accent, size: 11pt)[#title]
      #v(2pt)
    ]
    #table(
      columns: (0.7fr, 1.8fr, 4.5fr),
      align: (center + horizon, left + horizon, left + horizon),
      stroke: 0.5pt + rgb("#d0c8b8"),
      fill: (col, row) => if row == 0 { color-header-bg } else if calc.even(row) { rgb("#f2e8e6") } else { rgb("#fffaf8") },
      inset: (x: 5pt, y: 5pt),
      ..headers.map(h => text(fill: white, weight: "bold")[#h]),
      ..rows,
    )
  ]
}

// ---------------------------------------------------------------------
// 6. Матрица навыков банды (Skill Matrix)
// ---------------------------------------------------------------------
// rows: (
//   (role: "Лидер", agility: "В", brawn: "О", combat: "О", cunning: "В", ferocity: "О", leadership: "О", shooting: "-", savagery: "-"),
// )
#let skill-matrix(rows: ()) = {
  let headers = (
    [*Роль бойца*],
    [*Agility*],
    [*Brawn*],
    [*Combat*],
    [*Cunning*],
    [*Ferocity*],
    [*Leadership*],
    [*Shooting*],
    [*Savagery*],
  )
  let table-cells = ()
  for r in rows {
    table-cells.push([*#r.role*])
    table-cells.push([#r.at("agility", default: "-")])
    table-cells.push([#r.at("brawn", default: "-")])
    table-cells.push([#r.at("combat", default: "-")])
    table-cells.push([#r.at("cunning", default: "-")])
    table-cells.push([#r.at("ferocity", default: "-")])
    table-cells.push([#r.at("leadership", default: "-")])
    table-cells.push([#r.at("shooting", default: "-")])
    table-cells.push([#r.at("savagery", default: "-")])
  }

  table(
    columns: (2.2fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: (left + horizon, ..(center + horizon,) * 8),
    stroke: 0.5pt + rgb("#d0c8b8"),
    fill: (col, row) => if row == 0 {
      color-sub-bg
    } else if calc.even(row) {
      rgb("#fbf9f6")
    } else {
      white
    },
    inset: 4pt,
    ..headers,
    ..table-cells,
  )
}

// ---------------------------------------------------------------------
// 7. Металлическая ржавая плашка с фоном (Rusty Rule Frame)
// ---------------------------------------------------------------------
// Компонент плашки с текстурированным металлическим фоном (image21).
// Размещает текст и опциональный заголовок прямо поверх ржавой таблички.
#let rusty-frame(
  title: none,
  width: 10cm,
  height: auto,
  inset: (x: 18pt, top: 16pt, bottom: 16pt),
  font-size: 9.5pt,
  leading: 0.6em,
  title-size: 10.5pt,
  alignment: center,
  body,
) = {
  align(alignment)[
    #layout(size => {
      let w = if type(width) == ratio { size.width * (width / 100%) } else if width == 100% { size.width } else { width }
      let content-block = block(
        width: w,
        inset: inset,
        {
          if title != none {
            align(center)[#text(fill: white, weight: "bold", size: title-size)[#title]]
            v(4pt)
          }
          set text(fill: white, size: font-size)
          set par(justify: true, leading: leading)
          body
        }
      )
      let m = measure(content-block)
      let box-h = if height == auto { m.height } else { height }
      box(
        width: w,
        height: box-h,
        {
          place(top + left, image("assets/image21.png", width: w, height: box-h, fit: "stretch"))
          place(top + left, content-block)
        }
      )
    })
  ]
}

#let rule-frame = rusty-frame
