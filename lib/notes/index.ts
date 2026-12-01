import { biology } from "./biology";
import type { Note } from "./types";

export type { Note } from "./types";

const bySubject: Record<string, Record<string, Note>> = { Biology: biology };

/** The revision notes for a chapter, if they have been written. */
export const noteFor = (subject: string, chapterSlug: string): Note | undefined => bySubject[subject]?.[chapterSlug];
