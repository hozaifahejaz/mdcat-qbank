/* How admit cards, answer keys and results went for MDCAT 2026, for the admit-card, answer-key and result pages.
   Sources: PMDC moved the provincial test from 16 August to 20 September 2026 (Dawn, Geo, August 2026). NUMS admit
   cards 7 September for its test of 13 September, 10 AM, at mdcat.numspak.edu.pk (ProPakistani, Bloom Pakistan,
   7 September 2026). Admit card portals (Pak Admissions, September 2026). UHS keys for codes A to D on the night of
   the test (ProPakistani, 21 September 2026). UHS result 24 September 2026 with the figures below (ProPakistani,
   25 September 2026). UHS recount and review portal, applications to 30 September, decided in five working days,
   PMDC told universities to publish keys and give carbon copies (Express Tribune, 2026). */
export const portals = [
  { body: "UHS", where: "Punjab and Islamabad", url: "mdcat.uhs.edu.pk" },
  { body: "KMU", where: "Khyber Pakhtunkhwa", url: "cas.kmu.edu.pk" },
  { body: "STS (for Sindh)", where: "Sindh", url: "eslip.sts.net.pk" },
  { body: "BUMHS", where: "Balochistan", url: "bumhs.edu.pk" },
  { body: "NUMS", where: "NUMS test (separate)", url: "mdcat.numspak.edu.pk" },
];

export const uhs2026 = {
  test: "20 September 2026",
  key: "the night of 20 September 2026",
  codes: ["A", "B", "C", "D"],
  result: "24 September 2026",
  reviewTo: "30 September 2026",
  registered: 49202,
  appeared: 47475,
  passMbbs: 37708,
  passBds: 40457,
  top: 1772, // scored 170 to 180
};

export const numsAdmit2026 = { issued: "7 September 2026", test: "13 September 2026, 10 AM" };
