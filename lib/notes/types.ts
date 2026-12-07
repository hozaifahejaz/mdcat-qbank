/* Short revision notes shown on a chapter page (app/mdcat/[subject]/[chapter]). Every statement is one the question
   bank already makes in a checked explanation for that chapter, written again here as notes. Keyed by chapter slug. */
export type Note = {
  /** Three to eight headed groups of short points. */
  sections: { h: string; points: string[] }[];
  /** Names, numbers and values worth knowing by heart: [what, value]. */
  facts: [string, string][];
  /** Mix-ups that cost marks. */
  slips: string[];
};
