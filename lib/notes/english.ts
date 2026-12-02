import type { Note } from "./types";

/* English chapter notes, in MDCAT syllabus order. See lib/notes/types.ts. Every rule here is one the bank's checked
   explanations for the chapter already teach, written again as short notes. */
export const english: Record<string, Note> = {
  "vocabulary-in-context": {
    sections: [
      { h: "Reading a word from its sentence", points: [
        "Read the whole sentence before the options. The words around the blank usually define it, give an example or set up a contrast.",
        "Contrast words (but, although, unlike, however) tell you the missing word means the opposite of a nearby idea.",
        "Restatement words (that is, in other words, a colon or a pair of dashes) tell you the missing word repeats an idea already given.",
        "Put your chosen word back into the sentence. If the sentence now says something odd, the word is wrong even if its dictionary meaning is close.",
      ] },
      { h: "Prefixes", points: [
        "Not: un-, in-, im-, il-, ir- and dis-. Il- comes before l (illegible) and ir- before r (irregular).",
        "Hypo- means under or below normal and hyper- means above normal: hypoglycaemia is low blood sugar.",
        "Bi- means two (bilateral, on both sides). Anti- means against (antiseptic works against infection).",
        "Brady- means slow and tachy- means fast: bradycardia is a slow heart rate.",
      ] },
      { h: "Roots and suffixes", points: [
        "Chron means time: a chronic illness lasts a long time and a chronology puts events in time order.",
        "Cardi means heart, pulmon means lung, ren and nephr mean kidney, glyc means sugar and -aemia means blood.",
        "-itis means inflammation (tonsillitis, arthritis). -logy means the study of something. -ectomy means cutting out.",
        "-ous and -ful make adjectives, -ly usually makes adverbs, and -tion and -ment make nouns.",
      ] },
    ],
    facts: [
      ["hypo- / hyper-", "below normal / above normal"],
      ["brady- / tachy-", "slow / fast"],
      ["-itis", "inflammation"],
      ["-ectomy", "surgical removal"],
      ["chron", "time"],
      ["il- / ir-", "not, before l / before r"],
      ["Renal", "relating to the kidneys"],
      ["Pulmonary", "relating to the lungs"],
    ],
    slips: [
      "Choosing the word you know best instead of the word the sentence needs. Test each option in the blank.",
      "Missing a contrast word such as although or but, and picking a word that agrees with the first half of the sentence.",
      "Reading a prefix as a whole word: inflammable means easily set on fire, not unable to burn.",
    ],
  },

  "synonyms-and-antonyms": {
    sections: [
      { h: "Synonyms and antonyms", points: [
        "A synonym has nearly the same meaning in that sentence. An antonym has the opposite meaning.",
        "Fix the part of speech first. An adjective's synonym is an adjective, never a noun or a verb.",
        "When the question asks for an antonym, one option is often a synonym placed there as a trap.",
        "Learn words in opposite pairs: verbose and concise, timid and bold, lenient and strict.",
      ] },
      { h: "Shades of meaning", points: [
        "Words in one family differ in strength. Annoyance, irritation and displeasure are mild; fury is the strongest.",
        "Phrases such as \"not merely\" and \"did not just\" ask for a stronger word: famished, not hungry; loathed, not disliked.",
        "Some words carry praise and others blame. Determined praises firmness; stubborn and obstinate criticise it.",
        "Thrifty and economical are positive ways to describe careful spending. Miserly and stingy are negative.",
      ] },
      { h: "Homophones", points: [
        "Homophones sound the same but differ in spelling and meaning, so the grammar of the sentence decides.",
        "Advice (with c) is the noun and advise (with s) is the verb: \"the doctor's advice\", \"the doctor advised rest\".",
        "Affect is usually the verb (to influence). Effect is usually the noun (a result).",
        "Lose is a verb (to misplace). Loose is an adjective (not tight). Their means belonging to them.",
      ] },
      { h: "Word pairs (analogies)", points: [
        "Name the link between the first pair in a short sentence, then find the pair with the same link.",
        "Common links: worker and workplace, tool and user, part and whole, adjective and the organ it describes, opposites.",
        "Keep the order: if the first pair is part : whole, the answer must also be part : whole, not whole : part.",
      ] },
    ],
    facts: [
      ["Verbose", "using too many words (opposite: concise)"],
      ["Lenient", "not strict"],
      ["Amiable", "friendly"],
      ["Inevitable", "unavoidable"],
      ["Famished", "extremely hungry"],
      ["Loathe", "to hate intensely"],
      ["Sardonic", "grimly mocking"],
      ["Scalpel : surgeon", "brush : painter"],
    ],
    slips: [
      "Picking a synonym when the stem asks for the antonym. Underline the word ANTONYM before choosing.",
      "Choosing a word of the right meaning but the wrong strength or the wrong tone (praise or blame).",
      "Reversing an analogy, so that a whole : part answer is given for a part : whole pair.",
    ],
  },

  "reading-and-figurative-language": {
    sections: [
      { h: "Reading a passage", points: [
        "The main idea is the point every sentence supports. It is wider than a single detail and narrower than the whole topic.",
        "For a detail question, scan for the key word from the stem and read the sentence around it. The answer is stated there.",
        "An inference is not stated but must follow from what is stated. Reject options that add facts the passage never gives.",
        "Phrases like \"not merely ... but\" show the writer going further than the first idea. The second part is the main claim.",
      ] },
      { h: "Tone and purpose", points: [
        "Tone is the writer's attitude: admiring, critical, neutral, ironic. Look at the adjectives the writer chooses.",
        "Quotation marks around one word can show the writer repeating someone else's label without agreeing with it.",
        "Verbal irony says the opposite of what is meant, as when a coach calls a 10-0 loss brilliant.",
        "Situational irony is an outcome opposite to what was expected. Dramatic irony is when the audience knows what a character does not.",
      ] },
      { h: "Figures of speech", points: [
        "Simile: a comparison with like or as. Metaphor: one thing is said to be another, with no like or as.",
        "Personification gives human actions to non-human things, as in \"the wind whispered\".",
        "Hyperbole is deliberate exaggeration. An oxymoron joins opposite words, as in \"deafening silence\".",
        "Alliteration repeats the opening consonant sound. Onomatopoeia uses words that sound like the noise (buzz, hiss).",
      ] },
      { h: "Imagery, satire and parody", points: [
        "Imagery is named by the sense it appeals to: visual (sight), auditory (sound), olfactory (smell), gustatory (taste), tactile (touch).",
        "Satire uses humour, irony and exaggeration to criticise people or institutions, usually hoping for change.",
        "A parody is a comic imitation of a known work or style, exaggerated to make fun of it.",
      ] },
    ],
    facts: [
      ["Simile", "comparison with like or as"],
      ["Metaphor", "comparison without like or as"],
      ["Oxymoron", "two opposite words together"],
      ["Hyperbole", "deliberate exaggeration"],
      ["Onomatopoeia", "a word that imitates a sound"],
      ["Olfactory imagery", "smell"],
      ["Gustatory imagery", "taste"],
      ["Tactile imagery", "touch"],
    ],
    slips: [
      "Choosing an option that is true in real life but not stated or implied in the passage.",
      "Taking one detail for the main idea because it appears in the first sentence.",
      "Calling every comparison a metaphor. If the line uses like or as, it is a simile.",
    ],
  },

  "pronoun-antecedent-agreement": {
    sections: [
      { h: "Agreement in number", points: [
        "A pronoun agrees with the noun it stands for (its antecedent) in number, person and gender.",
        "Each, every, either, neither, one, everyone and anybody are singular: \"Each of the girls has finished her homework.\"",
        "Two antecedents joined by and are plural: \"Ahmed and Bilal finished their project.\"",
        "With either ... or and neither ... nor, the pronoun agrees with the nearer antecedent.",
      ] },
      { h: "Collective nouns and person", points: [
        "A group acting as one unit takes a singular pronoun: \"The committee made its decision.\"",
        "A group whose members act separately takes a plural pronoun: \"The jury argued among themselves.\"",
        "Keep the same person throughout: \"One should keep one's promises\", and \"a student ... he or she\".",
        "A pronoun reference is unclear when it could point to two nouns. Repeat the noun if needed.",
      ] },
      { h: "Pronoun case", points: [
        "Subject forms: I, he, she, we, they, who. Object forms: me, him, her, us, them, whom.",
        "After a preposition use the object form: between you and me, except him, to Ali and me.",
        "Test a pair by removing the other name: \"Sana and I went\" (I went), \"gave it to Ali and me\" (gave it to me).",
        "After than, use the form the full clause needs: \"She is taller than I (am).\"",
        "Its (no apostrophe) is possessive. It's means it is or it has.",
      ] },
      { h: "Relative and reflexive pronouns", points: [
        "Who is the subject form for people, whom the object form, whose the possessive (for people and things), which for things.",
        "Find the pronoun's job inside its own clause: \"the doctor who (I thought) would operate\" takes who.",
        "A non-defining clause, set off by commas, uses which for things, never that.",
        "A reflexive pronoun (himself) points back to the subject of the same clause. Placed after a noun for emphasis, it is intensive.",
      ] },
    ],
    facts: [
      ["Each, every, neither, one", "singular"],
      ["A and B", "plural pronoun"],
      ["Either A or B", "agrees with B (the nearer)"],
      ["After a preposition", "object form: me, him, whom"],
      ["Possessive of it", "its"],
      ["Possessive relative pronoun", "whose"],
    ],
    slips: [
      "Writing \"between you and I\". Between is a preposition, so it is between you and me.",
      "Letting a plural noun after of decide the pronoun: \"one of the girls ... her\", not their.",
      "Using it's (it is) where the possessive its is needed.",
    ],
  },

  tenses: {
    sections: [
      { h: "Present tenses", points: [
        "Simple present: habits, routines, timetables and general truths. A third person singular verb takes -s: \"Ali goes to college.\"",
        "Present continuous (am/is/are + -ing): actions happening now, often after Look! or Listen!",
        "Present perfect (has/have + past participle): experience up to now, and actions from the past still going on, with since or for.",
        "Present perfect continuous (has/have been + -ing): an action that started in the past and is still going on, with its length.",
        "\"This is the first time\" is followed by the present perfect: \"This is the first time I have watched it.\"",
      ] },
      { h: "Past tenses", points: [
        "Simple past: a finished action at a stated past time (yesterday, last year). Never use the present perfect with these words.",
        "Past continuous (was/were + -ing): a longer action in progress, often interrupted by a short action in the simple past.",
        "Past perfect (had + past participle): the earlier of two past actions. \"The train had left when we reached.\"",
        "Past perfect continuous (had been + -ing): an action that ran for a time up to a past moment.",
      ] },
      { h: "Future forms", points: [
        "Future continuous (will be + -ing): an action in progress at a future moment, such as this time tomorrow.",
        "Future perfect (will have + past participle): finished before a future deadline, usually with by.",
        "After when, as soon as, before, after and until, use a present tense for the future: \"I will call as soon as I reach.\"",
      ] },
      { h: "Conditionals, wishes and stative verbs", points: [
        "Zero: if + present, present (general truths). First: if + present, will + verb (real future).",
        "Second: if + past, would + verb (imagined present). Third: if + had + past participle, would have + past participle (imagined past).",
        "Use were for every person in unreal conditions: \"If I were you\". Unless means if not.",
        "Wish about now takes the past simple. Wish about the past takes the past perfect. \"It's high time\" takes the past simple.",
        "Stative verbs (know, believe, own, and taste or weigh describing a quality) are not used in continuous forms.",
      ] },
    ],
    facts: [
      ["Since", "a starting point (since 2015)"],
      ["For", "a length of time (for three hours)"],
      ["First conditional", "if + present, will + verb"],
      ["Second conditional", "if + past, would + verb"],
      ["Third conditional", "if + had done, would have done"],
      ["Future perfect", "will have + past participle"],
      ["After did / did not", "base form of the verb"],
      ["Used to + verb", "a past habit that has stopped"],
    ],
    slips: [
      "Present perfect with a finished time: \"I have visited Murree last year\" is wrong; it is \"I visited\".",
      "Will in a time clause: \"as soon as I will reach\" is wrong; it is \"as soon as I reach\".",
      "Continuous forms of stative verbs: \"I am knowing the answer\" is wrong; it is \"I know\".",
      "Putting would in the if clause: \"If I would know\" should be \"If I knew\".",
    ],
  },

  "infinitives-and-gerunds": {
    sections: [
      { h: "Infinitives", points: [
        "A to-infinitive can act as a noun (\"To err is human\"), an adjective (\"work to do\") or an adverb of purpose (\"came to learn\").",
        "After decide, hope, plan, want, agree, afford, expect and refuse, use the to-infinitive.",
        "Advise, tell and ask + object take the to-infinitive: \"advised him to drink more water\".",
        "Too + adjective + to-infinitive means the action cannot happen: \"too hot to drink\".",
        "Perfect infinitive (to have + past participle) shows an earlier action: \"He is said to have founded the company.\"",
      ] },
      { h: "Bare infinitives", points: [
        "Make and let + object take the base verb with no to: \"made me wash\", \"let me use\".",
        "Had better and would rather take the base verb: \"You had better see a doctor.\"",
        "In the passive, to comes back: \"I was made to wash the dishes.\"",
      ] },
      { h: "Gerunds", points: [
        "A gerund is an -ing form used as a noun: as subject (\"Swimming strengthens the heart\"), object or complement.",
        "After enjoy, avoid, finish, mind, deny, admit, suggest and can't help, use the gerund.",
        "Fixed phrases take the gerund too: it is no use worrying, look forward to meeting.",
        "A verb after a preposition is always a gerund: interested in studying, good at solving, insisted on paying.",
        "In formal English, a pronoun before a gerund is possessive: \"objected to his leaving\".",
      ] },
      { h: "Same verb, different meaning", points: [
        "Stop doing: quit the activity. Stop to do: pause in order to do something else.",
        "Remember or forget + -ing: a memory of a past action. Remember or forget + to: a task still to be done.",
        "Try to do: make an effort. Regret to inform: announce bad news. Mean to do: intend. Mean doing: involve.",
      ] },
    ],
    facts: [
      ["Enjoy, avoid, mind, deny", "+ -ing"],
      ["Decide, hope, afford, refuse", "+ to-infinitive"],
      ["Make / let + object", "+ base verb"],
      ["Look forward to", "+ -ing (to is a preposition)"],
      ["Be used to", "+ -ing (accustomed to)"],
      ["Stop smoking", "quit smoking"],
      ["Stop to smoke", "pause in order to smoke"],
    ],
    slips: [
      "Reading the to in look forward to, object to and be used to as part of an infinitive. It is a preposition, so -ing follows.",
      "Adding to after make or let in the active: \"made me to wash\" is wrong.",
      "Using avoid or enjoy with to: \"avoid to eat\" should be \"avoid eating\".",
    ],
  },

  adverbs: {
    sections: [
      { h: "Kinds of adverbs", points: [
        "Manner tells how (carefully). Time tells when (tomorrow, late). Place tells where (outside, everywhere).",
        "Frequency tells how often (always, seldom, rarely). Degree tells how much (very, too, quite).",
        "Interrogative adverbs ask questions: when, where, why, how. Relative adverbs (where, when, why) begin a clause about a noun.",
        "A sentence adverb comments on the whole statement: \"Hopefully, the results will be ready.\"",
      ] },
      { h: "Adjective or adverb", points: [
        "A word that describes how an action is done is an adverb: \"He drives carefully.\"",
        "Linking verbs (be, seem, look, feel, smell, taste, sound) take an adjective: \"The flowers smell sweet.\"",
        "Hard, fast and late have the same form as adjective and adverb. Fastly is not a word.",
        "Hardly means almost not, and lately means recently. They are not the -ly forms of hard and late.",
      ] },
      { h: "Position and order", points: [
        "Frequency adverbs go before the main verb but after be: \"She always arrives on time\", \"He is never late.\"",
        "With an auxiliary they follow the first auxiliary: \"She has always been interested.\"",
        "A manner adverb goes after the verb and its object, never between them: \"He speaks English fluently.\"",
        "When several come together the usual order is manner, place, time: \"sang beautifully at the concert last night\".",
        "Enough follows an adjective (old enough) but comes before a noun (enough money).",
      ] },
      { h: "Words that change meaning by position", points: [
        "Only limits the word next to it. \"Only Ali solved it\" means nobody else did; \"Ali only read it\" means he did nothing else with it.",
        "Even before a noun shows surprise: \"Even the professor could not solve it.\"",
        "Very cannot qualify a comparative. Use much, far or a lot: \"much better\".",
        "Yet goes in negatives and questions about something expected; still shows something continuing longer than expected.",
      ] },
    ],
    facts: [
      ["Usual adverb order", "manner, place, time"],
      ["Hardly", "almost not"],
      ["Hardly ever", "almost never"],
      ["Before a comparative", "much, far, a lot (not very)"],
      ["Linking verb + ...", "adjective"],
      ["Enough with an adjective", "after it: warm enough"],
    ],
    slips: [
      "Putting an adverb between a verb and its object: \"speaks fluently English\" is wrong.",
      "Writing \"very better\" for much better.",
      "Using an adverb after a linking verb: \"I feel badly\" for \"I feel bad\".",
    ],
  },

  prepositions: {
    sections: [
      { h: "Time", points: [
        "At for clock times (at 9 a.m., at midnight). On for days and dates (on Monday, on 14 August). In for months, years and seasons.",
        "Use on, not in, for the morning of a particular dated day: \"born on the morning of 14 August\".",
        "Since gives a starting point and for gives a length of time. Both go with perfect tenses.",
        "By means not later than (a deadline). From ... to gives a period with a start and an end.",
      ] },
      { h: "Place and movement", points: [
        "Arrive in a city or country, arrive at a station, airport or smaller place.",
        "Into is movement from outside to inside. Onto is movement to a surface. Off is movement away from a surface.",
        "Across is from one side to the other. Through is from one end of an enclosed space to the other. Along follows a length.",
        "Above is higher than; under is below. Use by with transport when there is no article: by bus, by air.",
      ] },
      { h: "Between and among", points: [
        "Between is for two people or things: shared between the two sisters, between the bank and the post office.",
        "Among is for three or more: divided among all the members.",
      ] },
      { h: "Fixed prepositions", points: [
        "Accused of, charged with, congratulate on, insist on, suffer from, refrain from, absent from.",
        "Good at, fond of, proud of, suitable for, married to, angry with a person and about or for a thing.",
        "Complain of a symptom, pain in a part of the body. Prefer A to B.",
        "Superior, inferior, senior, junior and prior take to, never than: \"senior to me\".",
        "Discuss, explain to someone, and enter take no extra preposition: discuss the problem, not discuss about it.",
      ] },
    ],
    facts: [
      ["At / on / in", "clock time / day or date / month or year"],
      ["Since / for", "starting point / length of time"],
      ["Between / among", "two / three or more"],
      ["Accused of", "charged with"],
      ["Suffer from", "an illness"],
      ["Senior, superior, prior", "+ to"],
      ["Prefer A", "to B"],
    ],
    slips: [
      "Adding about after discuss, or a preposition after enter or reach.",
      "Writing \"senior than\" or \"superior than\" for senior to and superior to.",
      "Using since with a length of time: \"since five years\" should be \"for five years\".",
    ],
  },

  "transitional-devices": {
    sections: [
      { h: "Name the link first", points: [
        "Read both ideas and decide how they connect before looking at the options: adding, contrasting, cause, example, sequence or summary.",
        "A linker that fits the meaning can still fail the grammar. Check whether it needs a clause, a noun phrase or a verb.",
      ] },
      { h: "Addition and contrast", points: [
        "Addition: moreover, furthermore, in addition, also, not only ... but also.",
        "Contrast: however, nevertheless, nonetheless, on the other hand, whereas, although, even though.",
        "Concession: admittedly or granted gives a weakness, then still or yet gives the main point.",
        "Although and even though take a full clause. Despite and in spite of take a noun phrase. Despite never takes of.",
      ] },
      { h: "Cause, result and condition", points: [
        "Cause: because, since, as. Result: therefore, consequently, as a result, accordingly, thus.",
        "Condition: unless (if not), provided that (only if), otherwise (if you do not).",
        "Purpose: so that + a clause, in order to + a base verb.",
      ] },
      { h: "Example, sequence and summary", points: [
        "Example: for instance, for example, such as (before the examples).",
        "Sequence: first, next, then, afterwards, finally. Meanwhile means at the same time.",
        "Restatement: in other words, that is. Emphasis: in fact, above all.",
        "Summary: in conclusion, in short, all in all.",
      ] },
      { h: "Punctuation with linkers", points: [
        "However, therefore and moreover joining two full clauses need a semicolon before and a comma after.",
        "At the start of a sentence they are followed by a comma: \"However, the results were not significant.\"",
      ] },
    ],
    facts: [
      ["Unless", "if not"],
      ["Provided that", "only if"],
      ["Otherwise", "if you do not"],
      ["Despite", "+ noun phrase, no of"],
      ["In spite", "+ of + noun phrase"],
      ["Although", "+ full clause"],
      ["Not only", "... but also"],
    ],
    slips: [
      "Writing \"despite of\". It is despite the rain, or in spite of the rain.",
      "Putting a full clause after despite: \"despite it rained\" should be \"although it rained\".",
      "Joining two sentences with only a comma before however. Use a semicolon or a full stop.",
    ],
  },

  punctuation: {
    sections: [
      { h: "Commas", points: [
        "Separate items in a list, and join the last two with and. No comma goes between a verb and its object.",
        "Put a comma after an opening dependent clause: \"When the bell rang, the students left.\"",
        "Put a comma before and, but or so when it joins two full clauses.",
        "A non-defining clause or appositive takes a comma on both sides: \"Dr Imran, our family doctor, is here.\"",
        "A defining clause takes no commas: \"Students who cheat will be expelled\" means only those who cheat.",
        "Set off a name in direct address: \"Doctor, is the patient awake?\"",
      ] },
      { h: "Semicolon, colon and dash", points: [
        "A semicolon joins two closely related full clauses with no conjunction, or comes before however or therefore.",
        "Semicolons separate list items that already contain commas: Lahore, Punjab; Quetta, Balochistan.",
        "A colon follows a complete clause to introduce a list or an explanation: \"three symptoms: fever, cough and rash\".",
        "A dash can introduce a final explanation. Paired dashes, like paired commas, enclose an interruption.",
      ] },
      { h: "Apostrophes", points: [
        "Singular noun or plural not ending in -s: add 's (the doctor's bag, children's ward, women's hostel).",
        "Plural ending in -s: add only the apostrophe (the two doctors' reports, the Khans' car).",
        "In contractions the apostrophe marks missing letters: don't, it's (it is), who's (who is).",
        "Possessive pronouns take no apostrophe: its, yours, theirs, whose.",
      ] },
      { h: "Quotations, capitals and hyphens", points: [
        "A quoted statement before the reporting clause ends with a comma inside the quotation marks.",
        "A quoted question keeps its question mark inside the quotation marks. A reported question ends with a full stop.",
        "Capitals for proper nouns: names, cities, days, months, languages, particular buildings and titles before a name.",
        "Seasons, compass directions and ordinary school subjects such as chemistry stay lower case.",
        "Hyphenate a compound adjective before a noun: a well-known author, a five-year-old child (year stays singular).",
      ] },
    ],
    facts: [
      ["Possessive of children", "children's"],
      ["Possessive of two doctors", "doctors'"],
      ["It's", "it is or it has"],
      ["Its", "belonging to it"],
      ["i.e.", "that is"],
      ["e.g.", "for example"],
      ["Brother-in-law", "hyphens throughout"],
    ],
    slips: [
      "Joining two full sentences with only a comma (a comma splice).",
      "Adding a second full stop after etc. at the end of a sentence.",
      "Writing it's for the possessive, or putting an apostrophe in a plain plural (doctor's for doctors).",
    ],
  },

  "phrases-clauses-and-inversion": {
    sections: [
      { h: "Phrase or clause", points: [
        "A clause has its own subject and finite verb (when the bell rang). A phrase has none (before sunrise).",
        "An independent clause can stand alone. A dependent clause, opened by because, although, when or who, cannot.",
        "Noun clauses act as subject or object: \"I know that he is honest.\" Test by replacing the clause with it.",
        "Adjective (relative) clauses describe a noun: \"the man who helped us\". Adverb clauses tell when, where, why or how.",
      ] },
      { h: "Kinds of phrase", points: [
        "A participial phrase begins with a participle and describes a noun: \"Exhausted by the long shift, the nurse ...\".",
        "An appositive renames the noun next to it: \"Dr Ayesha, our new cardiologist\".",
        "An absolute phrase is a noun plus a modifier with no finite verb: \"The exam over, we went home.\"",
        "A prepositional phrase works as an adjective (the boy with a red cap) or an adverb (left before sunrise).",
      ] },
      { h: "Kinds of sentence", points: [
        "Simple: one independent clause. Compound: two or more joined by and, but or so.",
        "Complex: one independent clause and at least one dependent clause. Compound-complex: two independent plus a dependent.",
        "By purpose: declarative (statement), interrogative (question), imperative (command, with you understood), exclamatory.",
        "A fragment lacks a subject, a finite verb or an independent clause. Fix it by joining it to a main clause.",
        "An opening modifier must describe the subject right after the comma, or it dangles.",
      ] },
      { h: "Inversion", points: [
        "A negative word at the start puts the auxiliary before the subject: \"Never have I seen ...\", \"Rarely do we see ...\".",
        "Hardly and scarcely pair with when. No sooner pairs with than: \"No sooner had he entered than ...\".",
        "Not only at the start inverts and is completed by but also: \"Not only did she pass, but she also topped.\"",
        "Only after, only when, not until and little (meaning not at all) invert the main clause: \"Little did he know ...\".",
        "If can be dropped by inverting: \"Had I known\" (if I had known), \"Should you need help\" (if you need help).",
      ] },
    ],
    facts: [
      ["Hardly / scarcely", "... when"],
      ["No sooner", "... than"],
      ["Not only", "... but also"],
      ["Had I known", "If I had known"],
      ["Should you need", "If you need"],
      ["Complex sentence", "main clause + dependent clause"],
    ],
    slips: [
      "Writing \"No sooner had he arrived when\". No sooner always takes than.",
      "Forgetting the auxiliary after a fronted negative: \"Rarely we see\" should be \"Rarely do we see\".",
      "Calling a group of words a clause when it has a participle but no finite verb.",
    ],
  },

  "active-and-passive-voice": {
    sections: [
      { h: "How the passive is built", points: [
        "Passive = a form of be + past participle. The object of the active sentence becomes the subject.",
        "Keep the tense of the active verb and change only the form of be. Make be agree with the new subject.",
        "The doer goes after by, and is dropped when it is unknown or general (by people, by them, by somebody).",
        "Only transitive verbs (verbs with an object) can be made passive. Slept, arrived and state verbs like have (possess) cannot.",
      ] },
      { h: "Tense by tense", points: [
        "Simple present: is/are + past participle. Simple past: was/were + past participle.",
        "Present continuous: is/are being + past participle. Past continuous: was/were being + past participle.",
        "Present perfect: has/have been + past participle. Past perfect: had been + past participle.",
        "Future and modals: will be, can be, must be + past participle. Perfect modals: should have been + past participle.",
        "Infinitives: to be + past participle. Is going to discharge becomes is going to be discharged.",
      ] },
      { h: "Questions, commands and special forms", points: [
        "Who did it? becomes By whom was it done? Did he complete it? becomes Was it completed by him?",
        "Commands take let: \"Open the door\" becomes \"Let the door be opened.\" Negative: \"Let the wires not be touched.\"",
        "Polite requests use \"You are requested to ...\".",
        "People say that he is honest becomes \"It is said that he is honest\" or \"He is said to be honest.\"",
        "Causative: have or get + object + past participle, when someone else does the job: \"I had my car repaired.\"",
        "See, hear and make take a bare infinitive in the active and to in the passive: \"He was seen to leave.\"",
      ] },
      { h: "Passive to active", points: [
        "The doer after by becomes the subject, and the verb returns to the same tense in the active.",
        "Prepositional verbs keep their preposition in both voices: \"was laughed at\" becomes \"laughed at her\".",
        "If no doer is named, use a general subject such as someone or they.",
      ] },
    ],
    facts: [
      ["is building", "is being built"],
      ["has written", "has been written"],
      ["will arrest", "will be arrested"],
      ["must obey", "must be obeyed"],
      ["should have informed", "should have been informed"],
      ["Who broke it?", "By whom was it broken?"],
    ],
    slips: [
      "Changing the tense while changing the voice. A simple past active stays simple past in the passive.",
      "Forgetting being in continuous tenses: \"is built\" for \"is being built\".",
      "Leaving be agreeing with the old object: \"Many houses was destroyed\" should be \"were destroyed\".",
    ],
  },

  "direct-and-indirect-speech": {
    sections: [
      { h: "Statements", points: [
        "After a past reporting verb (said, told), shift each tense one step back.",
        "Present becomes past, present perfect and simple past become past perfect, past continuous becomes past perfect continuous.",
        "Will becomes would, can becomes could, may becomes might, must (obligation) becomes had to.",
        "A universal truth keeps the present tense: \"The teacher said that water boils at 100 °C.\"",
        "Change pronouns to fit the speaker and the listener: I becomes he or she, you often becomes me.",
      ] },
      { h: "Words of time and place", points: [
        "Now becomes then, today becomes that day, tomorrow becomes the next day, yesterday becomes the day before.",
        "This becomes that, these becomes those, here becomes there.",
      ] },
      { h: "Questions", points: [
        "Use asked instead of said to. Yes/no questions take if or whether.",
        "Wh-questions keep the question word. Both use statement order, subject before verb, and end with a full stop.",
        "\"Where are you going?\" becomes \"He asked me where I was going.\"",
      ] },
      { h: "Commands, requests, exclamations and wishes", points: [
        "Commands: told or ordered + object + to-infinitive. Negative: + not to: \"told them not to make a noise\".",
        "Please signals a request: requested + object + to-infinitive, and please is dropped.",
        "Let's signals a suggestion: \"She suggested that they should go\" or \"suggested going\".",
        "Exclamations: exclaimed with joy or sorrow, and the exclamation becomes a statement with very.",
        "Wishes and prayers with May: prayed or wished that ... might.",
      ] },
    ],
    facts: [
      ["am / is", "was"],
      ["have done / did", "had done"],
      ["will / can / may", "would / could / might"],
      ["must (obligation)", "had to"],
      ["tomorrow", "the next day"],
      ["yesterday", "the day before"],
      ["Yes/no question", "asked + if / whether"],
    ],
    slips: [
      "Keeping question order in a reported question: \"asked where was I going\" is wrong.",
      "Ending a reported question with a question mark.",
      "Shifting the tense of a scientific fact or universal truth.",
    ],
  },

  "subject-verb-agreement": {
    sections: [
      { h: "Find the real subject", points: [
        "A singular subject takes a singular verb, a plural subject a plural verb.",
        "Ignore phrases between the subject and the verb: \"The quality of these medicines is good.\"",
        "Along with, as well as and together with do not change the subject: \"The teacher, along with the students, is here.\"",
        "With there is, there are and here are, the verb agrees with the subject that follows.",
        "In questions the verb comes first but still agrees with the subject: \"Where are the results?\"",
      ] },
      { h: "Joined subjects", points: [
        "A and B take a plural verb: \"Physics and chemistry are compulsory.\"",
        "Two nouns naming one thing or one person take a singular verb: bread and butter is, the doctor and surgeon has.",
        "Each or every before nouns joined by and keeps the verb singular.",
        "With either ... or, neither ... nor and not only ... but also, the verb agrees with the nearer subject.",
      ] },
      { h: "Words that are singular", points: [
        "Each, every, everyone, either, neither and one are singular: \"One of my friends is a doctor.\"",
        "Many a takes a singular noun and verb: \"Many a student has failed.\"",
        "Subjects such as mathematics, physics and statistics, the word news, and diseases such as measles are singular.",
        "Amounts of money, distance and time taken as one total are singular: \"Ten kilometres is a long way.\"",
        "A pair of, a list of and a group of take a singular verb.",
      ] },
      { h: "Words that depend on meaning", points: [
        "A number of means many and takes a plural verb. The number of is one figure and takes a singular verb.",
        "Fractions, percentages and a lot of agree with the noun after of: \"Two-thirds of the syllabus has been covered.\"",
        "A collective noun is singular as a unit (\"The team has won\") and plural when members act separately.",
        "Scissors, trousers, glasses and pliers are plural.",
        "In \"one of those doctors who work late\", who refers to doctors, so the verb is plural.",
      ] },
    ],
    facts: [
      ["A number of", "plural verb"],
      ["The number of", "singular verb"],
      ["Neither A nor B", "agrees with B"],
      ["Each of the boys", "has"],
      ["News, mathematics, measles", "singular"],
      ["Scissors, trousers", "plural"],
      ["Bread and butter", "is (one dish)"],
    ],
    slips: [
      "Letting the noun after of decide the verb in \"each of\", \"one of\" and \"neither of\". The verb stays singular.",
      "Making along with or as well as act like and.",
      "Treating the number of as plural.",
    ],
  },

  "sentence-correction-and-spelling": {
    sections: [
      { h: "How to spot the error", points: [
        "Check agreement first (subject and verb, pronoun and noun), then tense, then prepositions, then word choice.",
        "After did or did not the verb is in the base form: \"did not go\", never \"did not went\".",
        "The reason ... is that, never the reason ... is because.",
        "Use only one negative in a clause. Hardly and scarcely are already negative: \"I could hardly hear.\"",
      ] },
      { h: "Comparisons and word choice", points: [
        "Compare like with like: \"The climate of Murree is cooler than that of Lahore.\"",
        "Use any other when comparing with the rest of the same group: \"bigger than any other city in Punjab\".",
        "Do not double comparatives or superlatives: cleverest or most clever, never most cleverest.",
        "Fewer for things you can count, less for things you cannot. Advice and furniture are uncountable and have no plural.",
        "Lie (lay, lain) means to rest. Lay (laid, laid) means to put down and needs an object.",
      ] },
      { h: "Structure", points: [
        "Keep items in a list parallel: swimming, running and cycling; kind, patient and skilled.",
        "An opening phrase must describe the subject right after it, or it dangles.",
        "Two full sentences joined by only a comma make a comma splice. Use a full stop, a semicolon or a conjunction.",
        "Cut words that repeat a meaning: merge together, personal opinion, final outcome.",
        "An embedded question uses statement order: \"Can you tell me where the pharmacy is?\"",
      ] },
      { h: "Articles and spelling", points: [
        "A or an depends on the first sound: an honest man, an hour, an MBBS student, a university, a European.",
        "Rivers, seas and oceans take the: the Indus, the Arabian Sea.",
        "I before e except after c: receive, not recieve.",
        "Double letters to learn: accommodation, committee, embarrass, millennium, questionnaire, occurrence.",
        "Medical words: diarrhoea, haemorrhage and pneumonia (silent p).",
      ] },
    ],
    facts: [
      ["necessary", "one c, double s"],
      ["accommodation", "double c, double m"],
      ["separate", "a rat in the middle"],
      ["definitely", "contains finite"],
      ["privilege", "no d"],
      ["maintenance", "not maintainance"],
      ["conscientious", "con + sci + en + tious"],
      ["haemorrhage", "double r, then h"],
    ],
    slips: [
      "Adding a preposition the verb does not take: discuss about, explain me.",
      "Using a after a vowel sound or an before a yoo sound: a honest, an university.",
      "Writing \"if I was you\" in an unreal condition. Formal English uses were.",
    ],
  },
};
