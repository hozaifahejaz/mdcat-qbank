/* What is known about AKU moving to the UCAT, in one place for /aku-test/ucat and the AKU pages.
   Official: AKU's MBBS "Admission Information 2026-2027" booklet, page 10 (the quote below, set in capitals there).
   UCAT format: ucat.ac.uk test format and test timings pages (standard UK UCAT).
   Reported only: the 2027 dates come from third-party sites (e.g. pakera.pk); they were not on aku.edu when checked.
   When AKU publishes its 2027-28 admission information, update this file and the date. */
export const akuUcat = {
  checked: "2026-12-02",
  checkedText: "2 December 2026",
  source: "https://www.aku.edu/admissions/Documents/admission-information-MBBS.pdf",
  quote: "It is likely that from the 2027 admission cycle, the University will administer the University Clinical Aptitude Test (UCAT) for eligible applicants. Details will be available on the website in due course.",
  total: "just under 2 hours",

  parts: [
    { name: "Verbal Reasoning", qs: 44, min: 22 },
    { name: "Decision Making", qs: 35, min: 37 },
    { name: "Quantitative Reasoning", qs: 36, min: 26 },
    { name: "Situational Judgement", qs: 69, min: 26 },
  ],

};
