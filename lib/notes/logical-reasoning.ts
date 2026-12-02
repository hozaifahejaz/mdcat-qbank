import type { Note } from "./types";

/* Logical Reasoning chapter notes, in MDCAT syllabus order. See lib/notes/types.ts. Every method here is one the bank's
   checked explanations for the chapter already use, written again as short notes. */
export const logicalReasoning: Record<string, Note> = {
  "critical-thinking": {
    sections: [
      { h: "Parts of an argument", points: [
        "The conclusion is the main claim. The reasons (premises) are given to support it. So, therefore and thus usually introduce the conclusion.",
        "An assumption is an unstated idea the argument needs. Test it: if the assumption were false, would the conclusion fall?",
        "An inference must follow from the statements alone. Reject anything that needs outside facts or goes further than the text.",
        "A fact can be checked and proved true or false. An opinion is a judgement, often marked by best, worst or most rewarding.",
      ] },
      { h: "Strengthen and weaken", points: [
        "To strengthen, rule out another cause or add evidence that links the cause to the result.",
        "A fair comparison group strengthens a cause claim: towns without the change saw no improvement.",
        "To weaken, show another cause could explain the result, or that the result would have happened anyway.",
        "A small or one-sided sample, or a source that gains from the claim, weakens the evidence.",
        "A paradox is resolved by a fact that makes both surprising statements true at the same time.",
      ] },
      { h: "Valid forms", points: [
        "If P then Q; P is true; so Q (affirming the antecedent, valid).",
        "If P then Q; Q is false; so P is false (denying the consequent, modus tollens, valid).",
        "If P then Q; Q is true; so P (affirming the consequent) is invalid. Wet ground does not prove it rained.",
        "Necessary means it must be there for the result. Sufficient means it is enough on its own. \"Only\" marks a necessary condition.",
        "A single counterexample disproves an \"all\" statement: the ostrich shows not all birds can fly.",
      ] },
      { h: "Common fallacies", points: [
        "Ad hominem attacks the person instead of the argument.",
        "Hasty generalisation judges a whole group from too few cases.",
        "False dilemma pretends only two choices exist.",
        "Correlation is not causation: two things rising together may share a third cause.",
      ] },
    ],
    facts: [
      ["Modus tollens", "if P then Q; not Q; so not P"],
      ["Affirming the consequent", "invalid"],
      ["\"Only A can do B\"", "doing B needs A"],
      ["Necessary condition", "must be present"],
      ["Sufficient condition", "enough by itself"],
      ["Ad hominem", "attacking the person"],
      ["Assumption", "unstated, but needed"],
    ],
    slips: [
      "Picking an answer that is true in real life but not supported by the passage.",
      "Reading \"if P then Q\" backwards as \"if Q then P\".",
      "Choosing a strengthener that repeats the conclusion instead of adding new support.",
    ],
  },

  "patterns-and-sequences": {
    sections: [
      { h: "Number series", points: [
        "Write the gaps between terms first. Constant gaps: add. Growing gaps (2, 3, 4 ...): look one level deeper.",
        "If the gaps do not settle, try ratios. A constant ratio is a geometric series: 2, 6, 18, 54 has ratio 3.",
        "Check squares (1, 4, 9, 16), cubes (1, 8, 27), primes, and rules like double plus one (3, 7, 15, 31, 63).",
        "The nth term of a geometric series is a × rⁿ⁻¹.",
        "For a wrong number, find the rule from most of the terms, then find the one term that breaks it.",
      ] },
      { h: "Letters and codes", points: [
        "Turn letters into alphabet positions: A = 1, E = 5, J = 10, O = 15, T = 20, Z = 26.",
        "Position from the right = 27 − position from the left. In a mirror code each pair adds to 27 (A with Z, H with S).",
        "After Z the alphabet wraps round to A.",
        "Coding rules are usually a fixed shift, a reversal, a mirror, or a sum of positions. Test the rule on every given example.",
        "Dictionary order: compare letter by letter. A shorter word that matches the start of a longer one comes first.",
      ] },
      { h: "Figures", points: [
        "In figure series, look for a fixed turn (45° or 90°, clockwise or anticlockwise), a count that grows, or a part that moves.",
        "In matrices, each row and column usually holds one of each shape or count. Find what is missing.",
        "An upright mirror swaps left and right but keeps top and bottom. A water image flips top and bottom.",
        "Paper folding: unfold from the last fold back, copying every hole as a mirror image across each fold.",
        "Odd figure out: three figures turn into one another. The odd one is a mirror image that would need flipping.",
      ] },
      { h: "Cubes and dice", points: [
        "On a standard die, opposite faces add to 7, so 1 is opposite 6, 2 opposite 5 and 3 opposite 4.",
        "In a net, two faces in a row with exactly one face between them end up opposite each other.",
        "A painted cube cut n × n × n: 8 corner cubes have 3 painted faces, edges have 2, faces have 1, and (n − 2)³ have none.",
      ] },
      { h: "Analogies and odd one out", points: [
        "Name the link in the first pair, then apply it exactly: heart is to circulation as lungs are to respiration.",
        "In odd one out, find the property three share (perfect squares, bones, the same shift) and the one that lacks it.",
      ] },
    ],
    facts: [
      ["J / O / T", "10 / 15 / 20"],
      ["Position from the right", "27 − position from the left"],
      ["Mirror letter pairs", "add up to 27"],
      ["Opposite faces of a die", "add up to 7"],
      ["Unpainted small cubes", "(n − 2)³"],
      ["Geometric nth term", "a × rⁿ⁻¹"],
    ],
    slips: [
      "Stopping at the first rule that fits two terms. Check it against every term.",
      "Forgetting that the alphabet wraps from Z back to A.",
      "Flipping top and bottom in a plane mirror image.",
    ],
  },

  "logical-deductions": {
    sections: [
      { h: "Syllogisms", points: [
        "Draw circles for each group. All A are B puts circle A inside B. No A is B keeps them apart.",
        "All surgeons are doctors and all doctors are graduates gives all surgeons are graduates.",
        "All roses are flowers and some flowers fade quickly gives no sure conclusion about roses.",
        "A conclusion follows only if it is true in every possible drawing, not just in one.",
      ] },
      { h: "Statements and conclusions", points: [
        "Accept only what the statement says or makes certain. A conclusion that needs extra facts does not follow.",
        "If all seats were occupied, there were no empty seats. Whether anyone stood is not known.",
      ] },
      { h: "Ordering and ranking", points: [
        "Chain the comparisons: Sara > Hina > Amna, so Amna is the shortest.",
        "If two people are each compared only with a third, their order between themselves is unknown.",
        "Total = rank from top + rank from bottom − 1.",
        "Rank from bottom = total − rank from top + 1.",
      ] },
      { h: "Blood and coded relations", points: [
        "Work from the end of the phrase: \"my father's father's only son\" is my father.",
        "A mother's brother is a maternal uncle. Children of siblings are cousins.",
        "In coded relations, decode one symbol at a time and draw a small family tree with genders marked.",
      ] },
      { h: "Conditions and data sufficiency", points: [
        "\"Only doctors can prescribe\" means anyone who prescribes is a doctor, not that every doctor prescribes.",
        "Data sufficiency asks whether a statement alone, both together, or neither can answer the question. You do not need the answer itself.",
        "Test each statement on its own before combining them.",
      ] },
    ],
    facts: [
      ["Total in a row", "top rank + bottom rank − 1"],
      ["Rank from bottom", "total − top rank + 1"],
      ["All A are B, all B are C", "all A are C"],
      ["All A are B, some B are C", "nothing certain about A and C"],
      ["Mother's brother", "maternal uncle"],
    ],
    slips: [
      "Accepting a conclusion that is possible but not certain.",
      "Forgetting the − 1 when finding the total from two ranks.",
      "Guessing genders in a relation puzzle that never states them.",
    ],
  },

  "logical-problems": {
    sections: [
      { h: "Clocks and calendars", points: [
        "The minute hand moves 6° a minute and the hour hand 0.5° a minute. Each hour mark is 30° apart.",
        "Angle between the hands = |30H − 5.5M| degrees. At 3:30 it is 75°.",
        "Days repeat every 7. Divide the number of days by 7 and count forward the remainder.",
        "A date falls one weekday later the next year, or two later if a 29 February comes in between. January has 31 days.",
      ] },
      { h: "Directions and distance", points: [
        "Facing north, right is east and left is west. Track every turn from the direction you face at that moment.",
        "Turn net movements into two perpendicular distances, then use Pythagoras: 3 km and 4 km give 5 km.",
        "A train crossing a bridge covers the bridge length plus its own length. 72 km/h is 20 m/s.",
      ] },
      { h: "Sets, counting and work", points: [
        "Two sets: total in at least one = A + B − both. Three sets: add singles, subtract pairs, add back all three.",
        "Handshakes among n people = n(n − 1) ÷ 2. Diagonals of an n-sided shape = n(n − 3) ÷ 2.",
        "With two colours, three socks always give a matching pair.",
        "Work rates add: A in 10 days and B in 15 days do 1/10 + 1/15 = 1/6 a day, so 6 days together.",
        "Cuts are one fewer than pieces. Snail problems: the last day's climb has no slip back.",
      ] },
      { h: "Ages, percentages and codes", points: [
        "Let one age be x and write each clue as an equation. Check the answer in every clue.",
        "A 20% rise followed by a 20% cut gives a 4% loss overall. Use 100 as the starting value.",
        "In code language, a word that appears in two lines matches the code those two lines share.",
      ] },
      { h: "Arrangements and truth puzzles", points: [
        "Place the fixed clues first (ends, middle, opposite), then fill the rest and check every clue.",
        "In truth and lie puzzles, assume one person is truthful and follow it until it agrees or contradicts.",
        "Two people who say the same thing are both truthful or both lying.",
      ] },
    ],
    facts: [
      ["Minute hand", "6° per minute"],
      ["Hour hand", "0.5° per minute"],
      ["Angle between hands", "|30H − 5.5M|"],
      ["Handshakes", "n(n − 1) ÷ 2"],
      ["Diagonals of a polygon", "n(n − 3) ÷ 2"],
      ["km/h to m/s", "× 5/18"],
      ["+20% then −20%", "4% decrease"],
    ],
    slips: [
      "Ignoring the hour hand's movement between hour marks, as at 3:30.",
      "Counting a handshake twice.",
      "Adding two sets without taking away the people in both.",
    ],
  },

  "course-of-action": {
    sections: [
      { h: "What a good course of action does", points: [
        "It deals with the problem stated, and it is practical, lawful and in proportion to the problem.",
        "The best actions either solve the immediate problem or remove its cause, and often both are needed.",
        "Dengue after rain: removing standing water attacks the cause. Closing all schools for months is out of proportion.",
        "Before a serious step, gathering facts (who fell ill, what they ate) often comes first.",
      ] },
      { h: "Reject these", points: [
        "Extreme steps such as banning, expelling or shutting down everything for a limited problem.",
        "Actions that do not touch the problem, however sensible they sound on their own.",
        "Punishing everyone for what a few did.",
        "Actions that depend on facts the statement never gives.",
      ] },
      { h: "Strong and weak arguments", points: [
        "A strong argument is relevant to the question and points to an important, likely result.",
        "A weak argument rests on personal liking, a minor point, or a claim that is not directly linked.",
        "Both arguments can be strong when each names a real and serious result on its own side.",
      ] },
    ],
    facts: [
      ["Good action", "practical and in proportion"],
      ["Two kinds of good action", "fix it now, remove the cause"],
      ["Strong argument", "relevant and important"],
      ["Weak argument", "trivial, personal or unrelated"],
    ],
    slips: [
      "Choosing the harshest action because it sounds firm.",
      "Rejecting a sound action because it does not solve everything at once.",
      "Calling an argument strong only because you agree with its side.",
    ],
  },

  "cause-and-effect": {
    sections: [
      { h: "Which is the cause", points: [
        "The cause comes first and makes the effect happen. Ask which statement explains the other.",
        "Heavy rain in a catchment comes before a river overflowing, so the rain is the cause.",
        "If two statements are both effects of something unstated, neither causes the other.",
        "Two statements can be independent, with no link at all.",
      ] },
      { h: "Common causes", points: [
        "Ice-cream sales and drownings rise together because hot weather drives both.",
        "More mosques and more shops in a town both follow a growing population.",
        "Look for a third factor whenever two things simply rise or fall together.",
      ] },
      { h: "Giving reasons", points: [
        "The best explanation fits all the evidence given, not just part of it.",
        "A direct cause is the event that immediately brings about the result, such as a wet floor with no warning sign before a fall.",
        "An action that removes the cause (such as clean water against diarrhoea) is the one that reduces the effect.",
      ] },
      { h: "False beliefs", points: [
        "Two things happening together do not prove one caused the other (a green pen and good marks).",
        "One event following another does not prove it was the cause (a cat crossing the path, then a missed bus).",
        "Positive reasoning finds the real cause of a result and acts on it, such as a study plan after a failed attempt.",
      ] },
    ],
    facts: [
      ["Cause", "comes first, explains the other"],
      ["Common cause", "a third factor drives both"],
      ["After it does not mean because of it", "post hoc error"],
      ["Together does not mean cause", "correlation, not causation"],
    ],
    slips: [
      "Picking the statement that comes first on the page as the cause.",
      "Linking two effects of the same hidden cause as cause and effect.",
      "Accepting a superstition because the events happened close together.",
    ],
  },
};
