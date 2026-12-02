import { biology } from "./biology";
import { chemistry } from "./chemistry";
import { physics } from "./physics";
import { english } from "./english";
import { logicalReasoning } from "./logical-reasoning";
import type { Note } from "./types";

export type { Note } from "./types";

const bySubject: Record<string, Record<string, Note>> = {
  Biology: biology, Chemistry: chemistry, Physics: physics, English: english, "Logical Reasoning": logicalReasoning,
};

/** The revision notes for a chapter, if they have been written. */
export const noteFor = (subject: string, chapterSlug: string): Note | undefined => bySubject[subject]?.[chapterSlug];
