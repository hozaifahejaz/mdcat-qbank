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

  status: [
    ["Will AKU use the UCAT?", "Likely from the 2027 admission cycle, AKU says. Not confirmed yet."],
    ["Which UCAT, and which parts?", "Not announced."],
    ["Is the AKU test gone?", "Not announced. Nothing official has replaced it yet."],
    ["Is the MDCAT still needed?", "Yes. It is a PMDC rule, and AKU asked every candidate for a valid MDCAT score in 2026-27."],
    ["2027 application dates", "Other sites report 15 February to 15 April 2027. Not on aku.edu yet."],
    ["2027 test dates", "Other sites report 1 to 11 July 2027. Not on aku.edu yet."],
    ["When will the details come?", "AKU's 2026-27 information was out before admissions opened on 8 March 2026. Expect the 2027-28 one around then."],
  ] as [string, string][],

  parts: [
    { name: "Verbal Reasoning", qs: 44, min: 22, what: "Read short passages and judge what follows from them" },
    { name: "Decision Making", qs: 35, min: 37, what: "Logic, diagrams and data to reach a conclusion" },
    { name: "Quantitative Reasoning", qs: 36, min: 26, what: "Maths problems from tables and charts" },
    { name: "Situational Judgement", qs: 69, min: 26, what: "How fitting a response is in a situation at medical school or work" },
  ],

  compare: [
    ["Science knowledge", "Biology, Chemistry and Physics", "Not tested"],
    ["Reasoning", "Science and mathematics reasoning", "Verbal, decision making and quantitative"],
    ["Judgement", "Not tested", "Situational Judgement"],
    ["Length", "100 MCQs in 2 hours", "184 questions in just under 2 hours"],
    ["Negative marking", "0.25 in Science Achievement", "None"],
  ] as [string, string, string][],

  plan: [
    ["Now", "MDCAT first", "Biology, Chemistry and Physics MCQs. AKU needs the MDCAT whichever test it uses."],
    ["Every week", "Reasoning with numbers", "AKU maths reasoning and reading data from tables and charts. It is close to UCAT Quantitative Reasoning and Decision Making."],
    ["Every week", "Read fast and closely", "Short passages, then decide what they do and do not say. That is UCAT Verbal Reasoning, and it helps MDCAT English."],
    ["From February", "Check AKU's 2027 details", "When AKU publishes its 2027-28 admission information, switch to the format it names."],
  ] as [string, string, string][],
};
