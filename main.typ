#import "@preview/cmarker:0.1.10"

// Задаем красный маркер для ошибок
//  #let error-marker(it) = highlight(fill: red.lighten(60%), extent: 2pt, it)

// Ищем слипшиеся инициалы (Буква.Буква.)
// #show regex("\p{L}\.\p{L}\."): it => error-marker(it)

#let note(filename) = {
  cmarker.render(read(filename))
}

#let doc-year = {context document.date.year()}

#show heading: set text(hyphenate: false)

#set document(
  title: "Заметки по йоге",
  author:"Антон Митусов",
  date: datetime.today(),
)

#set par(
  justify: true,
  leading: 0.85em,      // Идеальный межстрочный интервал для 11pt шрифта
  first-line-indent: 0.6cm, // Классический абзацный отступ (красная строка)
  spacing: 0.85em
)

#set text(
  lang: "ru",
  font: "PT Serif",
  hyphenate: true,
  size: 11pt,
  features: ("liga": 1, "onum": 1),
  tracking: 0.12pt
)

#set page(
  margin: (
    inside: 3.5cm,
    outside: 3.5cm,   
    top: 3.5cm,
    bottom: 4.5cm   
  ),
)

// Титул
#page()[
  #set align(center)
  
  #context document.author.at(0)
  
  #v(1fr)
  #title()
  
  #v(2fr)
  
  Москва\
  #doc-year

  #v(1em)
  
  #text(size: 0.7em)[
    © Митусов А. Ю., 2019--#doc-year
  ]
]

// Заголовки
// Все заголовки первого уровня далее, будут
// начинаться с нового листа.
#set heading(numbering: none) 

#show heading.where(level: 1): it =>  { 
  pagebreak(weak: true)
  //if it.numbering != none {
  //  block[ 
  //    #text(0.7em)[#counter(heading).display()]\
  //    #it.body\
  //  ] 
  //else {it}
  {it}
  v(0.7em) //block(below: 0.65em)
}

#outline()

#set par(
   justify: true,
   first-line-indent: 1cm,
   spacing: 0.7em,
)

// Правило: если абзац начинается с тире, убираем отступ
// для прямой речи.
#show regex("^—\s*.+"): it => {
 par(first-line-indent:(amount: 0cm, all: true))[#it]
}

#show regex("^(Вопрос|Ответ):"): it => {
  heading(level: 2, outlined: false, it)
}

#counter(page).update(0)
#set page(numbering: "1")

#set page(
footer: context {
    let page-num = counter(page).get().first()
    align(center)[
      #set text(
        size: 9pt,            // Маленький размер для деликатного вида
        fill: rgb("#7f7f7f"), // Благородный приглушенный серый цвет
        tracking: 1.5pt       // Разреженный интервал между цифрами (кернинг)
      )
      #page-num
    ]
  }
)

#note("00-who-i-am.md")

#show heading.where(level: 1):set heading(numbering: "§ 1.")

#note("01-hunters-ceremony.md")
#note("02-yoga-is.md")
#note("03-sensor-loop.md")
#note("04-dont-look.md")
#note("05-concentration-of-flower.md")
#note("06-kung-fu.md")
#note("07-non-plan.md")
#note("08-10000-buckets.md")
#note("09-laser-practice.md")
#note("10-smooth-practice.md")
#note("11-not-for-everyone.md")
#note("12-understanding.md")
#note("13-book.md")
#note("14-breath.md")
#note("15-asana.md")
#note("16-asana-for-mind.md")
#note("17-dynamics.md")
#note("18-natural-teacher.md")
#note("19-mindfulness.md")
#note("20-exercise.md")
#note("21-eyes.md")
#note("22-matisse.md")
#note("23-effective-practice.md")
#note("24-reflection.md")
#note("25-relict.md")
#note("26-refuge.md")
#note("27-yoga-and-time.md")
#note("28-who-is-teacher.md")
#note("29-non-absolute.md")
#note("30-dwarf-sandwich.md")
#note("31-melting-practice.md")
#note("32-talking-about-yoga.md")
#note("33-tension-in-asana.md")
#note("34-alcohol.md")
#note("35-nothing-to-achieve.md")
#note("36-theory.md")
#note("37-grow-fingers.md")
#note("38-who-about-yoga.md")
#note("39-eq-religion.md")
#note("40-eq-culture.md")
#note("41-eq-diet.md")
#note("42-eq-theory.md")
#note("43-asana-meditation-argument.md")
#note("44-dont-touch.md")
#note("45-quick-guide.md")
#note("46-yoga-what-why-how.md")
#note("47-escape-from-reality.md")
#note("48-yoga-little-death.md")
#note("49-yama-niyama.md")
#note("50-brain-to-100.md")
#note("51-between-asanas.md")
#note("52-insight.md")
#note("53-doesnt-work-out.md")
#note("54-hope-and-clean.md")
#note("55-no-no-patience.md")
#note("56-independent.md")
#note("57-teaching-yoga.md")
#note("58-absolute-health.md")
#note("59-yoga-and-worldview.md")
#note("60-pot.md")
#note("61-will.md")
#note("62-circle.md")
#note("63-meaning-of-life.md")
#note("64-non-doing.md")
#note("65-seriously.md")
#note("66-god.md")
#note("67-forget.md")
#note("68-gold-fish.md")
#note("69-one-many.md")
#note("70-techno.md")
#note("71-weighty.md")
#note("72-ideal-psyche.md")
#note("73-class.md")
#note("74-sutra-2-47.md")
#note("75-mudra.md")
